"""Profile storage and versioned daily targets."""

from dataclasses import asdict
from datetime import date
from typing import Any

from flask import current_app
from sqlalchemy import select

from app.errors import ApiError
from app.extensions import db
from app.models import DailyTarget, User, UserProfile
from app.schemas import ProfileIn
from app.services import nutrition
from app.services.clock import user_today
from app.services.nutrition_config import NutritionConfig


def nutrition_config() -> NutritionConfig:
    return NutritionConfig.with_overrides(current_app.config["NUTRITION"])


def require_profile(user_id: int) -> UserProfile:
    profile = db.session.get(UserProfile, user_id)
    if profile is None:
        raise ApiError(409, "PROFILE_REQUIRED", "Complete the setup questions first")
    return profile


def body_of(profile: UserProfile) -> nutrition.Body:
    return nutrition.Body(
        gender=profile.gender,
        birth_date=profile.birth_date,
        weight_kg=profile.weight_kg,
        height_cm=profile.height_cm,
        activity_level=profile.activity_level,
        goal=profile.goal,
    )


def save_profile(user: User, data: ProfileIn) -> DailyTarget:
    today = user_today(user)
    body = nutrition.Body(
        data.gender,
        data.birth_date,
        data.weight_kg,
        data.height_cm,
        data.activity_level,
        data.goal,
    )
    try:
        targets = nutrition.calculate_targets(body, today, nutrition_config())
    except nutrition.AgeNotAllowedError as error:
        raise ApiError(422, "AGE_NOT_ALLOWED", str(error)) from error

    profile = db.session.get(UserProfile, user.id) or UserProfile(user_id=user.id)
    for field, value in data.model_dump().items():
        setattr(profile, field, value)
    db.session.add(profile)

    row = db.session.scalar(
        select(DailyTarget).where(
            DailyTarget.user_id == user.id, DailyTarget.effective_from == today
        )
    ) or DailyTarget(user_id=user.id, effective_from=today)
    for field, value in asdict(targets).items():
        setattr(row, field, value)
    row.formula_version = nutrition.FORMULA_VERSION
    db.session.add(row)
    db.session.flush()
    return row


def target_for(user_id: int, day: date) -> DailyTarget:
    """The target in force on `day`; days before the first target use the first one."""
    statement = select(DailyTarget).where(DailyTarget.user_id == user_id)
    row = db.session.scalar(
        statement.where(DailyTarget.effective_from <= day)
        .order_by(DailyTarget.effective_from.desc())
        .limit(1)
    ) or db.session.scalar(statement.order_by(DailyTarget.effective_from).limit(1))
    if row is None:
        raise ApiError(409, "PROFILE_REQUIRED", "Complete the setup questions first")
    return row


def target_dict(target: DailyTarget, kcal_adjustment: int = 0) -> dict[str, Any]:
    return {
        "kcal": target.kcal + kcal_adjustment,
        "base_kcal": target.kcal,
        "kcal_adjustment": kcal_adjustment,
        "protein_g": target.protein_g,
        "carbs_g": target.carbs_g,
        "fat_g": target.fat_g,
        "water_ml": target.water_ml,
        "bmr": target.bmr,
        "tdee": target.tdee,
    }
