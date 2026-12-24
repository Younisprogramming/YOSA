from datetime import timedelta
from typing import Any

from flask import Flask
from flask.testing import FlaskClient

from app.extensions import db
from app.models import FoodItem
from app.services import entitlements
from tests.conftest import Api


def day(api: Api, offset: int = 0) -> Any:
    return api.call("GET", f"/days/{api.today + timedelta(days=offset)}")


def test_requires_sign_in_and_uses_envelope(client: FlaskClient) -> None:
    response = client.get("/api/v1/account")
    assert response.status_code == 401
    assert response.get_json() == {
        "data": None,
        "error": {"code": "UNAUTHORIZED", "message": "Sign in required"},
    }


def test_guest_defaults_to_english_and_can_refresh(api: Api) -> None:
    assert api.tokens["user"]["locale"] == "en"
    response = api.client.post(
        "/api/v1/auth/refresh",
        headers={"Authorization": f"Bearer {api.tokens['refresh_token']}"},
    )
    assert response.status_code == 200
    api.tokens = response.get_json()["data"]
    assert api.call("PATCH", "/account", json={"locale": "ar"})["locale"] == "ar"


def test_profile_gives_targets_and_rejects_children(api: Api) -> None:
    assert api.call("GET", "/profile", 409)["code"] == "PROFILE_REQUIRED"
    assert api.profile()["target"]["kcal"] > 1500
    error = api.call(
        "PUT",
        "/profile",
        422,
        json={
            "gender": "male",
            "birth_date": api.today.replace(year=api.today.year - 10, day=1).isoformat(),
            "weight_kg": 35,
            "height_cm": 140,
            "activity_level": "light",
            "goal": "cut",
            "meals_per_day": 3,
        },
    )
    assert error["code"] == "AGE_NOT_ALLOWED"


def test_food_search_handles_arabic_spelling(api: Api) -> None:
    for query in ("أرز", "ارز", "rice"):
        names = {f["base_food_id"] for f in api.call("GET", f"/foods?q={query}")}
        assert "rice_white" in names, query
    states = {f["state"] for f in api.call("GET", "/foods?q=white rice")}
    assert states == {"raw", "cooked"}


def test_plan_over_budget_is_rejected(api: Api) -> None:
    api.profile()
    error = api.plan(422, slot1=[("olive_oil", "na", 400)])
    assert error["code"] == "BUDGET_EXCEEDED"
    assert "kcal" in error["details"]["exceeded"]


def test_over_budget_plan_can_still_be_reduced(api: Api) -> None:
    api.profile()
    api.standard_plan()
    api.profile(weight_kg=55, activity_level="sedentary", gender="female", height_cm=160)
    meals = api.call("GET", "/plans/current")["meals"]
    body = [
        {
            "slot_index": meal["slot_index"],
            "items": [
                {"food_item_id": i["food"]["id"], "weight_grams": i["base_weight_grams"]}
                for i in meal["items"]
            ],
        }
        for meal in meals
    ]
    body[0]["items"] = body[0]["items"][:1]
    api.call("PUT", "/plans/current", json={"meals": body})
    body[0]["items"][0]["weight_grams"] *= 3
    assert api.call("PUT", "/plans/current", 422, json={"meals": body})["code"] == (
        "BUDGET_EXCEEDED"
    )


def test_full_plan_is_saved(api: Api) -> None:
    api.profile()
    plan = api.standard_plan()
    assert plan["is_complete"]
    assert [m["meal_type"] for m in plan["meals"]] == ["breakfast", "lunch", "dinner"]


def test_log_macros_are_computed_and_snapshotted(api: Api, app: Flask) -> None:
    api.profile()
    rice = api.food("rice_white", "cooked")
    payload = {"food_item_id": rice["id"], "weight_grams": 200, "client_uuid": "a" * 32}
    log = api.log(**payload)
    assert log["kcal"] == round(rice["kcal_per_100g"] * 2, 1)
    assert log["state_logged"] == "cooked"
    assert api.log(200, **payload)["id"] == log["id"]  # retry
    assert api.log(422, food_item_id=rice["id"], kcal=1)["code"] == "VALIDATION_ERROR"

    with app.app_context():
        db.session.get_one(FoodItem, rice["id"]).kcal_per_100g += 100
        db.session.commit()
    edited = api.call("PATCH", f"/logs/{log['id']}", json={"weight_grams": 100})
    assert edited["kcal"] == round(log["kcal"] / 2, 1)
    with app.app_context():
        db.session.get_one(FoodItem, rice["id"]).kcal_per_100g -= 100
        db.session.commit()


def test_custom_food_is_private(api: Api, client: FlaskClient) -> None:
    api.profile()
    api.eat_kcal(300)
    response = client.post("/api/v1/auth/guest", json={"name": "Sara", "timezone": "UTC"})
    other = Api(client, response.get_json()["data"])
    assert other.call("GET", "/foods?q=test food") == []
    assert len(api.call("GET", "/foods?q=test food")) == 1


def test_surplus_suggestion_needs_approval_and_can_be_undone(api: Api) -> None:
    target = api.profile()["target"]["kcal"]
    # Extra oil fills the target, so a surplus has to come out of the food.
    api.standard_plan(oil_grams=30)
    assert api.call("POST", f"/days/{api.today}/close", 422)["code"] == "NOTHING_LOGGED"
    api.eat_kcal(target + 400)

    result = api.call("POST", f"/days/{api.today}/close")
    assert result["closure"]["delta_kcal"] == 400
    proposal = result["proposal"]
    assert proposal["status"] == "pending"
    assert -430 <= sum(d["kcal_delta"] for d in proposal["days"]) <= -370
    assert day(api, 1)["target"]["kcal"] == target  # nothing changes before approval

    api.call("POST", f"/adjustments/{proposal['id']}/approve")
    tomorrow = day(api, 1)
    assert tomorrow["target"]["kcal"] == target + proposal["days"][0]["kcal_delta"]
    items = [i for m in tomorrow["plan"]["meals"] for i in m["items"]]
    assert any(i["weight_grams"] < i["base_weight_grams"] for i in items)
    assert day(api, 5)["target"]["kcal"] == target

    api.call("POST", f"/adjustments/{proposal['id']}/revert")
    assert day(api, 1)["target"]["kcal"] == target


def test_editing_a_finished_day_reopens_it(api: Api) -> None:
    target = api.profile()["target"]["kcal"]
    api.standard_plan()
    log = api.eat_kcal(target + 400)
    proposal = api.call("POST", f"/days/{api.today}/close")["proposal"]
    api.call("POST", f"/adjustments/{proposal['id']}/approve")

    api.call("DELETE", f"/logs/{log['id']}")

    assert day(api)["closure"] is None
    assert day(api, 1)["target"]["kcal"] == target


def test_later_surplus_replaces_the_schedule_without_stacking(api: Api) -> None:
    target = api.profile()["target"]["kcal"]
    api.standard_plan()
    yesterday = api.today - timedelta(days=1)
    api.log(
        custom_food={"name": "x", "kcal_per_100g": 500, "protein_g": 1, "carbs_g": 1, "fat_g": 1},
        weight_grams=(target + 400) / 5,
        log_date=yesterday.isoformat(),
    )
    first = api.call("POST", f"/days/{yesterday}/close")["proposal"]
    api.call("POST", f"/adjustments/{first['id']}/approve")
    today_target = day(api)["target"]["kcal"]
    api.eat_kcal(today_target + 400)
    second = api.call("POST", f"/days/{api.today}/close")["proposal"]
    api.call("POST", f"/adjustments/{second['id']}/approve")

    remaining = -sum(d["kcal_delta"] for d in first["days"][1:])
    total = -sum(d["kcal_delta"] for d in second["days"])
    assert abs(total - (remaining + 400)) <= 60
    assert day(api, 1)["target"]["kcal"] == target + second["days"][0]["kcal_delta"]


def test_very_low_intake_asks_for_confirmation(api: Api) -> None:
    api.profile()
    api.eat_kcal(300)
    path = f"/days/{api.today}/close"
    assert api.call("POST", path, 409)["code"] == "CONFIRM_LOW_INTAKE"
    result = api.call("POST", path, json={"confirm_low_intake": True})
    assert sum(d["kcal_delta"] for d in result["proposal"]["days"]) > 0


def test_preview_saves_nothing(api: Api) -> None:
    api.profile()
    api.standard_plan()
    preview = api.call("GET", "/adjustments/preview?delta=400")
    assert preview["id"] is None
    assert any(d["changes"] for d in preview["days"])
    assert api.call("GET", "/adjustments") == []


def test_water_quick_add_is_idempotent(api: Api) -> None:
    payload = {
        "volume_ml": 650,
        "container": "small_bottle",
        "logged_at": f"{api.today}T10:00:00Z",
        "log_date": str(api.today),
        "client_uuid": "b" * 32,
    }
    api.call("POST", "/water", 201, json=payload)
    api.call("POST", "/water", 200, json=payload)
    assert api.call("GET", f"/water?date={api.today}")["total_ml"] == 650


def test_weekly_report_matches_logs(api: Api) -> None:
    api.profile()
    api.eat_kcal(700)
    api.eat_kcal(300)
    report = api.call("GET", f"/logs/weekly?week={api.today}")
    assert report["totals"]["kcal"] == 1000
    assert report["average"]["kcal"] == 1000
    assert report["logged_days"] == 1
    assert len(report["days"]) == 7


def test_meal_swap_is_premium(api: Api, app: Flask) -> None:
    api.profile()
    meal = api.standard_plan()["meals"][1]
    path = f"/meals/{meal['id']}/alternatives"
    assert api.call("GET", path, 403)["code"] == "PREMIUM_REQUIRED"

    with app.app_context():
        entitlements.grant(api.tokens["user"]["id"], "meal_swap", "test")
        db.session.commit()
    alternatives = api.call("GET", path)
    assert alternatives
    for alternative in alternatives:
        assert abs(alternative["totals"]["kcal"] - meal["totals"]["kcal"]) <= (
            0.05 * meal["totals"]["kcal"]
        )
    chosen = alternatives[0]["template_id"]
    plan = api.call("POST", f"/meals/{meal['id']}/swap", json={"template_id": chosen})
    assert plan["meals"][1]["items"] != meal["items"]


def test_deleting_the_account_removes_everything(api: Api) -> None:
    api.profile()
    api.standard_plan()
    api.eat_kcal(500)
    api.call("DELETE", "/account")
    assert api.call("GET", "/account", 401)["code"] == "UNAUTHORIZED"
