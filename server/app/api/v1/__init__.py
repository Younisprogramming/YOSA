from flask import Blueprint, Flask, Response

from app.api.v1 import auth, days, foods, goals, logs, meals
from app.errors import ok

health = Blueprint("health", __name__)


@health.get("/health")
def get_health() -> tuple[Response, int]:
    return ok({"status": "ok"})


def register(app: Flask) -> None:
    for module_bp in (health, auth.bp, goals.bp, foods.bp, meals.bp, logs.bp, days.bp):
        app.register_blueprint(module_bp, url_prefix="/api/v1")
