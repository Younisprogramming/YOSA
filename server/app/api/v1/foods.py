"""Food catalog."""

from flask import Blueprint, Response, request

from app.api.common import commit, current_user, login_required, parse
from app.errors import ok
from app.schemas import CustomFoodIn
from app.services import foods

bp = Blueprint("foods", __name__)


@bp.get("/foods")
@login_required
def search_foods() -> tuple[Response, int]:
    limit = min(max(request.args.get("limit", 200, type=int), 1), 500)
    results = foods.search(
        current_user().id,
        request.args.get("q", "")[:80],
        request.args.get("category"),
        limit,
    )
    return ok([foods.food_dict(food) for food in results])


@bp.post("/foods")
@login_required
def create_food() -> tuple[Response, int]:
    data = parse(CustomFoodIn)
    food = foods.create_custom(
        current_user().id,
        data.name,
        data.kcal_per_100g,
        data.protein_g,
        data.carbs_g,
        data.fat_g,
    )
    commit()
    return ok(foods.food_dict(food), 201)
