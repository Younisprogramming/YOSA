import 'package:flutter_test/flutter_test.dart';
import 'package:yosa/core/api/api_exception.dart';
import 'package:yosa/core/api/sync_service.dart';
import 'package:yosa/core/providers.dart';
import 'package:yosa/core/storage/secure_store.dart';
import 'package:yosa/features/home/data/day_repository.dart';
import 'package:yosa/features/logging/data/log_repository.dart';

import 'fakes.dart';

Map<String, dynamic> day(String date, {int water = 0}) => {
  'date': date,
  'target': {
    'kcal': 2000,
    'base_kcal': 2000,
    'kcal_adjustment': 0,
    'protein_g': 150,
    'carbs_g': 200,
    'fat_g': 60,
    'water_ml': 2800,
    'tdee': 2500,
  },
  'consumed': {'kcal': 0, 'protein_g': 0, 'carbs_g': 0, 'fat_g': 0},
  'logs': <Object>[],
  'water_ml': water,
  'plan': {
    'meals': <Object>[],
    'totals': {'kcal': 0, 'protein_g': 0, 'carbs_g': 0, 'fat_g': 0},
    'is_complete': false,
  },
  'closure': null,
  'pending_adjustment': null,
};

void main() {
  final now = DateTime(2026, 3, 10, 13);

  test('offline writes are queued, shown, and sent exactly once', () async {
    final server = FakeServer()
      ..routes['GET /days/2026-03-10'] = ((_) => (200, day('2026-03-10')))
      ..routes['POST /water'] = ((_) => (201, <String, dynamic>{}))
      ..routes['POST /logs'] = ((_) => (201, <String, dynamic>{}));
    final container = fakeContainer(server, now: now);
    final logs = container.read(logRepositoryProvider);
    await container.read(dashboardProvider.future);

    server.offline = true;
    expect(await logs.addWater(650, 'small_bottle'), WriteResult.queued);
    await logs.logFood(
      customFood: {
        'name': 'Soup',
        'kcal_per_100g': 50,
        'protein_g': 3,
        'carbs_g': 6,
        'fat_g': 1,
      },
      grams: 200,
      mealType: 'lunch',
    );
    final offline = await container.read(dashboardProvider.future);
    expect(offline.stale, isTrue);
    expect(offline.waterMl, 650);
    expect(offline.consumed.kcal, 100);
    expect(offline.logs.single.pending, isTrue);

    server.offline = false;
    final sync = container.read(syncServiceProvider);
    await Future.wait([sync.flush(), sync.flush()]);
    await sync.flush();

    expect(server.sent('POST', '/water'), hasLength(1));
    final sentLog = server.sent('POST', '/logs').single.data as Map;
    expect(sentLog['client_uuid'], offline.logs.single.clientUuid);
    expect(sentLog['log_date'], '2026-03-10');
    expect(await container.read(localStoreProvider).outbox(), isEmpty);
  });

  test('a rejected queued write is dropped, not retried forever', () async {
    final server = FakeServer()
      ..routes['POST /water'] = ((_) => (422, 'INVALID_LOG_DATE'));
    final container = fakeContainer(server, now: now);

    server.offline = true;
    await container.read(logRepositoryProvider).addWater(300, 'small_cup');
    server.offline = false;
    await container.read(syncServiceProvider).flush();

    expect(await container.read(localStoreProvider).outbox(), isEmpty);
  });

  test('an expired access token is refreshed once', () async {
    final secure = MemorySecureStore()
      ..values.addAll({'access_token': 'old', 'refresh_token': 'refresh'});
    final server = FakeServer()
      ..routes['GET /account'] = ((request) =>
          request.headers['Authorization'] == 'Bearer new'
          ? (200, {'ok': true})
          : (401, 'TOKEN_EXPIRED'))
      ..routes['POST /auth/refresh'] = ((_) =>
          (200, {'access_token': 'new', 'refresh_token': 'next'}));
    final api = fakeContainer(server, secure: secure).read(apiClientProvider);

    await Future.wait([api.get('/account'), api.get('/account')]);

    expect(server.sent('POST', '/auth/refresh'), hasLength(1));
    expect(secure.values['refresh_token'], 'next');
  });

  test('server errors keep their code', () async {
    final api = fakeContainer(FakeServer()).read(apiClientProvider);
    await expectLater(
      api.get('/nothing'),
      throwsA(isA<ApiException>().having((e) => e.code, 'code', 'NOT_FOUND')),
    );
  });
}
