"""A throwaway PostgreSQL per test session, built with the real migrations and seeds."""

import shutil
import tempfile
import uuid
from collections.abc import Iterator
from datetime import UTC, date, datetime
from pathlib import Path
from typing import Any

import pgserver
import pytest
from flask import Flask
from flask.testing import FlaskClient
from flask_migrate import upgrade
from sqlalchemy import delete

from app import create_app
from app.extensions import db
from app.models import User
from app.services import seed


@pytest.fixture(scope="session")
def database_url() -> Iterator[str]:
    data = Path(tempfile.mkdtemp(prefix="yosa-test-"))
    server = pgserver.get_server(data, cleanup_mode="stop")
    yield server.get_uri().replace("postgresql://", "postgresql+psycopg://", 1)
    server.cleanup()
    shutil.rmtree(data, ignore_errors=True)


@pytest.fixture(scope="session")
def app(database_url: str) -> Flask:
    app = create_app(
        "development",
        overrides={
            "SQLALCHEMY_DATABASE_URI": database_url,
            "JWT_SECRET_KEY": "test-only-key-" + "x" * 40,
            "TESTING": True,
        },
    )
    with app.app_context():
        upgrade()
        seed.seed_all()
    return app


@pytest.fixture
def client(app: Flask) -> Iterator[FlaskClient]:
    yield app.test_client()
    with app.app_context():
        db.session.execute(delete(User))
        db.session.commit()


class Api:
    """A signed-in user driving the API."""

    def __init__(self, client: FlaskClient, tokens: dict[str, Any]) -> None:
        self.client = client
        self.tokens = tokens
        self.today: date = datetime.now(UTC).date()

    def call(self, method: str, path: str, expect: int = 200, **kwargs: Any) -> Any:
        response = self.client.open(
            f"/api/v1{path}",
            method=method,
            headers={"Authorization": f"Bearer {self.tokens['access_token']}"},
            **kwargs,
        )
        body = response.get_json()
        assert response.status_code == expect, body
        return body["data"] if expect < 400 else body["error"]

    def profile(self, **changes: Any) -> Any:
        data = {
            "gender": "male",
            "birth_date": "1996-01-15",
            "weight_kg": 80,
            "height_cm": 178,
            "activity_level": "moderate",
            "goal": "cut",
            "meals_per_day": 3,
            **changes,
        }
        return self.call("PUT", "/profile", json=data)

    def food(self, base: str, state: str = "na") -> dict[str, Any]:
        foods = self.call("GET", "/foods?limit=500")
        return next(f for f in foods if f["base_food_id"] == base and f["state"] == state)

    def plan(self, expect: int = 200, **slots: list[tuple[str, str, float]]) -> Any:
        meals = [
            {
                "slot_index": int(name.removeprefix("slot")),
                "items": [
                    {"food_item_id": self.food(base, state)["id"], "weight_grams": grams}
                    for base, state, grams in items
                ],
            }
            for name, items in slots.items()
        ]
        return self.call("PUT", "/plans/current", expect, json={"meals": meals})

    def standard_plan(self, oil_grams: float = 10) -> Any:
        return self.plan(
            slot1=[
                ("oats", "na", 60),
                ("milk_low", "na", 250),
                ("banana", "na", 118),
                ("egg_boiled", "na", 100),
            ],
            slot2=[
                ("chicken_breast", "cooked", 180),
                ("rice_white", "cooked", 250),
                ("olive_oil", "na", oil_grams),
            ],
            slot3=[
                ("tuna", "na", 120),
                ("bread_baladi", "na", 128),
                ("apple", "na", 180),
                ("yogurt_greek", "na", 200),
            ],
        )

    def log(self, expect: int = 201, **changes: Any) -> Any:
        data = {
            "weight_grams": 100,
            "meal_type": "lunch",
            "logged_at": datetime.now(UTC).isoformat(),
            "log_date": self.today.isoformat(),
            "client_uuid": str(uuid.uuid4()),
            **changes,
        }
        return self.call("POST", "/logs", expect, json=data)

    def eat_kcal(self, kcal: float) -> Any:
        """Log one custom food worth `kcal` calories."""
        return self.log(
            custom_food={
                "name": "Test food",
                "kcal_per_100g": 500,
                "protein_g": 20,
                "carbs_g": 50,
                "fat_g": 20,
            },
            weight_grams=kcal / 5,
        )


@pytest.fixture
def api(client: FlaskClient) -> Api:
    response = client.post("/api/v1/auth/guest", json={"name": "Omar", "timezone": "UTC"})
    assert response.status_code == 201, response.get_json()
    return Api(client, response.get_json()["data"])
