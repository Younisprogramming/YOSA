"""Equivalent meal alternatives (Premium). Pure functions."""

from collections.abc import Sequence
from dataclasses import dataclass
from typing import Protocol

from app.services.meal_budget import Macros, Per100g, macros_for, total

KCAL_TOLERANCE = 0.05
PROTEIN_TOLERANCE_G = 5.0
CARBS_TOLERANCE_G = 10.0
FAT_TOLERANCE_G = 5.0
MAX_RESULTS = 5


class SwapFood(Per100g, Protocol):
    id: int
    adjust_type: str
    unit_grams: float | None
    step_grams: float | None


@dataclass(frozen=True)
class Portion:
    food: SwapFood
    grams: float


@dataclass(frozen=True)
class Alternative:
    template_id: int
    portions: list[Portion]
    macros: Macros
    distance: float


def _meal_macros(portions: Sequence[Portion]) -> Macros:
    return total([macros_for(portion.food, portion.grams) for portion in portions])


def _round_to(value: float, step: float) -> float:
    return max(step, round(value / step) * step)


def scale_portions(portions: Sequence[Portion], target_kcal: float) -> list[Portion]:
    """Resize a template to the target calories using realistic units and steps."""
    fixed = [p for p in portions if p.food.adjust_type == "fixed"]
    adjustable = [p for p in portions if p.food.adjust_type != "fixed"]
    adjustable_kcal = _meal_macros(adjustable).kcal
    if adjustable_kcal <= 0:
        return list(portions)
    factor = max(target_kcal - _meal_macros(fixed).kcal, 0) / adjustable_kcal

    units = [
        Portion(p.food, _round_to(p.grams * factor, p.food.unit_grams))
        for p in adjustable
        if p.food.adjust_type == "unit" and p.food.unit_grams
    ]
    scalable = [
        p for p in adjustable if not (p.food.adjust_type == "unit" and p.food.unit_grams)
    ]
    # Grams-based foods absorb the rounding error left by whole units.
    scalable_kcal = _meal_macros(scalable).kcal
    if scalable_kcal > 0:
        factor = max(target_kcal - _meal_macros(fixed + units).kcal, 0) / scalable_kcal
    scaled = [
        Portion(p.food, _round_to(p.grams * factor, p.food.step_grams or 10)) for p in scalable
    ]
    return units + scaled + fixed


def find_alternatives(
    current: Macros,
    current_food_ids: set[int],
    templates: Sequence[tuple[int, Sequence[Portion]]],
) -> list[Alternative]:
    results: list[Alternative] = []
    for template_id, portions in templates:
        if {p.food.id for p in portions} == current_food_ids:
            continue
        scaled = scale_portions(portions, current.kcal)
        macros = _meal_macros(scaled)
        d_kcal = abs(macros.kcal - current.kcal)
        d_protein = abs(macros.protein_g - current.protein_g)
        d_carbs = abs(macros.carbs_g - current.carbs_g)
        d_fat = abs(macros.fat_g - current.fat_g)
        if (
            d_kcal > KCAL_TOLERANCE * current.kcal
            or d_protein > PROTEIN_TOLERANCE_G
            or d_carbs > CARBS_TOLERANCE_G
            or d_fat > FAT_TOLERANCE_G
        ):
            continue
        distance = d_kcal / max(current.kcal, 1) + d_protein / 30 + d_carbs / 60 + d_fat / 20
        results.append(Alternative(template_id, scaled, macros, distance))
    results.sort(key=lambda a: (a.distance, a.template_id))
    return results[:MAX_RESULTS]
