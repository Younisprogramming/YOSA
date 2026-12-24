"""Input schemas. Unknown fields are rejected, so clients cannot send their own macros."""

from datetime import date
from typing import Literal
from uuid import UUID
from zoneinfo import ZoneInfo, ZoneInfoNotFoundError

from pydantic import (
    AwareDatetime,
    BaseModel,
    ConfigDict,
    Field,
    field_validator,
    model_validator,
)

Locale = Literal["en", "ar"]
MealType = Literal["breakfast", "lunch", "dinner", "snack"]


class Schema(BaseModel):
    model_config = ConfigDict(extra="forbid", str_strip_whitespace=True, allow_inf_nan=False)


class GuestIn(Schema):
    name: str = Field(min_length=1, max_length=60)
    locale: Locale = "en"
    timezone: str = Field(default="Africa/Cairo", max_length=64)

    @field_validator("timezone")
    @classmethod
    def known_timezone(cls, value: str) -> str:
        try:
            ZoneInfo(value)
        except (ZoneInfoNotFoundError, ValueError) as error:
            raise ValueError("Unknown timezone") from error
        return value


class MePatch(Schema):
    name: str | None = Field(default=None, min_length=1, max_length=60)
    locale: Locale | None = None
    digit_style: Literal["western", "arabic"] | None = None


class ProfileIn(Schema):
    gender: Literal["male", "female"]
    birth_date: date
    weight_kg: float = Field(ge=30, le=300)
    height_cm: float = Field(ge=100, le=250)
    activity_level: Literal["sedentary", "light", "moderate", "very_active"]
    goal: Literal["cut", "lean_bulk"]
    meals_per_day: int = Field(ge=3, le=5)

    @field_validator("birth_date")
    @classmethod
    def plausible_birth_date(cls, value: date) -> date:
        if value.year < 1900 or value > date.today():
            raise ValueError("Invalid birth date")
        return value


class CustomFoodIn(Schema):
    name: str = Field(min_length=1, max_length=120)
    kcal_per_100g: float = Field(ge=0, le=900)
    protein_g: float = Field(ge=0, le=100)
    carbs_g: float = Field(ge=0, le=100)
    fat_g: float = Field(ge=0, le=100)

    @model_validator(mode="after")
    def macros_fit(self) -> "CustomFoodIn":
        if self.protein_g + self.carbs_g + self.fat_g > 100.5:
            raise ValueError("Protein, carbs and fat cannot exceed 100 g per 100 g")
        return self


class PlanItemIn(Schema):
    food_item_id: int
    weight_grams: float = Field(gt=0, le=5000)


class PlanMealIn(Schema):
    slot_index: int = Field(ge=1, le=5)
    items: list[PlanItemIn] = Field(max_length=20)


class PlanIn(Schema):
    meals: list[PlanMealIn] = Field(max_length=5)


class LogIn(Schema):
    food_item_id: int | None = None
    custom_food: CustomFoodIn | None = None
    weight_grams: float = Field(gt=0, le=5000)
    meal_type: MealType
    logged_at: AwareDatetime
    log_date: date
    source: Literal["manual", "from_plan"] = "manual"
    plan_meal_id: int | None = None
    client_uuid: UUID

    @model_validator(mode="after")
    def one_food(self) -> "LogIn":
        if (self.food_item_id is None) == (self.custom_food is None):
            raise ValueError("Send either food_item_id or custom_food")
        return self


class LogPatch(Schema):
    weight_grams: float | None = Field(default=None, gt=0, le=5000)
    meal_type: MealType | None = None


class WaterIn(Schema):
    volume_ml: int = Field(gt=0, le=3000)
    container: Literal["large_bottle", "small_bottle", "small_cup", "custom"]
    logged_at: AwareDatetime
    log_date: date
    client_uuid: UUID


class CloseDayIn(Schema):
    confirm_low_intake: bool = False


class SwapIn(Schema):
    template_id: int
