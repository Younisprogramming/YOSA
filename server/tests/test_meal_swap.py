from dataclasses import dataclass

from app.services.meal_budget import Macros, check_budget, macros_for, total
from app.services.meal_swap import Portion, find_alternatives, scale_portions


@dataclass(frozen=True)
class Food:
    id: int
    kcal_per_100g: float
    protein_g: float
    carbs_g: float
    fat_g: float
    adjust_type: str = "scalable"
    unit_grams: float | None = None
    step_grams: float | None = 10


CHICKEN = Food(1, 165, 31, 0, 3.6)
TURKEY = Food(2, 160, 30, 0, 4)
RICE = Food(3, 130, 2.7, 28, 0.3)
OIL = Food(4, 884, 0, 0, 100, step_grams=5)
EGG = Food(5, 155, 12.6, 1.1, 10.6, "unit", 50, None)


def meal(*portions: Portion) -> Macros:
    return total([macros_for(p.food, p.grams) for p in portions])


def test_budget_blocks_and_warns() -> None:
    budget = Macros(2000, 150, 200, 60)
    check = check_budget(Macros(2030, 155, 221, 50), budget)
    assert check.exceeded == ["carbs_g"]
    assert check.warnings == ["protein_g"]
    assert check_budget(Macros(2041, 0, 0, 0), budget).exceeded == ["kcal"]


def test_scaling_keeps_whole_units() -> None:
    scaled = scale_portions([Portion(EGG, 100), Portion(RICE, 100)], 600)
    grams = {p.food.id: p.grams for p in scaled}
    assert grams[EGG.id] % 50 == 0
    assert abs(meal(*scaled).kcal - 600) <= 10


def test_only_close_alternatives_are_returned() -> None:
    current = [Portion(CHICKEN, 150), Portion(RICE, 200)]
    templates = [
        (1, current),
        (2, [Portion(TURKEY, 100), Portion(RICE, 130)]),
        (3, [Portion(OIL, 50)]),
    ]
    found = find_alternatives(meal(*current), {CHICKEN.id, RICE.id}, templates)
    assert [a.template_id for a in found] == [2]
    assert abs(found[0].macros.kcal - meal(*current).kcal) <= 0.05 * meal(*current).kcal
