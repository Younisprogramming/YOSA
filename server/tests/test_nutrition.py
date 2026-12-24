from datetime import date

import pytest

from app.services.nutrition import (
    AgeNotAllowedError,
    Body,
    age_on,
    calculate_targets,
    reductions_allowed,
)
from app.services.nutrition_config import NutritionConfig

TODAY = date(2026, 6, 1)
CONFIG = NutritionConfig()


def body(**changes: object) -> Body:
    data: dict[str, object] = {
        "gender": "male",
        "birth_date": date(1996, 1, 1),
        "weight_kg": 80.0,
        "height_cm": 178.0,
        "activity_level": "moderate",
        "goal": "cut",
    }
    data.update(changes)
    return Body(**data)  # type: ignore[arg-type]


def test_age_counts_birthday_only_once_reached() -> None:
    assert age_on(date(2000, 6, 2), TODAY) == 25
    assert age_on(date(2000, 6, 1), TODAY) == 26


def test_adult_cut_respects_weekly_loss_cap() -> None:
    targets = calculate_targets(body(), TODAY, CONFIG)
    assert targets.bmr == 1768
    assert targets.tdee == 2740
    # 20 % would be 548 kcal; the cap for 80 kg is 660, so 20 % applies.
    assert targets.kcal == 2192
    assert targets.protein_g == 160
    assert abs(4 * targets.protein_g + 4 * targets.carbs_g + 9 * targets.fat_g - targets.kcal) < 8


def test_weekly_cap_is_configurable() -> None:
    strict = NutritionConfig.with_overrides({"max_weekly_loss_fraction": 0.0025})
    targets = calculate_targets(body(), TODAY, strict)
    assert targets.tdee - targets.kcal == 220


def test_small_woman_never_goes_below_floor() -> None:
    targets = calculate_targets(
        body(gender="female", weight_kg=48, height_cm=152, activity_level="sedentary",
             birth_date=date(1966, 1, 1)),
        TODAY,
        CONFIG,
    )  # fmt: skip
    assert targets.kcal == CONFIG.floor_kcal_female


def test_teen_gets_maintenance_and_no_reductions() -> None:
    teen = body(birth_date=date(2011, 1, 1), weight_kg=60, height_cm=170)
    cut = calculate_targets(teen, TODAY, CONFIG)
    assert cut.kcal == cut.tdee
    assert not reductions_allowed(teen, TODAY, CONFIG)


def test_under_13_is_rejected() -> None:
    with pytest.raises(AgeNotAllowedError):
        calculate_targets(body(birth_date=date(2015, 1, 1)), TODAY, CONFIG)


def test_underweight_adult_gets_no_deficit() -> None:
    thin = body(weight_kg=55, height_cm=180)
    targets = calculate_targets(thin, TODAY, CONFIG)
    assert targets.kcal == targets.tdee
    assert not reductions_allowed(thin, TODAY, CONFIG)


def test_protein_uses_reference_weight_for_high_bmi() -> None:
    targets = calculate_targets(body(weight_kg=130), TODAY, CONFIG)
    assert targets.protein_g == round(2.0 * 25 * 1.78**2)


def test_lean_bulk_adds_surplus_and_water_is_clamped() -> None:
    targets = calculate_targets(body(goal="lean_bulk", weight_kg=140), TODAY, CONFIG)
    assert targets.kcal == pytest.approx(targets.tdee * 1.1, abs=2)
    assert targets.water_ml == CONFIG.water_max_ml
