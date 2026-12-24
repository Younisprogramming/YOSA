"""Energy, macro and water targets with safety rules."""

from dataclasses import dataclass
from datetime import date

from app.services.nutrition_config import NutritionConfig

FORMULA_VERSION = "v1"


class AgeNotAllowedError(ValueError):
    pass


@dataclass(frozen=True)
class Body:
    gender: str
    birth_date: date
    weight_kg: float
    height_cm: float
    activity_level: str
    goal: str


@dataclass(frozen=True)
class Targets:
    bmr: int
    tdee: int
    kcal: int
    protein_g: int
    carbs_g: int
    fat_g: int
    water_ml: int


def age_on(birth_date: date, today: date) -> int:
    had_birthday = (today.month, today.day) >= (birth_date.month, birth_date.day)
    return today.year - birth_date.year - (0 if had_birthday else 1)


def bmi(weight_kg: float, height_cm: float) -> float:
    return weight_kg / (height_cm / 100) ** 2


def is_teen(birth_date: date, today: date, config: NutritionConfig) -> bool:
    return age_on(birth_date, today) < config.adult_age


def floor_kcal(body: Body, today: date, config: NutritionConfig) -> int:
    if is_teen(body.birth_date, today, config):
        return config.floor_kcal_teen
    return config.floor_kcal_male if body.gender == "male" else config.floor_kcal_female


def reductions_allowed(body: Body, today: date, config: NutritionConfig) -> bool:
    """Teenagers and underweight users are never put in a deficit."""
    if is_teen(body.birth_date, today, config):
        return False
    return bmi(body.weight_kg, body.height_cm) >= config.no_deficit_below_bmi


def _mifflin(body: Body, age: int) -> float:
    base = 10 * body.weight_kg + 6.25 * body.height_cm - 5 * age
    return base + (5 if body.gender == "male" else -161)


def _teen_energy(body: Body, age: int, config: NutritionConfig) -> float:
    male_pa, female_pa = config.teen_activity[body.activity_level]
    height_m = body.height_cm / 100
    if body.gender == "male":
        return 88.5 - 61.9 * age + male_pa * (26.7 * body.weight_kg + 903 * height_m) + 25
    return 135.3 - 30.8 * age + female_pa * (10.0 * body.weight_kg + 934 * height_m) + 25


def calculate_targets(body: Body, today: date, config: NutritionConfig) -> Targets:
    age = age_on(body.birth_date, today)
    if age < config.min_age:
        raise AgeNotAllowedError(f"Minimum age is {config.min_age}")
    teen = age < config.adult_age

    bmr = _mifflin(body, age)
    tdee = (
        _teen_energy(body, age, config)
        if teen
        else bmr * config.activity_factors[body.activity_level]
    )

    kcal = tdee
    if not teen and body.goal == "cut" and reductions_allowed(body, today, config):
        weekly_cap = (
            config.max_weekly_loss_fraction * body.weight_kg * config.kcal_per_kg_fat / 7
        )
        kcal = tdee - min(config.cut_deficit_fraction * tdee, weekly_cap)
    elif not teen and body.goal == "lean_bulk":
        kcal = tdee * (1 + config.bulk_surplus_fraction)
    kcal = max(round(kcal), floor_kcal(body, today, config))

    reference_weight = body.weight_kg
    if bmi(body.weight_kg, body.height_cm) >= config.protein_adjust_above_bmi:
        reference_weight = config.protein_reference_bmi * (body.height_cm / 100) ** 2
    if teen:
        per_kg = config.protein_per_kg_teen
    elif body.goal == "cut":
        per_kg = config.protein_per_kg_cut
    else:
        per_kg = config.protein_per_kg_bulk

    protein = min(per_kg * reference_weight, config.protein_max_fraction * kcal / 4)
    fat = max(config.fat_fraction * kcal / 9, config.fat_min_per_kg * reference_weight)
    fat = min(fat, config.fat_max_fraction * kcal / 9)
    carbs = (kcal - 4 * round(protein) - 9 * round(fat)) / 4

    water = config.water_ml_per_kg * body.weight_kg
    water = min(max(water, config.water_min_ml), config.water_max_ml)

    return Targets(
        bmr=round(bmr),
        tdee=round(tdee),
        kcal=kcal,
        protein_g=round(protein),
        carbs_g=max(round(carbs), 0),
        fat_g=round(fat),
        water_ml=int(round(water / 50) * 50),
    )
