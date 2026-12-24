"""Item-level adaptive calorie rebalancing.

Pure functions: no database, deterministic output. A positive balance means calories have to
be removed from the coming days; a negative balance means calories can be added back.
"""

from bisect import bisect_left
from collections.abc import Iterator
from dataclasses import dataclass, field
from datetime import date
from itertools import combinations
from math import ceil, floor

from app.services.meal_budget import Macros, total

ALGORITHM_VERSION = "v1"
HORIZON_DAYS = 4

MIN_TRIGGER_KCAL = 50
TRIGGER_FRACTION = 0.03
MAX_DAILY_FRACTION = 0.15
MAX_DAILY_KCAL = 250
MIN_USEFUL_KCAL = 25
OVERSHOOT_KCAL = 50
MAX_ITEM_FRACTION = 0.5
MAX_CHANGES_PER_DAY = 2
PROTEIN_KEEP_FRACTION = 0.9
INCIDENTAL_PROTEIN_LOSS_G = 5.0
DEFAULT_STEP_GRAMS = 10

RANK_PENALTY = 12
CHANGE_PENALTY = 10
REPEAT_PENALTY = 15
PROTEIN_LOSS_PENALTY = 3

# Lower rank is adjusted first.
REDUCE_RANK = {
    "fats": 0, "sweets": 0, "snacks": 0, "drinks": 0,
    "grains": 1, "bread": 1, "dishes": 1,
    "fruit": 2, "legumes": 2,
    "dairy": 3, "protein": 3,
    "vegetables": 4,
}  # fmt: skip
INCREASE_RANK_PROTEIN_SHORT = {
    "protein": 0, "dairy": 0,
    "legumes": 1, "grains": 1, "bread": 1, "fruit": 1,
    "dishes": 2,
    "fats": 3, "snacks": 3,
    "sweets": 4, "drinks": 4, "vegetables": 4,
}  # fmt: skip
INCREASE_RANK = {
    "grains": 0, "bread": 0, "fruit": 0,
    "protein": 1, "dairy": 1, "legumes": 1, "dishes": 1,
    "fats": 2, "snacks": 2,
    "sweets": 3, "drinks": 3, "vegetables": 4,
}  # fmt: skip


@dataclass(frozen=True)
class PlanItem:
    plan_meal_item_id: int
    food_item_id: int
    food_key: str
    category: str
    adjust_type: str
    grams: float
    unit_grams: float | None
    step_grams: float | None
    kcal_per_100g: float
    protein_g: float
    carbs_g: float
    fat_g: float

    def macros(self, grams: float) -> Macros:
        ratio = grams / 100
        return Macros(
            self.kcal_per_100g * ratio,
            self.protein_g * ratio,
            self.carbs_g * ratio,
            self.fat_g * ratio,
        )


@dataclass(frozen=True)
class DayInput:
    date: date
    target_kcal: int
    floor_kcal: int
    target_protein_g: int
    items: list[PlanItem] = field(default_factory=list)


@dataclass(frozen=True)
class ItemChange:
    plan_meal_item_id: int
    food_item_id: int
    old_grams: float
    new_grams: float
    delta: Macros


@dataclass(frozen=True)
class DayResult:
    date: date
    kcal_delta: int
    changes: list[ItemChange]


@dataclass(frozen=True)
class Proposal:
    balance_kcal: int
    forgiven_kcal: int
    days: list[DayResult]


@dataclass(frozen=True)
class _Option:
    item: PlanItem
    new_grams: float
    delta: Macros

    @property
    def amount(self) -> float:
        return abs(self.delta.kcal)


def is_significant(delta_kcal: float, target_kcal: int) -> bool:
    return abs(delta_kcal) >= max(MIN_TRIGGER_KCAL, TRIGGER_FRACTION * target_kcal)


def daily_cap(target_kcal: int) -> float:
    return min(MAX_DAILY_FRACTION * target_kcal, MAX_DAILY_KCAL)


def _options(item: PlanItem, reduce: bool) -> list[_Option]:
    if item.adjust_type == "fixed":
        return []
    if item.adjust_type == "unit" and item.unit_grams:
        step = item.unit_grams
        units = item.grams / step
        if reduce:
            # A single unit may be removed entirely; otherwise at most half.
            count = 0 if units < 1 else max(1, floor(units * MAX_ITEM_FRACTION))
        else:
            count = max(1, ceil(units * MAX_ITEM_FRACTION))
    else:
        step = item.step_grams or DEFAULT_STEP_GRAMS
        count = floor(item.grams * MAX_ITEM_FRACTION / step)

    sign = -1 if reduce else 1
    current = item.macros(item.grams)
    options = []
    for k in range(1, count + 1):
        grams = round(item.grams + sign * k * step, 1)
        after = item.macros(grams)
        delta = Macros(
            after.kcal - current.kcal,
            after.protein_g - current.protein_g,
            after.carbs_g - current.carbs_g,
            after.fat_g - current.fat_g,
        )
        options.append(_Option(item, grams, delta))
    return options


def _candidate_combos(groups: list[list[_Option]], goal: float) -> Iterator[tuple[_Option, ...]]:
    for group in groups:
        for option in group:
            yield (option,)
    for first, second in combinations(groups, MAX_CHANGES_PER_DAY):
        amounts = [option.amount for option in second]
        for option in first:
            # Only the partners closest to the remaining amount can win.
            index = bisect_left(amounts, goal - option.amount)
            for partner in second[max(index - 1, 0) : index + 1]:
                yield (option, partner)


def best_item_changes(day: DayInput, want: float, previous_keys: set[str]) -> list[ItemChange]:
    """Pick at most two item changes whose calories are closest to `want`."""
    reduce = want > 0
    goal = abs(want)
    planned = total([item.macros(item.grams) for item in day.items])
    limit = goal + OVERSHOOT_KCAL
    protein_budget = float("inf")
    if reduce:
        headroom = max(0.0, planned.kcal - day.floor_kcal)
        goal = min(goal, headroom)
        limit = min(limit, headroom)
        protein_budget = max(
            planned.protein_g - PROTEIN_KEEP_FRACTION * day.target_protein_g,
            INCIDENTAL_PROTEIN_LOSS_G,
        )
        ranks = REDUCE_RANK
    elif planned.protein_g < day.target_protein_g:
        ranks = INCREASE_RANK_PROTEIN_SHORT
    else:
        ranks = INCREASE_RANK
    if goal < MIN_USEFUL_KCAL:
        return []

    groups = [options for item in day.items if (options := _options(item, reduce))]
    best: tuple[_Option, ...] = ()
    best_score = goal
    for combo in _candidate_combos(groups, goal):
        achieved = sum(option.amount for option in combo)
        protein_lost = -sum(option.delta.protein_g for option in combo)
        if achieved > limit or protein_lost > protein_budget:
            continue
        score = abs(achieved - goal) + CHANGE_PENALTY * len(combo)
        for option in combo:
            score += RANK_PENALTY * ranks.get(option.item.category, 2)
            if option.item.food_key in previous_keys:
                score += REPEAT_PENALTY
        if reduce:
            score += PROTEIN_LOSS_PENALTY * protein_lost
        if score < best_score:
            best, best_score = combo, score

    return [
        ItemChange(
            option.item.plan_meal_item_id,
            option.item.food_item_id,
            option.item.grams,
            option.new_grams,
            option.delta,
        )
        for option in best
    ]


def rebalance(
    balance: float, days: list[DayInput], reductions_allowed: bool, *, use_room_first: bool = True
) -> Proposal:
    """Spread `balance` over the coming days within safety caps; the rest is forgiven.

    A surplus first lowers a day's target into the room the meal plan leaves unused; food is
    only trimmed once the new target would fall below the plan. `use_room_first=False` trims
    food first, to illustrate the feature with the user's own meals.
    """
    requested = balance
    if balance > 0 and not reductions_allowed:
        balance = 0
    capacity = sum(daily_cap(day.target_kcal) for day in days)
    remaining = max(-capacity, min(balance, capacity))
    clamped_away = requested - remaining

    results: list[DayResult] = []
    previous_keys: set[str] = set()
    for index, day in enumerate(days):
        cap = daily_cap(day.target_kcal)
        want = max(-cap, min(remaining / (len(days) - index), cap))
        if want > 0:
            want = min(want, max(0, day.target_kcal - day.floor_kcal))
        changes: list[ItemChange] = []
        if not day.items:
            achieved = want
        elif abs(want) < MIN_USEFUL_KCAL:
            achieved = 0
        elif want < 0:
            changes = best_item_changes(day, want, previous_keys)
            achieved = -sum(change.delta.kcal for change in changes)
        else:
            planned = total([item.macros(item.grams) for item in day.items]).kcal
            room = max(0, day.target_kcal - planned)
            trim = want - min(want, room) if use_room_first else want
            if trim >= MIN_USEFUL_KCAL:
                changes = best_item_changes(day, trim, previous_keys)
            trimmed = -sum(change.delta.kcal for change in changes)
            # Whatever food does not cover comes out of the unused room.
            achieved = trimmed + min(max(0, want - trimmed), room)
        if achieved > 0:
            # Whole items can overshoot; the target itself must never pass the floor.
            achieved = min(achieved, max(0, day.target_kcal - day.floor_kcal))
        remaining -= achieved
        keys = {item.plan_meal_item_id: item.food_key for item in day.items}
        previous_keys = {keys[change.plan_meal_item_id] for change in changes}
        results.append(DayResult(day.date, round(-achieved), changes))

    # Small rounding leftovers are not worth reporting.
    leftover = remaining if abs(remaining) >= MIN_TRIGGER_KCAL else 0
    return Proposal(round(requested), round(clamped_away + leftover), results)
