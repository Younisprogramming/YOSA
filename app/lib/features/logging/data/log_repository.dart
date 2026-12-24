import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/sync_service.dart';
import '../../../core/providers.dart';
import '../../../core/storage/local_store.dart';
import '../../../core/utils/format.dart';
import '../../home/data/day_repository.dart';
import '../../home/domain/day.dart';

/// Food and water writes. Both work offline through the outbox.
class LogRepository {
  LogRepository(this.ref);

  final Ref ref;

  Map<String, dynamic> _stamp(String id) {
    final now = ref.read(clockProvider)();
    return {
      'client_uuid': id,
      'logged_at': now.toUtc().toIso8601String(),
      'log_date': isoDate(now),
    };
  }

  Future<WriteResult> _send(String path, Map<String, dynamic> body) async {
    final id = newClientUuid();
    final result = await ref
        .read(syncServiceProvider)
        .send(OutboxEntry(id: id, path: path, body: {...body, ..._stamp(id)}));
    ref.invalidate(dashboardProvider);
    return result;
  }

  /// Send either [foodId] or [customFood]; macros are never sent for [foodId].
  Future<WriteResult> logFood({
    int? foodId,
    Map<String, dynamic>? customFood,
    required double grams,
    required String mealType,
    int? planMealId,
  }) => _send('/logs', {
    'food_item_id': ?foodId,
    'custom_food': ?customFood,
    'weight_grams': grams,
    'meal_type': mealType,
    'source': planMealId == null ? 'manual' : 'from_plan',
    'plan_meal_id': ?planMealId,
  });

  Future<WriteResult> addWater(int volumeMl, String container) =>
      _send('/water', {'volume_ml': volumeMl, 'container': container});

  Future<void> updateWeight(LogEntry log, double grams) async {
    await ref.read(apiClientProvider).patch('/logs/${log.id}', {
      'weight_grams': grams,
    });
    ref.invalidate(dashboardProvider);
  }

  Future<void> delete(LogEntry log) async {
    if (log.pending) {
      await ref.read(localStoreProvider).removeFromOutbox(log.clientUuid);
    } else {
      await ref.read(apiClientProvider).delete('/logs/${log.id}');
    }
    ref.invalidate(dashboardProvider);
  }
}

final logRepositoryProvider = Provider(LogRepository.new);
