import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../home/data/day_repository.dart';
import '../domain/adjustment.dart';

class AdjustmentRepository {
  AdjustmentRepository(this.ref);

  final Ref ref;

  Future<CloseResult> closeDay(String date, {bool confirmLow = false}) async {
    await ref.read(syncServiceProvider).flush();
    final data = await ref.read(apiClientProvider).post('/days/$date/close', {
      'confirm_low_intake': confirmLow,
    });
    _changed();
    return CloseResult.fromJson(data as Map<String, dynamic>);
  }

  Future<Adjustment> preview(int delta) async {
    final data = await ref
        .read(apiClientProvider)
        .get('/adjustments/preview', query: {'delta': delta});
    return Adjustment.fromJson(data as Map<String, dynamic>);
  }

  Future<List<Adjustment>> history() async {
    final data = await ref.read(apiClientProvider).get('/adjustments');
    return [
      for (final row in data as List<dynamic>)
        Adjustment.fromJson(row as Map<String, dynamic>),
    ];
  }

  Future<void> approve(int id) => _decide(id, 'approve');
  Future<void> reject(int id) => _decide(id, 'reject');
  Future<void> revert(int id) => _decide(id, 'revert');

  Future<void> _decide(int id, String action) async {
    await ref.read(apiClientProvider).post('/adjustments/$id/$action');
    _changed();
  }

  void _changed() {
    ref.invalidate(dashboardProvider);
    ref.invalidate(adjustmentHistoryProvider);
  }
}

final adjustmentRepositoryProvider = Provider(AdjustmentRepository.new);

final adjustmentHistoryProvider = FutureProvider.autoDispose<List<Adjustment>>(
  (ref) => ref.watch(adjustmentRepositoryProvider).history(),
);
