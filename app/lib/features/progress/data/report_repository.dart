import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../domain/report.dart';

/// The report for the week containing the given `yyyy-MM-dd` date.
final weeklyReportProvider = FutureProvider.autoDispose
    .family<WeeklyReport, String>((ref, date) async {
      final sync = ref.watch(syncServiceProvider);
      await sync.flush();
      final result = await sync.cachedGet(
        'week:$date',
        '/logs/weekly',
        query: {'week': date},
      );
      return WeeklyReport.fromJson(result.data as Map<String, dynamic>);
    });
