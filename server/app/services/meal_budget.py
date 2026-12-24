"""Macro arithmetic and meal-plan budget validation."""

from dataclasses import dataclass
from typing import Protocol

# Calories may exceed the target by 2 %; macros by 10 %, because real foods never fit exactly.
KCAL_BLOCK_RATIO = 1.02
MACRO_BLOCK_RATIO = 1.10
MACRO_WARN_RATIO = 1.0


class Per100g(Protocol):
    kcal_per_100g: float
    protein_g: float
    carbs_g: float
    fat_g: float


@dataclass(frozen=True)
class Macros:
    kcal: float = 0
    protein_g: float = 0
    carbs_g: float = 0
    fat_g: float = 0

    def __add__(self, other: "Macros") -> "Macros":
        return Macros(
            self.kcal + other.kcal,
            self.protein_g + other.protein_g,
            self.carbs_g + other.carbs_g,
            self.fat_g + other.fat_g,
        )

    def rounded(self) -> dict[str, float]:
        return {
            "kcal": round(self.kcal, 1),
            "protein_g": round(self.protein_g, 1),
            "carbs_g": round(self.carbs_g, 1),
            "fat_g": round(self.fat_g, 1),
        }


def macros_for(food: Per100g, grams: float) -> Macros:
    ratio = grams / 100
    return Macros(
        food.kcal_per_100g * ratio,
        food.protein_g * ratio,
        food.carbs_g * ratio,
        food.fat_g * ratio,
    )


def total(parts: list[Macros]) -> Macros:
    result = Macros()
    for part in parts:
        result += part
    return result


@dataclass(frozen=True)
class BudgetCheck:
    exceeded: list[str]
    warnings: list[str]


def check_budget(planned: Macros, budget: Macros) -> BudgetCheck:
    exceeded: list[str] = []
    warnings: list[str] = []
    if planned.kcal > budget.kcal * KCAL_BLOCK_RATIO:
        exceeded.append("kcal")
    for name in ("protein_g", "carbs_g", "fat_g"):
        value, limit = getattr(planned, name), getattr(budget, name)
        if value > limit * MACRO_BLOCK_RATIO:
            exceeded.append(name)
        elif value > limit * MACRO_WARN_RATIO:
            warnings.append(name)
    return BudgetCheck(exceeded, warnings)
