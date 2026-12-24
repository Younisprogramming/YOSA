"""The user's self-built meal plan and its per-date effective view."""

from datetime import date
from typing import Any

from sqlalchemy import select, update

from app.errors import ApiError
from app.extensions import db
from app.models import MealLog, MealPlan, PlanMeal, PlanMealItem, User
from app.schemas import PlanIn
from app.services import adjustments, foods, targets
from app.services.clock import user_today
from app.services.meal_budget import Macros, check_budget, macros_for, total

MEAL_TYPES = {
    3: ["breakfast", "lunch", "dinner"],
    4: ["breakfast", "lunch", "snack", "dinner"],
    5: ["breakfast", "snack", "lunch", "snack", "dinner"],
}


def active_plan(user_id: int) -> MealPlan | None:
    return db.session.scalar(
        select(MealPlan)
        .where(MealPlan.user_id == user_id, MealPlan.is_active)
        .order_by(MealPlan.id.desc())
        .limit(1)
    )


def _plan_macros(plan: MealPlan | None) -> Macros:
    meals = plan.meals if plan else []
    return total([macros_for(i.food, i.weight_grams) for meal in meals for i in meal.items])


def save_plan(user: User, data: PlanIn) -> MealPlan:
    """Store a new plan version. Old versions stay so that history keeps its references."""
    profile = targets.require_profile(user.id)
    meal_types = MEAL_TYPES[profile.meals_per_day]
    slots = [meal.slot_index for meal in data.meals]
    if len(set(slots)) != len(slots) or any(slot > len(meal_types) for slot in slots):
        raise ApiError(422, "INVALID_SLOT", "Meal slots do not match your meals per day")

    plan = MealPlan(user_id=user.id, is_active=True)
    planned: list[Macros] = []
    for meal_in in data.meals:
        weights: dict[int, float] = {}
        for item in meal_in.items:
            weights[item.food_item_id] = weights.get(item.food_item_id, 0) + item.weight_grams
        if not weights:
            continue
        meal = PlanMeal(slot_index=meal_in.slot_index, meal_type=meal_types[meal_in.slot_index - 1])
        for food_id, grams in weights.items():
            food = foods.get_food(user.id, food_id)
            meal.items.append(PlanMealItem(food=food, weight_grams=grams, state=food.state))
            planned.append(macros_for(food, grams))
        plan.meals.append(meal)

    target = targets.target_for(user.id, user_today(user))
    planned_total = total(planned)
    budget = Macros(target.kcal, target.protein_g, target.carbs_g, target.fat_g)
    previous = _plan_macros(active_plan(user.id))
    # After targets drop, an old plan is already over. Edits that do not add to an
    # over-budget value stay allowed, so it can be fixed one meal at a time.
    exceeded = [
        name
        for name in check_budget(planned_total, budget).exceeded
        if getattr(planned_total, name) > getattr(previous, name) + 0.5
    ]
    if exceeded:
        raise ApiError(
            422,
            "BUDGET_EXCEEDED",
            "The plan is over your daily budget",
            {"exceeded": exceeded, "planned": planned_total.rounded()},
        )

    db.session.execute(
        update(MealPlan).where(MealPlan.user_id == user.id).values(is_active=False)
    )
    db.session.add(plan)
    adjustments.cancel_open(user)
    db.session.flush()
    return plan


def is_complete(plan: MealPlan | None, meals_per_day: int) -> bool:
    return plan is not None and len(plan.meals) >= meals_per_day


def logged_keys(user_id: int, day: date) -> set[tuple[int, int]]:
    """(slot_index, food_item_id) pairs already logged from the plan on `day`."""
    rows = db.session.execute(
        select(PlanMeal.slot_index, MealLog.food_item_id)
        .join(PlanMeal, PlanMeal.id == MealLog.plan_meal_id)
        .where(MealLog.user_id == user_id, MealLog.log_date == day)
    )
    return {(slot, food_id) for slot, food_id in rows if food_id is not None}


def plan_view(user: User, day: date) -> dict[str, Any]:
    profile = targets.require_profile(user.id)
    plan = active_plan(user.id)
    overrides = adjustments.item_overrides(user.id, day)
    logged = logged_keys(user.id, day)
    by_slot = {meal.slot_index: meal for meal in plan.meals} if plan else {}

    meals = []
    all_macros: list[Macros] = []
    for slot, meal_type in enumerate(MEAL_TYPES[profile.meals_per_day], start=1):
        meal = by_slot.get(slot)
        items = []
        meal_macros: list[Macros] = []
        for item in meal.items if meal else []:
            grams = overrides.get(item.id, item.weight_grams)
            macros = macros_for(item.food, grams)
            meal_macros.append(macros)
            items.append(
                {
                    "id": item.id,
                    "food": foods.food_dict(item.food),
                    "weight_grams": grams,
                    "base_weight_grams": item.weight_grams,
                    "logged": (slot, item.food_item_id) in logged,
                    **macros.rounded(),
                }
            )
        all_macros.extend(meal_macros)
        meals.append(
            {
                "id": meal.id if meal else None,
                "slot_index": slot,
                "meal_type": meal_type,
                "items": items,
                "totals": total(meal_macros).rounded(),
            }
        )
    return {
        "meals": meals,
        "totals": total(all_macros).rounded(),
        "is_complete": is_complete(plan, profile.meals_per_day),
    }
