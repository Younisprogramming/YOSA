import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/providers.dart';
import '../../../core/storage/local_store.dart';
import '../../../core/utils/format.dart';
import '../../food_catalog/domain/food.dart';
import '../../meals/domain/plan.dart';
import '../domain/day.dart';

/// Builds the Home dashboard: server data plus writes still waiting to sync.
class DayRepository {
  DayRepository(this.ref);

  static const _lastKey = 'day:last';

  final Ref ref;

  Future<DayDashboard> load(String date) async {
    final sync = ref.read(syncServiceProvider);
    final store = ref.read(localStoreProvider);
    await sync.flush();

    DayDashboard day;
    try {
      final result = await sync.cachedGet('day:$date', '/days/$date');
      day = DayDashboard.fromJson(result.data as Map<String, dynamic>)
          .copyWith(stale: result.stale);
      if (!result.stale) {
        await store.writeCache(_lastKey, jsonEncode(result.data));
      }
    } on ApiException catch (error) {
      final last = await store.readCache(_lastKey);
      if (!error.isOffline || last == null) rethrow;
      day = _blank(
        DayDashboard.fromJson(jsonDecode(last) as Map<String, dynamic>),
        date,
      );
    }
    return _withPending(day, await store.outbox());
  }

  /// A new day started offline: keep targets and plan, drop yesterday's intake.
  DayDashboard _blank(DayDashboard last, String date) => last.copyWith(
    date: date,
    consumed: const Macros(),
    logs: [],
    waterMl: 0,
    closure: null,
    pendingAdjustment: null,
    stale: true,
    plan: last.plan.copyWith(
      meals: [
        for (final meal in last.plan.meals)
          meal.copyWith(
            items: [
              for (final item in meal.items) item.copyWith(logged: false),
            ],
          ),
      ],
    ),
  );

  Future<DayDashboard> _withPending(
    DayDashboard day,
    List<OutboxEntry> entries,
  ) async {
    final today = [
      for (final entry in entries)
        if (entry.body['log_date'] == day.date) entry,
    ];
    if (today.isEmpty) return day;

    final cached = await ref.read(localStoreProvider).readCache('foods');
    final foods = {
      if (cached != null)
        for (final row in jsonDecode(cached) as List<dynamic>)
          (row as Map<String, dynamic>)['id'] as int: Food.fromJson(row),
    };

    var result = day;
    for (final entry in today) {
      final body = entry.body;
      if (entry.path == '/water') {
        result = result.copyWith(
          waterMl: result.waterMl + (body['volume_ml'] as int),
        );
        continue;
      }
      final grams = (body['weight_grams'] as num).toDouble();
      final custom = body['custom_food'] as Map<String, dynamic>?;
      final food = custom == null
          ? foods[body['food_item_id']]
          : Food.fromJson({
              ...custom,
              'id': 0,
              'base_food_id': 'custom',
              'name_en': custom['name'],
              'name_ar': custom['name'],
              'category': 'dishes',
              'state': 'na',
            });
      // Provisional until the server computes the stored snapshot.
      final macros = food?.macrosFor(grams) ?? const Macros();
      final planMealId = body['plan_meal_id'] as int?;
      result = result.copyWith(
        consumed: result.consumed + macros,
        logs: [
          ...result.logs,
          LogEntry(
            foodItemId: body['food_item_id'] as int?,
            nameEn: food?.nameEn,
            nameAr: food?.nameAr,
            weightGrams: grams,
            mealType: body['meal_type'] as String,
            kcal: macros.kcal,
            proteinG: macros.proteinG,
            carbsG: macros.carbsG,
            fatG: macros.fatG,
            clientUuid: entry.id,
            planMealId: planMealId,
            pending: true,
          ),
        ],
        plan: _markLogged(result.plan, planMealId, food?.id),
      );
    }
    return result;
  }

  MealPlanView _markLogged(MealPlanView plan, int? mealId, int? foodId) =>
      mealId == null
      ? plan
      : plan.copyWith(
          meals: [
            for (final meal in plan.meals)
              meal.id != mealId
                  ? meal
                  : meal.copyWith(
                      items: [
                        for (final item in meal.items)
                          item.food.id == foodId
                              ? item.copyWith(logged: true)
                              : item,
                      ],
                    ),
          ],
        );
}

final dayRepositoryProvider = Provider(DayRepository.new);

final dashboardProvider = FutureProvider<DayDashboard>((ref) {
  final today = isoDate(ref.watch(clockProvider)());
  return ref.watch(dayRepositoryProvider).load(today);
});
