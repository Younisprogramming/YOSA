"""SQLAlchemy models. Change tables only through Flask-Migrate."""

from datetime import UTC, date, datetime
from typing import TYPE_CHECKING, Any

from sqlalchemy import JSON, ForeignKey, Index, String, UniqueConstraint
from sqlalchemy.orm import Mapped, mapped_column, relationship

from app.extensions import Base, db

# Type checkers cannot see the dynamic `db.Model`; it is built from `Base`.
if TYPE_CHECKING:
    Model = Base
else:
    Model = db.Model


def utcnow() -> datetime:
    return datetime.now(UTC)


Timestamp = db.DateTime(timezone=True)


def user_fk() -> Mapped[int]:
    return mapped_column(ForeignKey("users.id", ondelete="CASCADE"), index=True)


class User(Model):
    __tablename__ = "users"

    id: Mapped[int] = mapped_column(primary_key=True)
    name: Mapped[str] = mapped_column(String(60))
    is_guest: Mapped[bool] = mapped_column(default=True)
    locale: Mapped[str] = mapped_column(String(5), default="en")
    timezone: Mapped[str] = mapped_column(String(64), default="Africa/Cairo")
    digit_style: Mapped[str] = mapped_column(String(10), default="western")
    created_at: Mapped[datetime] = mapped_column(Timestamp, default=utcnow)


class RefreshToken(Model):
    __tablename__ = "refresh_tokens"

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    token_hash: Mapped[str] = mapped_column(String(64), unique=True)
    expires_at: Mapped[datetime] = mapped_column(Timestamp)
    revoked_at: Mapped[datetime | None] = mapped_column(Timestamp)


class UserProfile(Model):
    __tablename__ = "user_profiles"

    user_id: Mapped[int] = mapped_column(
        ForeignKey("users.id", ondelete="CASCADE"), primary_key=True
    )
    gender: Mapped[str] = mapped_column(String(6))
    birth_date: Mapped[date]
    weight_kg: Mapped[float]
    height_cm: Mapped[float]
    activity_level: Mapped[str] = mapped_column(String(12))
    goal: Mapped[str] = mapped_column(String(10))
    meals_per_day: Mapped[int]
    updated_at: Mapped[datetime] = mapped_column(Timestamp, default=utcnow, onupdate=utcnow)


class DailyTarget(Model):
    __tablename__ = "daily_targets"
    __table_args__ = (UniqueConstraint("user_id", "effective_from"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    effective_from: Mapped[date]
    bmr: Mapped[int]
    tdee: Mapped[int]
    kcal: Mapped[int]
    protein_g: Mapped[int]
    carbs_g: Mapped[int]
    fat_g: Mapped[int]
    water_ml: Mapped[int]
    formula_version: Mapped[str] = mapped_column(String(20))


class FoodItem(Model):
    __tablename__ = "food_items"
    __table_args__ = (UniqueConstraint("base_food_id", "state"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    base_food_id: Mapped[str] = mapped_column(String(60), index=True)
    name_en: Mapped[str] = mapped_column(String(120))
    name_ar: Mapped[str] = mapped_column(String(120))
    category: Mapped[str] = mapped_column(String(20), index=True)
    state: Mapped[str] = mapped_column(String(6))
    kcal_per_100g: Mapped[float]
    protein_g: Mapped[float]
    carbs_g: Mapped[float]
    fat_g: Mapped[float]
    verification_status: Mapped[str] = mapped_column(String(14))
    source: Mapped[str] = mapped_column(String(160))
    updated_at: Mapped[datetime] = mapped_column(Timestamp, default=utcnow, onupdate=utcnow)
    common_portions: Mapped[list[dict[str, Any]]] = mapped_column(JSON, default=list)
    adjust_type: Mapped[str] = mapped_column(String(8), default="scalable")
    unit_grams: Mapped[float | None]
    step_grams: Mapped[float | None]
    created_by_user_id: Mapped[int | None] = mapped_column(
        ForeignKey("users.id", ondelete="CASCADE"), index=True
    )
    search_text: Mapped[str] = mapped_column(String(300), default="")


class MealPlan(Model):
    __tablename__ = "meal_plans"

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    is_active: Mapped[bool] = mapped_column(default=True)
    created_at: Mapped[datetime] = mapped_column(Timestamp, default=utcnow)

    meals: Mapped[list["PlanMeal"]] = relationship(
        back_populates="plan", cascade="all, delete-orphan", order_by="PlanMeal.slot_index"
    )


class PlanMeal(Model):
    __tablename__ = "plan_meals"
    __table_args__ = (UniqueConstraint("meal_plan_id", "slot_index"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    meal_plan_id: Mapped[int] = mapped_column(
        ForeignKey("meal_plans.id", ondelete="CASCADE"), index=True
    )
    slot_index: Mapped[int]
    meal_type: Mapped[str] = mapped_column(String(10))

    plan: Mapped[MealPlan] = relationship(back_populates="meals")
    items: Mapped[list["PlanMealItem"]] = relationship(
        cascade="all, delete-orphan", order_by="PlanMealItem.id"
    )


class PlanMealItem(Model):
    __tablename__ = "plan_meal_items"

    id: Mapped[int] = mapped_column(primary_key=True)
    plan_meal_id: Mapped[int] = mapped_column(
        ForeignKey("plan_meals.id", ondelete="CASCADE"), index=True
    )
    food_item_id: Mapped[int] = mapped_column(ForeignKey("food_items.id", ondelete="CASCADE"))
    weight_grams: Mapped[float]
    state: Mapped[str] = mapped_column(String(6))

    food: Mapped[FoodItem] = relationship()


class MealLog(Model):
    """What the user actually ate. Macros are a snapshot taken at log time."""

    __tablename__ = "meal_logs"
    __table_args__ = (
        UniqueConstraint("user_id", "client_uuid"),
        Index("ix_meal_logs_user_date", "user_id", "log_date"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    food_item_id: Mapped[int | None] = mapped_column(
        ForeignKey("food_items.id", ondelete="SET NULL")
    )
    custom_name: Mapped[str | None] = mapped_column(String(120))
    weight_grams: Mapped[float]
    state_logged: Mapped[str] = mapped_column(String(6))
    meal_type: Mapped[str] = mapped_column(String(10))
    kcal: Mapped[float]
    protein_g: Mapped[float]
    carbs_g: Mapped[float]
    fat_g: Mapped[float]
    logged_at: Mapped[datetime] = mapped_column(Timestamp)
    created_at: Mapped[datetime] = mapped_column(Timestamp, default=utcnow)
    source: Mapped[str] = mapped_column(String(10), default="manual")
    plan_meal_id: Mapped[int | None] = mapped_column(
        ForeignKey("plan_meals.id", ondelete="SET NULL")
    )
    log_date: Mapped[date]
    client_uuid: Mapped[str] = mapped_column(String(36))

    food: Mapped[FoodItem | None] = relationship()


class WaterLog(Model):
    __tablename__ = "water_logs"
    __table_args__ = (
        UniqueConstraint("user_id", "client_uuid"),
        Index("ix_water_logs_user_date", "user_id", "log_date"),
    )

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    volume_ml: Mapped[int]
    container: Mapped[str] = mapped_column(String(14))
    logged_at: Mapped[datetime] = mapped_column(Timestamp)
    log_date: Mapped[date]
    client_uuid: Mapped[str] = mapped_column(String(36))


class DayClosure(Model):
    __tablename__ = "day_closures"
    __table_args__ = (UniqueConstraint("user_id", "log_date"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    log_date: Mapped[date]
    target_kcal: Mapped[int]
    consumed_kcal: Mapped[int]
    delta_kcal: Mapped[int]
    closed_at: Mapped[datetime] = mapped_column(Timestamp, default=utcnow)


class AdjustmentProposal(Model):
    __tablename__ = "adjustment_proposals"

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    source_date: Mapped[date]
    # Positive balance means calories to remove.
    balance_kcal: Mapped[int]
    forgiven_kcal: Mapped[int]
    status: Mapped[str] = mapped_column(String(10), default="pending")
    algorithm_version: Mapped[str] = mapped_column(String(20))
    created_at: Mapped[datetime] = mapped_column(Timestamp, default=utcnow)
    decided_at: Mapped[datetime | None] = mapped_column(Timestamp)

    days: Mapped[list["AdjustmentDay"]] = relationship(
        cascade="all, delete-orphan",
        order_by="AdjustmentDay.apply_date",
        foreign_keys="AdjustmentDay.proposal_id",
    )
    items: Mapped[list["AdjustmentItem"]] = relationship(
        cascade="all, delete-orphan", order_by="AdjustmentItem.id"
    )


class AdjustmentDay(Model):
    """Change to one day's calorie target."""

    __tablename__ = "adjustment_days"

    id: Mapped[int] = mapped_column(primary_key=True)
    proposal_id: Mapped[int] = mapped_column(
        ForeignKey("adjustment_proposals.id", ondelete="CASCADE"), index=True
    )
    apply_date: Mapped[date]
    kcal_delta: Mapped[int]
    superseded_by_id: Mapped[int | None] = mapped_column(
        ForeignKey("adjustment_proposals.id", ondelete="SET NULL")
    )


class AdjustmentItem(Model):
    __tablename__ = "adjustment_items"

    id: Mapped[int] = mapped_column(primary_key=True)
    proposal_id: Mapped[int] = mapped_column(
        ForeignKey("adjustment_proposals.id", ondelete="CASCADE"), index=True
    )
    apply_date: Mapped[date]
    plan_meal_item_id: Mapped[int] = mapped_column(
        ForeignKey("plan_meal_items.id", ondelete="CASCADE")
    )
    old_grams: Mapped[float]
    new_grams: Mapped[float]
    delta_kcal: Mapped[float]
    delta_protein_g: Mapped[float]
    delta_carbs_g: Mapped[float]
    delta_fat_g: Mapped[float]

    plan_item: Mapped[PlanMealItem] = relationship()


class Entitlement(Model):
    __tablename__ = "entitlements"
    __table_args__ = (UniqueConstraint("user_id", "feature"),)

    id: Mapped[int] = mapped_column(primary_key=True)
    user_id: Mapped[int] = user_fk()
    feature: Mapped[str] = mapped_column(String(20))
    status: Mapped[str] = mapped_column(String(10), default="active")
    source: Mapped[str] = mapped_column(String(20))
    expires_at: Mapped[datetime | None] = mapped_column(Timestamp)


class MealTemplate(Model):
    __tablename__ = "meal_templates"

    id: Mapped[int] = mapped_column(primary_key=True)
    slug: Mapped[str] = mapped_column(String(60), unique=True)
    name_en: Mapped[str] = mapped_column(String(120))
    name_ar: Mapped[str] = mapped_column(String(120))
    meal_type: Mapped[str] = mapped_column(String(10))

    items: Mapped[list["MealTemplateItem"]] = relationship(
        cascade="all, delete-orphan", order_by="MealTemplateItem.id"
    )


class MealTemplateItem(Model):
    __tablename__ = "meal_template_items"

    id: Mapped[int] = mapped_column(primary_key=True)
    template_id: Mapped[int] = mapped_column(
        ForeignKey("meal_templates.id", ondelete="CASCADE"), index=True
    )
    food_item_id: Mapped[int] = mapped_column(ForeignKey("food_items.id", ondelete="CASCADE"))
    weight_grams: Mapped[float]

    food: Mapped[FoodItem] = relationship()
