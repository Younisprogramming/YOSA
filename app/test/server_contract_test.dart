/// Runs the app's repositories against a real server, so that JSON and models
/// cannot drift apart. Skipped unless a server is given:
///
///     flutter test --dart-define=YOSA_API_URL=http://127.0.0.1:5000
library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yosa/core/api/api_client.dart';
import 'package:yosa/core/api/api_exception.dart';
import 'package:yosa/core/providers.dart';
import 'package:yosa/core/storage/local_store.dart';
import 'package:yosa/core/storage/secure_store.dart';
import 'package:yosa/core/utils/format.dart';
import 'package:yosa/features/food_catalog/data/food_repository.dart';
import 'package:yosa/features/home/data/day_repository.dart';
import 'package:yosa/features/logging/data/log_repository.dart';
import 'package:yosa/features/meals/data/plan_repository.dart';
import 'package:yosa/features/progress/data/report_repository.dart';
import 'package:yosa/features/rebalancing/data/adjustment_repository.dart';
import 'package:yosa/features/session/data/session_controller.dart';
import 'package:yosa/features/session/domain/account.dart';

const url = String.fromEnvironment('YOSA_API_URL');

void main() {
  test('a full day through the real API', () async {
    final secure = MemorySecureStore();
    final container = ProviderContainer.test(
      retry: (_, _) => null,
      overrides: [
        secureStoreProvider.overrideWithValue(secure),
        localStoreProvider.overrideWithValue(MemoryLocalStore()),
        apiClientProvider.overrideWithValue(
          ApiClient(baseUrl: url, store: secure),
        ),
        timezoneProvider.overrideWithValue(() async => 'Africa/Cairo'),
      ],
    );
    final session = container.read(sessionProvider.notifier);
    expect(await container.read(sessionProvider.future), isNull);

    await session.createGuest('Contract test');
    await session.saveProfile(
      const Profile(
        gender: 'male',
        birthDate: '1996-01-15',
        weightKg: 80,
        heightCm: 178,
        activityLevel: 'moderate',
        goal: 'cut',
        mealsPerDay: 3,
      ),
    );
    expect((await session.fetchProfile()).mealsPerDay, 3);
    expect(container.read(sessionProvider).value!.hasProfile, isTrue);

    final catalog = await container.read(catalogProvider.future);
    int food(String base, [String state = 'na']) =>
        catalog.firstWhere((f) => f.baseFoodId == base && f.state == state).id;

    final plans = container.read(planRepositoryProvider);
    var plan = (await plans.load()).plan;
    plan = await plans.saveSlot(plan, 1, {
      food('oats'): 60,
      food('milk_low'): 250,
      food('banana'): 118,
      food('egg_boiled'): 100,
    });
    plan = await plans.saveSlot(plan, 2, {
      food('chicken_breast', 'cooked'): 180,
      food('rice_white', 'cooked'): 250,
      food('olive_oil'): 10,
    });
    plan = await plans.saveSlot(plan, 3, {
      food('tuna'): 120,
      food('bread_baladi'): 128,
      food('apple'): 180,
    });
    expect(plan.isComplete, isTrue);

    final logs = container.read(logRepositoryProvider);
    var day = await container.read(dashboardProvider.future);
    final meal = day.plan.meals.first;
    await logs.logFood(
      foodId: meal.items.first.food.id,
      grams: meal.items.first.weightGrams,
      mealType: meal.mealType,
      planMealId: meal.id,
    );
    await logs.logFood(
      customFood: {
        'name': 'Feast',
        'kcal_per_100g': 500,
        'protein_g': 20,
        'carbs_g': 50,
        'fat_g': 20,
      },
      grams: (day.target.kcal + 400) / 5,
      mealType: 'dinner',
    );
    await logs.addWater(1500, 'large_bottle');
    day = await container.read(dashboardProvider.future);
    expect(day.waterMl, 1500);
    expect(day.plan.meals.first.items.first.logged, isTrue);
    expect(day.logs, hasLength(2));
    await logs.updateWeight(day.logs.first, 30);

    final adjustments = container.read(adjustmentRepositoryProvider);
    expect((await adjustments.preview(400)).days, hasLength(4));
    final closed = await adjustments.closeDay(day.date);
    final proposal = closed.proposal!;
    await adjustments.approve(proposal.id!);
    expect((await adjustments.history()).single.status, 'approved');
    await adjustments.revert(proposal.id!);

    final report = await container.read(
      weeklyReportProvider(isoDate(DateTime.now())).future,
    );
    expect(report.loggedDays, 1);

    await expectLater(
      container
          .read(apiClientProvider)
          .get('/meals/${plan.meals.first.id}/alternatives'),
      throwsA(
        isA<ApiException>().having((e) => e.code, 'code', 'PREMIUM_REQUIRED'),
      ),
    );

    day = await container.read(dashboardProvider.future);
    await logs.delete(day.logs.first);
    await session.deleteAccount();
    expect(container.read(sessionProvider).value, isNull);
  }, skip: url.isEmpty ? 'Set YOSA_API_URL to run' : false);
}
