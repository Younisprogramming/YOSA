import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/adjustment.dart';

/// Day-by-day changes, shared by the review screen and the tutorial.
class AdjustmentDays extends ConsumerWidget {
  const AdjustmentDays({super.key, required this.days});

  final List<AdjustmentDay> days;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);

    String describe(AdjustmentChange change) {
      final name = context.languageCode == 'ar' ? change.nameAr : change.nameEn;
      final unit = change.unitGrams;
      return unit != null && unit > 0
          ? l10n.changePieces(
              name,
              format(change.oldGrams / unit, decimals: 1),
              format(change.newGrams / unit, decimals: 1),
            )
          : l10n.changeGrams(
              name,
              format(change.oldGrams, decimals: 1),
              format(change.newGrams, decimals: 1),
            );
    }

    return Column(
      children: [
        for (final (index, day) in days.indexed)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              child: ListTile(
                title: Text(
                  '${l10n.dayOffset(format(index + 1))} · ${day.date}',
                  style: theme.textTheme.titleSmall,
                ),
                subtitle: Text(
                  day.changes.isNotEmpty
                      ? day.changes.map(describe).join('\n')
                      : day.kcalDelta == 0
                      ? l10n.noChangeThisDay
                      : l10n.caloriesOnly(format.signed(day.kcalDelta)),
                ),
                trailing: Text(l10n.kcalValue(format.signed(day.kcalDelta))),
              ),
            ),
          ),
      ],
    );
  }
}
