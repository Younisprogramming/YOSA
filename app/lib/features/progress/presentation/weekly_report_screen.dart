import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/ui.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/common.dart';
import '../../settings/domain/app_settings.dart';
import '../data/report_repository.dart';
import '../domain/report.dart';

class WeeklyReportScreen extends ConsumerStatefulWidget {
  const WeeklyReportScreen({super.key});

  @override
  ConsumerState<WeeklyReportScreen> createState() => _WeeklyReportState();
}

class _WeeklyReportState extends ConsumerState<WeeklyReportScreen> {
  int _weeksBack = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final now = ref.watch(clockProvider)();
    final date = isoDate(
      DateTime(now.year, now.month, now.day - 7 * _weeksBack),
    );
    final provider = weeklyReportProvider(date);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.weeklyReport)),
      body: AsyncView(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        builder: _content,
      ),
    );
  }

  Widget _content(WeeklyReport report) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final weekday = DateFormat.E(context.languageCode);
    final average = report.average;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Row(
          children: [
            TextButton(
              onPressed: () => setState(() => _weeksBack++),
              child: Text(l10n.previousWeek),
            ),
            const Spacer(),
            TextButton(
              onPressed: _weeksBack == 0
                  ? null
                  : () => setState(() => _weeksBack--),
              child: Text(l10n.nextWeek),
            ),
          ],
        ),
        Text(
          '${report.weekStart} – ${report.weekEnd}',
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
        ),
        const SizedBox(height: 12),
        for (final day in report.days)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                SizedBox(
                  width: 64,
                  child: Text(weekday.format(DateTime.parse(day.date))),
                ),
                Expanded(
                  child: LinearProgressIndicator(
                    value: day.targetKcal == 0
                        ? 0
                        : (day.kcal / day.targetKcal).clamp(0, 1).toDouble(),
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(6),
                    color: day.kcal > day.targetKcal
                        ? theme.colorScheme.error
                        : null,
                  ),
                ),
                SizedBox(
                  width: 64,
                  child: Text(
                    day.logged ? format(day.kcal) : '—',
                    textAlign: TextAlign.end,
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              ListTile(
                title: Text(l10n.weekAverage),
                subtitle: Text(
                  '${l10n.kcalValue(format(average.kcal))}\n'
                  '${l10n.macrosLine(format(average.proteinG), format(average.carbsG), format(average.fatG))}',
                ),
              ),
              ListTile(
                title: Text(l10n.weekTotal),
                subtitle: Text(
                  l10n.versusTarget(
                    format(report.totals.kcal),
                    format(report.loggedTargetKcal),
                  ),
                ),
              ),
              ListTile(title: Text(l10n.daysLogged(format(report.loggedDays)))),
            ],
          ),
        ),
      ],
    );
  }
}
