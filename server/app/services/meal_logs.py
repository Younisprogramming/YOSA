"""Meal logs. Calories and macros are computed here and stored as a snapshot."""

from datetime import date, timedelta
from typing import Any

from sqlalchemy import select

from app.errors import ApiError
from app.extensions import db
from app.models import MealLog, MealPlan, PlanMeal, User
from app.schemas import LogIn, LogPatch
from app.services import adjustments, foods, targets
from app.services.clock import user_today
from app.services.meal_budget import Macros, macros_for, total

MAX_BACKDATE_DAYS = 30


def check_log_date(user: User, day: date) -> None:
    today = user_today(user)
    # One day of slack covers a device whose timezone differs from the stored one.
    if day > today + timedelta(days=1) or day < today - timedelta(days=MAX_BACKDATE_DAYS):
        raise ApiError(422, "INVALID_LOG_DATE", "That date cannot be logged")


def create_log(user: User, data: LogIn) -> tuple[MealLog, bool]:
    """Return the log and whether it was newly created. Retries are idempotent."""
    existing = db.session.scalar(
        select(MealLog).where(
            MealLog.user_id == user.id, MealLog.client_uuid == str(data.client_uuid)
        )
    )
    if existing:
        return existing, False
    check_log_date(user, data.log_date)

    if data.plan_meal_id is not None:
        owner = db.session.scalar(
            select(MealPlan.user_id)
            .join(PlanMeal, PlanMeal.meal_plan_id == MealPlan.id)
            .where(PlanMeal.id == data.plan_meal_id)
        )
        if owner != user.id:
            raise ApiError(404, "PLAN_MEAL_NOT_FOUND", "Meal not found")

    custom_name = None
    if data.custom_food is not None:
        custom = data.custom_food
        food = foods.create_custom(
            user.id,
            custom.name,
            custom.kcal_per_100g,
            custom.protein_g,
            custom.carbs_g,
            custom.fat_g,
        )
        custom_name = custom.name
    else:
        assert data.food_item_id is not None  # guaranteed by the schema
        food = foods.get_food(user.id, data.food_item_id)

    macros = macros_for(food, data.weight_grams)
    log = MealLog(
        user_id=user.id,
        food_item_id=food.id,
        custom_name=custom_name,
        weight_grams=data.weight_grams,
        state_logged=food.state,
        meal_type=data.meal_type,
        logged_at=data.logged_at,
        log_date=data.log_date,
        source=data.source,
        plan_meal_id=data.plan_meal_id,
        client_uuid=str(data.client_uuid),
        **macros.rounded(),
    )
    adjustments.reopen_day(user.id, data.log_date)
    db.session.add(log)
    db.session.flush()
    return log, True


def _owned(user_id: int, log_id: int) -> MealLog:
    log = db.session.get(MealLog, log_id)
    if log is None or log.user_id != user_id:
        raise ApiError(404, "LOG_NOT_FOUND", "Log not found")
    return log


def update_log(user: User, log_id: int, data: LogPatch) -> MealLog:
    log = _owned(user.id, log_id)
    if data.weight_grams is not None:
        # Scale the stored snapshot; the food row may have changed since.
        ratio = data.weight_grams / log.weight_grams
        for name in ("kcal", "protein_g", "carbs_g", "fat_g"):
            setattr(log, name, round(getattr(log, name) * ratio, 1))
        log.weight_grams = data.weight_grams
    if data.meal_type is not None:
        log.meal_type = data.meal_type
    adjustments.reopen_day(user.id, log.log_date)
    return log


def delete_log(user: User, log_id: int) -> None:
    log = _owned(user.id, log_id)
    adjustments.reopen_day(user.id, log.log_date)
    db.session.delete(log)


def log_dict(log: MealLog) -> dict[str, Any]:
    return {
        "id": log.id,
        "food_item_id": log.food_item_id,
        "custom_name": log.custom_name,
        "name_en": log.food.name_en if log.food else log.custom_name,
        "name_ar": log.food.name_ar if log.food else log.custom_name,
        "weight_grams": log.weight_grams,
        "state_logged": log.state_logged,
        "meal_type": log.meal_type,
        "kcal": log.kcal,
        "protein_g": log.protein_g,
        "carbs_g": log.carbs_g,
        "fat_g": log.fat_g,
        "logged_at": log.logged_at.isoformat(),
        "log_date": log.log_date.isoformat(),
        "source": log.source,
        "plan_meal_id": log.plan_meal_id,
        "client_uuid": log.client_uuid,
    }


def _macros(log: MealLog) -> Macros:
    return Macros(log.kcal, log.protein_g, log.carbs_g, log.fat_g)


def logs_between(user_id: int, start: date, end: date) -> list[MealLog]:
    return list(
        db.session.scalars(
            select(MealLog)
            .where(MealLog.user_id == user_id, MealLog.log_date.between(start, end))
            .order_by(MealLog.logged_at, MealLog.id)
        )
    )


def day_logs(user_id: int, day: date) -> dict[str, Any]:
    logs = logs_between(user_id, day, day)
    return {
        "logs": [log_dict(log) for log in logs],
        "totals": total([_macros(log) for log in logs]).rounded(),
    }


def week_start(day: date, starts_on: int) -> date:
    return day - timedelta(days=(day.weekday() - starts_on) % 7)


def weekly(user: User, day: date, starts_on: int) -> dict[str, Any]:
    start = week_start(day, starts_on)
    end = start + timedelta(days=6)
    logs = logs_between(user.id, start, end)

    days = []
    logged_days: list[Macros] = []
    logged_target = 0
    for offset in range(7):
        current = start + timedelta(days=offset)
        entries = [_macros(log) for log in logs if log.log_date == current]
        macros = total(entries)
        target = targets.target_for(user.id, current).kcal
        target += adjustments.kcal_adjustment(user.id, current)
        if entries:
            logged_days.append(macros)
            logged_target += target
        days.append(
            {
                "date": current.isoformat(),
                "logged": bool(entries),
                "target_kcal": target,
                **macros.rounded(),
            }
        )

    totals = total(logged_days)
    count = len(logged_days)
    average = Macros(
        totals.kcal / count, totals.protein_g / count, totals.carbs_g / count, totals.fat_g / count
    ) if count else Macros()
    return {
        "week_start": start.isoformat(),
        "week_end": end.isoformat(),
        "days": days,
        "logged_days": count,
        "totals": totals.rounded(),
        "average": average.rounded(),
        # Unlogged days are excluded so they do not read as a huge deficit.
        "logged_target_kcal": logged_target,
    }
