"""Every tunable nutrition constant. A nutritionist must sign these off before release."""

from dataclasses import dataclass, field, replace
from typing import Any


@dataclass(frozen=True)
class NutritionConfig:
    min_age: int = 13
    adult_age: int = 18

    activity_factors: dict[str, float] = field(
        default_factory=lambda: {
            "sedentary": 1.2,
            "light": 1.375,
            "moderate": 1.55,
            "very_active": 1.725,
        }
    )
    # IOM physical activity coefficients for ages 13-17: (male, female).
    teen_activity: dict[str, tuple[float, float]] = field(
        default_factory=lambda: {
            "sedentary": (1.00, 1.00),
            "light": (1.13, 1.16),
            "moderate": (1.26, 1.31),
            "very_active": (1.42, 1.56),
        }
    )

    floor_kcal_female: int = 1200
    floor_kcal_male: int = 1500
    floor_kcal_teen: int = 1600

    cut_deficit_fraction: float = 0.20
    max_weekly_loss_fraction: float = 0.0075
    kcal_per_kg_fat: int = 7700
    bulk_surplus_fraction: float = 0.10
    no_deficit_below_bmi: float = 18.5

    protein_per_kg_cut: float = 2.0
    protein_per_kg_bulk: float = 1.8
    protein_per_kg_teen: float = 1.5
    protein_reference_bmi: float = 25.0
    protein_adjust_above_bmi: float = 30.0
    protein_max_fraction: float = 0.35
    fat_fraction: float = 0.25
    fat_min_per_kg: float = 0.6
    fat_max_fraction: float = 0.35

    water_ml_per_kg: int = 35
    water_min_ml: int = 1500
    water_max_ml: int = 4000

    @classmethod
    def with_overrides(cls, overrides: dict[str, Any]) -> "NutritionConfig":
        return replace(cls(), **overrides)
