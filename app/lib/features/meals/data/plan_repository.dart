import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../home/data/day_repository.dart';
import '../../home/domain/day.dart';
import '../domain/plan.dart';

class PlanRepository {
  PlanRepository(this.ref);

  final Ref ref;

  /// The plan and today's targets, which form the budget. The builder works on
  /// `baseWeightGrams` and `baseKcal`, so approved day adjustments do not leak in.
  Future<({MealPlanView plan, Target budget})> load() async {
    final sync = ref.read(syncServiceProvider);
    final plan = await sync.cachedGet('plan', '/plans/current');
    final budget = await sync.cachedGet('budget', '/targets/current');
    return (
      plan: MealPlanView.fromJson(plan.data as Map<String, dynamic>),
      budget: Target.fromJson(budget.data as Map<String, dynamic>),
    );
  }

  /// Replaces one slot, keeps the others, and returns the saved plan.
  Future<MealPlanView> saveSlot(
    MealPlanView plan,
    int slot,
    Map<int, double> items,
  ) async {
    final data = await ref.read(apiClientProvider).put('/plans/current', {
      'meals': [
        for (final meal in plan.meals)
          {
            'slot_index': meal.slotIndex,
            'items': [
              if (meal.slotIndex == slot)
                for (final entry in items.entries)
                  {'food_item_id': entry.key, 'weight_grams': entry.value}
              else
                for (final item in meal.items)
                  {
                    'food_item_id': item.food.id,
                    'weight_grams': item.baseWeightGrams,
                  },
            ],
          },
      ],
    });
    invalidate();
    return MealPlanView.fromJson(data as Map<String, dynamic>);
  }

  void invalidate() {
    ref.invalidate(planProvider);
    ref.invalidate(dashboardProvider);
  }
}

final planRepositoryProvider = Provider(PlanRepository.new);

final planProvider = FutureProvider(
  (ref) => ref.watch(planRepositoryProvider).load(),
);
