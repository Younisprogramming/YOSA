import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/sync_service.dart';
import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../logging/data/log_repository.dart';
import '../../meals/domain/meal_type.dart';
import '../../meals/domain/plan.dart';
import '../../session/data/session_controller.dart';
import '../../settings/domain/app_settings.dart';

/// A planned meal: tick what was eaten, or look for alternatives.
class MealCard extends ConsumerWidget {
  const MealCard({super.key, required this.meal});

  final PlanMeal meal;

  Future<void> _ate(
    BuildContext context,
    WidgetRef ref,
    List<PlanItem> items,
  ) => guard(context, () async {
    var queued = false;
    final repository = ref.read(logRepositoryProvider);
    for (final item in items) {
      final result = await repository.logFood(
        foodId: item.food.id,
        grams: item.weightGrams,
        mealType: meal.mealType,
        planMealId: meal.id,
      );
      queued |= result == WriteResult.queued;
    }
    if (queued && context.mounted) {
      showMessage(context, context.l10n.offlineSaved);
    }
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final canSwap =
        ref.watch(sessionProvider).value?.entitlements.contains('meal_swap') ??
        false;
    final remaining = [
      for (final item in meal.items)
        if (!item.logged) item,
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${mealTypeName(l10n, meal.mealType)} · '
                    '${l10n.kcalValue(format(meal.totals.kcal))}',
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (!canSwap) const PremiumBadge(),
                TextButton(
                  key: Key('options_${meal.slotIndex}'),
                  onPressed: () => context.push(
                    canSwap ? '/alternatives/${meal.id}' : '/premium/swap',
                  ),
                  child: Text(l10n.options),
                ),
              ],
            ),
            for (final item in meal.items)
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '${item.food.name(context.languageCode)} · '
                      '${l10n.gramsValue(format(item.weightGrams, decimals: 1))}',
                    ),
                  ),
                  IconButton(
                    tooltip: item.logged ? l10n.eaten : l10n.ateIt,
                    icon: Icon(
                      item.logged
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: item.logged ? theme.colorScheme.primary : null,
                    ),
                    onPressed: item.logged
                        ? null
                        : () => _ate(context, ref, [item]),
                  ),
                ],
              ),
            if (remaining.isNotEmpty)
              OutlinedButton(
                key: Key('ate_${meal.slotIndex}'),
                onPressed: () => _ate(context, ref, remaining),
                child: Text(l10n.ateIt),
              ),
          ],
        ),
      ),
    );
  }
}
