import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/ui.dart';
import '../../../core/widgets/progress.dart';
import '../../../core/widgets/slide_deck.dart';
import '../../session/data/session_controller.dart';
import '../../settings/domain/app_settings.dart';
import '../../water/presentation/water_page.dart';
import '../domain/day.dart';

/// Calories and macros; swipe for water.
class TrackerCard extends StatefulWidget {
  const TrackerCard({super.key, required this.day});

  final DayDashboard day;

  @override
  State<TrackerCard> createState() => _TrackerCardState();
}

class _TrackerCardState extends State<TrackerCard> {
  int _page = 0;

  @override
  Widget build(BuildContext context) {
    // Grows with the user's text size so nothing is clipped.
    final scale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.6);
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          children: [
            SizedBox(
              height: 350 * scale,
              child: PageView(
                key: const Key('tracker_pages'),
                onPageChanged: (page) => setState(() => _page = page),
                children: [
                  _page1(_CaloriePage(day: widget.day)),
                  _page1(
                    WaterPage(
                      totalMl: widget.day.waterMl,
                      targetMl: widget.day.target.waterMl,
                    ),
                  ),
                ],
              ),
            ),
            PageDots(count: 2, current: _page),
          ],
        ),
      ),
    );
  }

  Widget _page1(Widget child) => SingleChildScrollView(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: child,
  );
}

class _CaloriePage extends ConsumerWidget {
  const _CaloriePage({required this.day});

  final DayDashboard day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final target = day.target;
    final eaten = day.consumed;
    final goal = ref.watch(profileProvider).value?.goal;
    final caption = switch (goal) {
      // Under-18s are kept at maintenance even when they pick a goal.
      _ when (target.baseKcal - target.tdee).abs() < 25 =>
        l10n.calorieMaintenance,
      'cut' => l10n.calorieDeficit,
      'lean_bulk' => l10n.calorieSurplus,
      _ => l10n.calorieMaintenance,
    };

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                caption,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall,
              ),
            ),
            const SizedBox(width: 12),
            ProgressRing(
              progress: target.kcal == 0 ? 0 : eaten.kcal / target.kcal,
              color: eaten.kcal > target.kcal
                  ? theme.colorScheme.error
                  : AppColors.calories,
              child: Column(
                children: [
                  Text(
                    format(target.kcal),
                    key: const Key('target_kcal'),
                    style: theme.textTheme.displaySmall,
                  ),
                  Text(l10n.targetKcal),
                  Text(
                    l10n.eatenValue(format(eaten.kcal)),
                    key: const Key('eaten_kcal'),
                    style: theme.textTheme.titleSmall,
                  ),
                ],
              ),
            ),
          ],
        ),
        if (target.kcalAdjustment != 0)
          Text(
            l10n.adjustedToday(format.signed(target.kcalAdjustment)),
            style: theme.textTheme.bodySmall,
          ),
        const SizedBox(height: 16),
        for (final (label, value, goalValue, color) in [
          (l10n.protein, eaten.proteinG, target.proteinG, AppColors.protein),
          (l10n.carbs, eaten.carbsG, target.carbsG, AppColors.carbs),
          (l10n.fat, eaten.fatG, target.fatG, AppColors.fat),
        ])
          MacroBar(
            label: label,
            value: value,
            target: goalValue.toDouble(),
            trailing: '${format(value)} / ${format(goalValue)}',
            color: color,
          ),
      ],
    );
  }
}
