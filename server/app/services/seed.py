"""Idempotent loading of the curated food list and meal templates."""

import json
from pathlib import Path

from sqlalchemy import select

from app.extensions import db
from app.models import FoodItem, MealTemplate, MealTemplateItem
from app.services.foods import normalize

SEEDS = Path(__file__).resolve().parents[2] / "seeds"


def seed_foods(path: Path = SEEDS / "foods.json") -> int:
    rows = json.loads(path.read_text(encoding="utf-8"))
    existing = {
        (food.base_food_id, food.state): food
        for food in db.session.scalars(
            select(FoodItem).where(FoodItem.created_by_user_id.is_(None))
        )
    }
    for row in rows:
        food = existing.get((row["base_food_id"], row["state"])) or FoodItem()
        for field, value in row.items():
            setattr(food, field, value)
        food.verification_status = "verified"
        food.search_text = normalize(f"{row['name_en']} {row['name_ar']}")
        db.session.add(food)
    db.session.flush()
    return len(rows)


def seed_templates(path: Path = SEEDS / "templates.json") -> int:
    rows = json.loads(path.read_text(encoding="utf-8"))
    foods = {
        (food.base_food_id, food.state): food
        for food in db.session.scalars(
            select(FoodItem).where(FoodItem.created_by_user_id.is_(None))
        )
    }
    existing = {t.slug: t for t in db.session.scalars(select(MealTemplate))}
    for row in rows:
        template = existing.get(row["slug"]) or MealTemplate(slug=row["slug"])
        template.name_en = row["name_en"]
        template.name_ar = row["name_ar"]
        template.meal_type = row["meal_type"]
        template.items = [
            MealTemplateItem(food=foods[(base, state)], weight_grams=grams)
            for base, state, grams in row["items"]
        ]
        db.session.add(template)
    db.session.flush()
    return len(rows)


def seed_all() -> tuple[int, int]:
    counts = seed_foods(), seed_templates()
    db.session.commit()
    return counts
