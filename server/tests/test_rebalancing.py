from datetime import date, timedelta

from app.services.rebalancing import DayInput, PlanItem, daily_cap, is_significant, rebalance


def item(
    item_id: int,
    category: str,
    grams: float,
    per_100g: tuple[float, float, float, float],
    unit: float | None = None,
    adjust: str | None = None,
) -> PlanItem:
    kcal, protein, carbs, fat = per_100g
    return PlanItem(
        plan_meal_item_id=item_id,
        food_item_id=item_id,
        food_key=f"food{item_id}",
        category=category,
        adjust_type=adjust or ("unit" if unit else "scalable"),
        grams=grams,
        unit_grams=unit,
        step_grams=None if unit else 10,
        kcal_per_100g=kcal,
        protein_g=protein,
        carbs_g=carbs,
        fat_g=fat,
    )


BANANA = item(1, "fruit", 236, (89, 1.1, 22.8, 0.3), unit=118)
EGGS = item(2, "protein", 150, (155, 12.6, 1.1, 10.6), unit=50)
RICE = item(3, "grains", 300, (130, 2.7, 28, 0.3))
CHICKEN = item(4, "protein", 250, (165, 31, 0, 3.6))
OIL = item(5, "fats", 20, (884, 0, 0, 100))
BREAD = item(6, "bread", 180, (266, 9, 55, 2.6), unit=60)
CUCUMBER = item(7, "vegetables", 200, (15, 0.7, 3.6, 0.1), adjust="fixed")
PLAN = [BANANA, EGGS, RICE, CHICKEN, OIL, BREAD, CUCUMBER]


def days(items: list[PlanItem], target: int = 1900, floor: int = 1500,
         protein: int = 120) -> list[DayInput]:  # fmt: skip
    start = date(2026, 6, 2)
    return [DayInput(start + timedelta(days=i), target, floor, protein, items) for i in range(4)]


def test_small_differences_are_ignored() -> None:
    assert not is_significant(56, 2000)
    assert is_significant(60, 2000)
    assert is_significant(-60, 2000)


def test_surplus_is_spread_over_four_days() -> None:
    proposal = rebalance(400, days(PLAN), reductions_allowed=True)
    deltas = [day.kcal_delta for day in proposal.days]
    assert len(deltas) == 4
    assert all(-140 <= d <= -60 for d in deltas), deltas
    assert -430 <= sum(deltas) <= -370
    assert proposal.forgiven_kcal == 0
    for day in proposal.days:
        assert 1 <= len(day.changes) <= 2
        for change in day.changes:
            assert change.new_grams < change.old_grams
            assert change.new_grams >= change.old_grams * 0.5
            assert change.food_item_id != CUCUMBER.food_item_id


def test_same_input_gives_same_suggestion() -> None:
    assert rebalance(400, days(PLAN), True) == rebalance(400, days(PLAN), True)


def test_oil_and_starch_go_before_protein() -> None:
    proposal = rebalance(400, days(PLAN), True)
    changed = {c.food_item_id for day in proposal.days for c in day.changes}
    assert not changed & {EGGS.food_item_id, CHICKEN.food_item_id}


def test_unit_foods_change_in_whole_units() -> None:
    proposal = rebalance(1000, days([BANANA, BREAD], target=690, floor=0), True)
    changes = [c for day in proposal.days for c in day.changes]
    assert changes
    for change in changes:
        unit = 118 if change.food_item_id == BANANA.food_item_id else 60
        assert round((change.old_grams - change.new_grams) % unit, 6) == 0


def test_huge_surplus_is_capped_and_the_rest_forgiven() -> None:
    proposal = rebalance(3000, days(PLAN, target=2400), True)
    cap = daily_cap(2400)
    assert all(-day.kcal_delta <= cap + 50 for day in proposal.days)
    assert proposal.forgiven_kcal >= 3000 - 4 * cap - 50


def test_floor_is_never_crossed() -> None:
    proposal = rebalance(800, days(PLAN, target=1550, floor=1500), True)
    assert all(-day.kcal_delta <= 50 for day in proposal.days)
    assert proposal.forgiven_kcal >= 600


def test_protein_stays_near_target() -> None:
    plan = [EGGS, CHICKEN]
    proposal = rebalance(800, days(plan, protein=130), True)
    planned = sum(i.macros(i.grams).protein_g for i in plan)
    for day in proposal.days:
        lost = -sum(c.delta.protein_g for c in day.changes)
        assert lost <= max(planned - 0.9 * 130, 5) + 1e-6


def test_no_reductions_when_not_allowed() -> None:
    proposal = rebalance(400, days(PLAN), reductions_allowed=False)
    assert all(day.kcal_delta == 0 and not day.changes for day in proposal.days)
    assert proposal.forgiven_kcal == 400


def test_deficit_adds_protein_first_when_short() -> None:
    proposal = rebalance(-400, days(PLAN, protein=200), True)
    assert sum(day.kcal_delta for day in proposal.days) >= 300
    changes = [c for day in proposal.days for c in day.changes]
    assert changes and all(c.new_grams > c.old_grams for c in changes)
    assert {c.food_item_id for c in proposal.days[0].changes} & {2, 4}


def test_unused_room_in_the_plan_absorbs_a_surplus_without_cutting_food() -> None:
    # The plan is about 1480 kcal, under both the target and the floor-based trim limit.
    plan = [item(1, "grains", 400, (130, 2.7, 28, 0.3)), item(2, "protein", 580, (165, 31, 0, 4))]
    proposal = rebalance(400, days(plan, target=1972), True)
    assert [day.kcal_delta for day in proposal.days] == [-100, -100, -100, -100]
    assert all(not day.changes for day in proposal.days)
    assert proposal.forgiven_kcal == 0


def test_food_is_trimmed_only_past_the_unused_room() -> None:
    plan = [RICE, CHICKEN, BREAD, OIL, BANANA]
    planned = sum(i.macros(i.grams).kcal for i in plan)
    proposal = rebalance(400, days(plan, target=round(planned) + 40, floor=0), True)
    first = proposal.days[0]
    removed = -sum(c.delta.kcal for c in first.changes)
    # 40 kcal come from the unused room, the rest from food.
    assert first.kcal_delta == -100
    assert 40 <= removed <= 100


def test_without_a_plan_only_calories_change() -> None:
    proposal = rebalance(400, days([]), True)
    assert [day.kcal_delta for day in proposal.days] == [-100, -100, -100, -100]
    assert all(not day.changes for day in proposal.days)
