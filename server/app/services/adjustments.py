"""Persistence around the rebalancing engine. Nothing changes a day without user approval."""

from datetime import date, timedelta
from typing import Any

from sqlalchemy import Select, delete, func, select, update

from app.errors import ApiError
from app.extensions import db
from app.models import (
    AdjustmentDay,
    AdjustmentItem,
    AdjustmentProposal,
    DayClosure,
    MealLog,
    PlanMealItem,
    User,
    utcnow,
)
from app.services import rebalancing, targets
from app.services.clock import user_today

MAX_CLOSE_AGE_DAYS = 7


def _active_days(user_id: int) -> Select[AdjustmentDay]:
    return (
        select(AdjustmentDay)
        .join(AdjustmentProposal, AdjustmentProposal.id == AdjustmentDay.proposal_id)
        .where(
            AdjustmentProposal.user_id == user_id,
            AdjustmentProposal.status == "approved",
            AdjustmentDay.superseded_by_id.is_(None),
        )
    )


def kcal_adjustment(user_id: int, day: date) -> int:
    rows = db.session.scalars(_active_days(user_id).where(AdjustmentDay.apply_date == day))
    return sum(row.kcal_delta for row in rows)


def item_overrides(user_id: int, day: date) -> dict[int, float]:
    proposal_ids = [
        row.proposal_id
        for row in db.session.scalars(
            _active_days(user_id).where(AdjustmentDay.apply_date == day)
        )
    ]
    if not proposal_ids:
        return {}
    items = db.session.scalars(
        select(AdjustmentItem).where(
            AdjustmentItem.proposal_id.in_(proposal_ids), AdjustmentItem.apply_date == day
        )
    )
    return {item.plan_meal_item_id: item.new_grams for item in items}


def _pending_to_remove(user_id: int, start: date) -> int:
    rows = db.session.scalars(_active_days(user_id).where(AdjustmentDay.apply_date >= start))
    return -sum(row.kcal_delta for row in rows)


def _day_inputs(user: User, start: date) -> list[rebalancing.DayInput]:
    from app.services import plans  # plans also depends on this module

    profile = targets.require_profile(user.id)
    body = targets.body_of(profile)
    config = targets.nutrition_config()
    floor = targets.nutrition.floor_kcal(body, user_today(user), config)
    plan = plans.active_plan(user.id)
    # A partial plan says nothing reliable about a day, so only calories are adjusted then.
    usable = plan is not None and plans.is_complete(plan, profile.meals_per_day)

    days = []
    for offset in range(rebalancing.HORIZON_DAYS):
        day = start + timedelta(days=offset)
        target = targets.target_for(user.id, day)
        logged = plans.logged_keys(user.id, day)
        items = []
        for meal in plan.meals if usable and plan else []:
            for item in meal.items:
                eaten = (meal.slot_index, item.food_item_id) in logged
                food = item.food
                items.append(
                    rebalancing.PlanItem(
                        plan_meal_item_id=item.id,
                        food_item_id=food.id,
                        food_key=food.base_food_id,
                        category=food.category,
                        adjust_type="fixed" if eaten else food.adjust_type,
                        grams=item.weight_grams,
                        unit_grams=food.unit_grams,
                        step_grams=food.step_grams,
                        kcal_per_100g=food.kcal_per_100g,
                        protein_g=food.protein_g,
                        carbs_g=food.carbs_g,
                        fat_g=food.fat_g,
                    )
                )
        days.append(
            rebalancing.DayInput(day, target.kcal, floor, target.protein_g, items)
        )
    return days


def _reductions_allowed(user: User) -> bool:
    body = targets.body_of(targets.require_profile(user.id))
    return targets.nutrition.reductions_allowed(body, user_today(user), targets.nutrition_config())


def _change_dict(plan_item: PlanMealItem, meal_type: str, **values: float) -> dict[str, Any]:
    food = plan_item.food
    return {
        "plan_meal_item_id": plan_item.id,
        "meal_type": meal_type,
        "name_en": food.name_en,
        "name_ar": food.name_ar,
        "unit_grams": food.unit_grams if food.adjust_type == "unit" else None,
        **{key: round(value, 1) for key, value in values.items()},
    }


def _meal_type(plan_item: PlanMealItem) -> str:
    from app.models import PlanMeal

    meal = db.session.get(PlanMeal, plan_item.plan_meal_id)
    return meal.meal_type if meal else ""


def preview(user: User, delta_kcal: int) -> dict[str, Any]:
    """Show how a surplus or deficit would be spread. Saves nothing."""
    days = _day_inputs(user, user_today(user) + timedelta(days=1))
    proposal = rebalancing.rebalance(
        delta_kcal, days, _reductions_allowed(user), use_room_first=False
    )
    result_days = []
    for day in proposal.days:
        changes = []
        for change in day.changes:
            plan_item = db.session.get_one(PlanMealItem, change.plan_meal_item_id)
            changes.append(
                _change_dict(
                    plan_item,
                    _meal_type(plan_item),
                    old_grams=change.old_grams,
                    new_grams=change.new_grams,
                    delta_kcal=change.delta.kcal,
                )
            )
        result_days.append(
            {"date": day.date.isoformat(), "kcal_delta": day.kcal_delta, "changes": changes}
        )
    return {
        "id": None,
        "status": "preview",
        "balance_kcal": proposal.balance_kcal,
        "forgiven_kcal": proposal.forgiven_kcal,
        "days": result_days,
    }


def proposal_dict(proposal: AdjustmentProposal) -> dict[str, Any]:
    days = []
    for day in proposal.days:
        changes = [
            _change_dict(
                item.plan_item,
                _meal_type(item.plan_item),
                old_grams=item.old_grams,
                new_grams=item.new_grams,
                delta_kcal=item.delta_kcal,
            )
            for item in proposal.items
            if item.apply_date == day.apply_date
        ]
        days.append(
            {"date": day.apply_date.isoformat(), "kcal_delta": day.kcal_delta, "changes": changes}
        )
    return {
        "id": proposal.id,
        "source_date": proposal.source_date.isoformat(),
        "status": proposal.status,
        "balance_kcal": proposal.balance_kcal,
        "forgiven_kcal": proposal.forgiven_kcal,
        "days": days,
    }


def closure_dict(closure: DayClosure) -> dict[str, Any]:
    return {
        "log_date": closure.log_date.isoformat(),
        "target_kcal": closure.target_kcal,
        "consumed_kcal": closure.consumed_kcal,
        "delta_kcal": closure.delta_kcal,
    }


def get_closure(user_id: int, day: date) -> DayClosure | None:
    return db.session.scalar(
        select(DayClosure).where(DayClosure.user_id == user_id, DayClosure.log_date == day)
    )


def pending_proposal(user_id: int) -> AdjustmentProposal | None:
    return db.session.scalar(
        select(AdjustmentProposal)
        .where(AdjustmentProposal.user_id == user_id, AdjustmentProposal.status == "pending")
        .order_by(AdjustmentProposal.id.desc())
        .limit(1)
    )


def close_day(user: User, day: date, confirm_low_intake: bool) -> dict[str, Any]:
    today = user_today(user)
    if day > today:
        raise ApiError(422, "FUTURE_DATE", "You cannot finish a day that has not happened")
    if day < today - timedelta(days=MAX_CLOSE_AGE_DAYS):
        raise ApiError(422, "DATE_TOO_OLD", "This day is too old to finish")

    existing = get_closure(user.id, day)
    if existing:
        pending = pending_proposal(user.id)
        matching = pending if pending and pending.source_date == day else None
        return {
            "closure": closure_dict(existing),
            "proposal": proposal_dict(matching) if matching else None,
            "forgiven_kcal": matching.forgiven_kcal if matching else 0,
        }

    count, consumed = db.session.execute(
        select(func.count(), func.coalesce(func.sum(MealLog.kcal), 0)).where(
            MealLog.user_id == user.id, MealLog.log_date == day
        )
    ).one()
    if not count:
        raise ApiError(422, "NOTHING_LOGGED", "Log what you ate before finishing the day")

    body = targets.body_of(targets.require_profile(user.id))
    floor = targets.nutrition.floor_kcal(body, today, targets.nutrition_config())
    if consumed < floor and not confirm_low_intake:
        raise ApiError(409, "CONFIRM_LOW_INTAKE", "That is very little. Did you log everything?")

    base = targets.target_for(user.id, day).kcal
    target = base + kcal_adjustment(user.id, day)
    delta = round(consumed) - target
    closure = DayClosure(
        user_id=user.id,
        log_date=day,
        target_kcal=target,
        consumed_kcal=round(consumed),
        delta_kcal=delta,
    )
    db.session.add(closure)
    db.session.execute(
        update(AdjustmentProposal)
        .where(AdjustmentProposal.user_id == user.id, AdjustmentProposal.status == "pending")
        .values(status="expired")
    )

    proposal = None
    forgiven = 0
    if rebalancing.is_significant(delta, base):
        start = max(day + timedelta(days=1), today)
        pending_kcal = _pending_to_remove(user.id, start)
        result = rebalancing.rebalance(
            pending_kcal + delta, _day_inputs(user, start), _reductions_allowed(user)
        )
        forgiven = result.forgiven_kcal
        # With a previous schedule, an all-zero result still means "cancel what is left".
        if pending_kcal or any(d.kcal_delta for d in result.days):
            proposal = _store(user.id, day, result)

    db.session.flush()
    return {
        "closure": closure_dict(closure),
        "proposal": proposal_dict(proposal) if proposal else None,
        "forgiven_kcal": forgiven,
    }


def _store(user_id: int, source: date, result: rebalancing.Proposal) -> AdjustmentProposal:
    proposal = AdjustmentProposal(
        user_id=user_id,
        source_date=source,
        balance_kcal=result.balance_kcal,
        forgiven_kcal=result.forgiven_kcal,
        status="pending",
        algorithm_version=rebalancing.ALGORITHM_VERSION,
    )
    for day in result.days:
        proposal.days.append(AdjustmentDay(apply_date=day.date, kcal_delta=day.kcal_delta))
        for change in day.changes:
            proposal.items.append(
                AdjustmentItem(
                    apply_date=day.date,
                    plan_meal_item_id=change.plan_meal_item_id,
                    old_grams=change.old_grams,
                    new_grams=change.new_grams,
                    delta_kcal=change.delta.kcal,
                    delta_protein_g=change.delta.protein_g,
                    delta_carbs_g=change.delta.carbs_g,
                    delta_fat_g=change.delta.fat_g,
                )
            )
    db.session.add(proposal)
    db.session.flush()
    return proposal


def _owned(user_id: int, proposal_id: int, status: str) -> AdjustmentProposal:
    proposal = db.session.get(AdjustmentProposal, proposal_id)
    if proposal is None or proposal.user_id != user_id:
        raise ApiError(404, "ADJUSTMENT_NOT_FOUND", "Suggestion not found")
    if proposal.status != status:
        raise ApiError(409, "INVALID_STATE", f"Suggestion is {proposal.status}")
    return proposal


def approve(user: User, proposal_id: int) -> AdjustmentProposal:
    proposal = _owned(user.id, proposal_id, "pending")
    today = user_today(user)
    upcoming = [day for day in proposal.days if day.apply_date >= today]
    if not upcoming:
        raise ApiError(409, "SUGGESTION_EXPIRED", "Those days have already passed")
    proposal.days = upcoming
    proposal.items = [item for item in proposal.items if item.apply_date >= today]

    # The new schedule replaces whatever was left of older ones.
    first = min(day.apply_date for day in upcoming)
    for day_row in db.session.scalars(
        _active_days(user.id).where(AdjustmentDay.apply_date >= first)
    ):
        day_row.superseded_by_id = proposal.id
    proposal.status = "approved"
    proposal.decided_at = utcnow()
    return proposal


def reject(user: User, proposal_id: int) -> AdjustmentProposal:
    proposal = _owned(user.id, proposal_id, "pending")
    proposal.status = "rejected"
    proposal.decided_at = utcnow()
    return proposal


def revert(user: User, proposal_id: int) -> AdjustmentProposal:
    proposal = _owned(user.id, proposal_id, "approved")
    _revert(proposal)
    return proposal


def _revert(proposal: AdjustmentProposal) -> None:
    proposal.status = "reverted"
    proposal.decided_at = utcnow()
    db.session.execute(
        update(AdjustmentDay)
        .where(AdjustmentDay.superseded_by_id == proposal.id)
        .values(superseded_by_id=None)
    )


def cancel_open(user: User) -> None:
    """Drop pending suggestions and future changes after the plan or profile changes."""
    db.session.execute(
        update(AdjustmentProposal)
        .where(AdjustmentProposal.user_id == user.id, AdjustmentProposal.status == "pending")
        .values(status="expired")
    )
    ids = select(AdjustmentProposal.id).where(AdjustmentProposal.user_id == user.id)
    today = user_today(user)
    for model in (AdjustmentDay, AdjustmentItem):
        db.session.execute(
            delete(model).where(model.proposal_id.in_(ids), model.apply_date >= today)
        )
    db.session.expire_all()


def reopen_day(user_id: int, day: date) -> None:
    """A changed log makes the day's closure and suggestion stale."""
    closure = get_closure(user_id, day)
    if closure is None:
        return
    db.session.delete(closure)
    proposals = db.session.scalars(
        select(AdjustmentProposal).where(
            AdjustmentProposal.user_id == user_id,
            AdjustmentProposal.source_date == day,
            AdjustmentProposal.status.in_(("pending", "approved")),
        )
    )
    for proposal in proposals:
        if proposal.status == "pending":
            proposal.status = "expired"
        else:
            _revert(proposal)
    db.session.flush()
