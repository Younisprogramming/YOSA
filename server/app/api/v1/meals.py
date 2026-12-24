"""The user's meal plan, plus Premium meal alternatives."""

from typing import Any

from flask import Blueprint, Response, request
from sqlalchemy import select

from app.api.common import (
    commit,
    current_user,
    login_required,
    parse,
    parse_date,
    requires_entitlement,
)
from app.errors import ApiError, ok
from app.extensions import db
from app.models import MealTemplate, PlanMeal
from app.schemas import PlanIn, PlanItemIn, PlanMealIn, SwapIn
from app.services import foods, meal_swap, plans
from app.services.clock import user_today
from app.services.meal_budget import macros_for, total

bp = Blueprint("meals", __name__)


@bp.get("/plans/current")
@login_required
def current_plan() -> tuple[Response, int]:
    user = current_user()
    day = parse_date(request.args.get("date"), user_today(user))
    return ok(plans.plan_view(user, day))


@bp.put("/plans/current")
@login_required
def save_plan() -> tuple[Response, int]:
    user = current_user()
    plans.save_plan(user, parse(PlanIn))
    commit()
    return ok(plans.plan_view(user, user_today(user)))


def _own_meal(meal_id: int) -> PlanMeal:
    meal = db.session.get(PlanMeal, meal_id)
    plan = plans.active_plan(current_user().id)
    if meal is None or plan is None or meal.meal_plan_id != plan.id:
        raise ApiError(404, "PLAN_MEAL_NOT_FOUND", "Meal not found")
    return meal


def _alternatives(meal: PlanMeal) -> list[meal_swap.Alternative]:
    current = total([macros_for(item.food, item.weight_grams) for item in meal.items])
    templates = db.session.scalars(select(MealTemplate).order_by(MealTemplate.id))
    return meal_swap.find_alternatives(
        current,
        {item.food_item_id for item in meal.items},
        [
            (t.id, [meal_swap.Portion(i.food, i.weight_grams) for i in t.items])
            for t in templates
        ],
    )


def _alternative_dict(alternative: meal_swap.Alternative) -> dict[str, Any]:
    template = db.session.get_one(MealTemplate, alternative.template_id)
    return {
        "template_id": template.id,
        "name_en": template.name_en,
        "name_ar": template.name_ar,
        "totals": alternative.macros.rounded(),
        "items": [
            {
                "food": foods.food_dict(foods.get_food(current_user().id, p.food.id)),
                "weight_grams": p.grams,
            }
            for p in alternative.portions
        ],
    }


@bp.get("/meals/<int:meal_id>/alternatives")
@login_required
@requires_entitlement("meal_swap")
def alternatives(meal_id: int) -> tuple[Response, int]:
    return ok([_alternative_dict(a) for a in _alternatives(_own_meal(meal_id))])


@bp.post("/meals/<int:meal_id>/swap")
@login_required
@requires_entitlement("meal_swap")
def swap(meal_id: int) -> tuple[Response, int]:
    """Replace a plan meal. Calling this is the user's explicit approval."""
    user = current_user()
    meal = _own_meal(meal_id)
    template_id = parse(SwapIn).template_id
    chosen = next((a for a in _alternatives(meal) if a.template_id == template_id), None)
    if chosen is None:
        raise ApiError(404, "ALTERNATIVE_NOT_FOUND", "That alternative is not available")

    plan = plans.active_plan(user.id)
    assert plan is not None  # _own_meal checked it
    meals = []
    for existing in plan.meals:
        if existing.id == meal.id:
            items = [
                PlanItemIn(food_item_id=p.food.id, weight_grams=p.grams) for p in chosen.portions
            ]
        else:
            items = [
                PlanItemIn(food_item_id=i.food_item_id, weight_grams=i.weight_grams)
                for i in existing.items
            ]
        meals.append(PlanMealIn(slot_index=existing.slot_index, items=items))
    plans.save_plan(user, PlanIn(meals=meals))
    commit()
    return ok(plans.plan_view(user, user_today(user)))
