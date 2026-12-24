"""Food catalog queries. Private foods are visible only to their creator."""

import re
import uuid
from typing import Any

from sqlalchemy import Select, or_, select

from app.errors import ApiError
from app.extensions import db
from app.models import FoodItem

_DIACRITICS = re.compile(r"[\u064b-\u065f\u0670\u0640]")
_LETTERS = str.maketrans({"أ": "ا", "إ": "ا", "آ": "ا", "ة": "ه", "ى": "ي"})


def normalize(text: str) -> str:
    return _DIACRITICS.sub("", text.lower()).translate(_LETTERS).strip()


def _visible(user_id: int) -> Select[FoodItem]:
    return select(FoodItem).where(
        or_(FoodItem.verification_status == "verified", FoodItem.created_by_user_id == user_id)
    )


def get_food(user_id: int, food_id: int) -> FoodItem:
    food = db.session.scalar(_visible(user_id).where(FoodItem.id == food_id))
    if food is None:
        raise ApiError(404, "FOOD_NOT_FOUND", "Food not found")
    return food


def search(user_id: int, query: str, category: str | None, limit: int) -> list[FoodItem]:
    statement = _visible(user_id)
    for word in normalize(query).split():
        statement = statement.where(FoodItem.search_text.contains(word, autoescape=True))
    if category:
        statement = statement.where(FoodItem.category == category)
    statement = statement.order_by(FoodItem.name_en, FoodItem.base_food_id, FoodItem.state)
    return list(db.session.scalars(statement.limit(limit)))


def create_custom(
    user_id: int, name: str, kcal: float, protein: float, carbs: float, fat: float
) -> FoodItem:
    food = FoodItem(
        base_food_id=f"custom-{uuid.uuid4().hex}",
        name_en=name,
        name_ar=name,
        category="dishes",
        state="na",
        kcal_per_100g=kcal,
        protein_g=protein,
        carbs_g=carbs,
        fat_g=fat,
        verification_status="user_submitted",
        source="user",
        common_portions=[],
        adjust_type="scalable",
        step_grams=10,
        created_by_user_id=user_id,
        search_text=normalize(name),
    )
    db.session.add(food)
    db.session.flush()
    return food


def food_dict(food: FoodItem) -> dict[str, Any]:
    return {
        "id": food.id,
        "base_food_id": food.base_food_id,
        "name_en": food.name_en,
        "name_ar": food.name_ar,
        "category": food.category,
        "state": food.state,
        "kcal_per_100g": food.kcal_per_100g,
        "protein_g": food.protein_g,
        "carbs_g": food.carbs_g,
        "fat_g": food.fat_g,
        "verification_status": food.verification_status,
        "common_portions": food.common_portions,
        "adjust_type": food.adjust_type,
        "unit_grams": food.unit_grams,
    }
