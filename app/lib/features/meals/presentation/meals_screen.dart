import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../home/domain/day.dart';
import '../../settings/domain/app_settings.dart';
import '../data/plan_repository.dart';
import '../domain/meal_type.dart';
import '../domain/plan.dart';

/// Numbered two-column grid of meal slots.
class MealsScreen extends ConsumerStatefulWidget {
  const MealsScreen({super.key});

  @override
  ConsumerState<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends ConsumerState<MealsScreen> {
  bool _editing = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final data = ref.watch(planProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.yourMeals),
        actions: [
          TextButton(
            onPressed: () => setState(() => _editing = !_editing),
            child: Text(_editing ? l10n.close : l10n.edit),
          ),
        ],
      ),
      body: AsyncView(
        value: data,
        onRetry: () => ref.invalidate(planProvider),
        builder: (value) => _content(value.plan, value.budget),
      ),
    );
  }

  Widget _content(MealPlanView plan, Target budget) {
    final l10n = context.l10n;
    final format = ref.watch(numberStyleProvider);
    var kcal = 0.0;
    for (final meal in plan.meals) {
      for (final item in meal.items) {
        kcal += item.food.macrosFor(item.baseWeightGrams).kcal;
      }
    }
    return RefreshIndicator(
      onRefresh: () => ref.refresh(planProvider.future),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${l10n.remainingBudget}: '
            '${l10n.kcalValue(format(budget.baseKcal - kcal))}',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.72,
            children: [for (final meal in plan.meals) _slot(plan, meal)],
          ),
          const SizedBox(height: 24),
          Card(
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              title: Text(l10n.customPlanTitle),
              subtitle: Text(l10n.customPlanBody),
              trailing: const PremiumBadge(),
              onTap: () => context.push('/premium/plan'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _slot(MealPlanView plan, PlanMeal meal) {
    final l10n = context.l10n;
    final format = ref.watch(numberStyleProvider);
    final theme = Theme.of(context);
    final kcal = meal.items.fold<double>(
      0,
      (sum, item) => sum + item.food.macrosFor(item.baseWeightGrams).kcal,
    );
    return Column(
      children: [
        Text(format(meal.slotIndex), style: theme.textTheme.titleMedium),
        Expanded(
          child: SizedBox(
            width: double.infinity,
            child: Card(
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                key: Key('slot_${meal.slotIndex}'),
                onTap: () => context.push('/meals/${meal.slotIndex}'),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: meal.items.isEmpty
                      ? Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.add, size: 32),
                            Text(mealTypeName(l10n, meal.mealType)),
                            const SizedBox(height: 4),
                            Text(l10n.tapToSetUp, textAlign: TextAlign.center),
                          ],
                        )
                      : Column(
                          children: [
                            Text(
                              mealTypeName(l10n, meal.mealType),
                              style: theme.textTheme.titleSmall,
                            ),
                            const SizedBox(height: 6),
                            Expanded(
                              child: Text(
                                meal.items
                                    .map(
                                      (i) => i.food.name(context.languageCode),
                                    )
                                    .join('\n'),
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.fade,
                              ),
                            ),
                            Text(
                              l10n.kcalValue(format(kcal)),
                              style: theme.textTheme.labelLarge,
                            ),
                            if (_editing)
                              IconButton(
                                tooltip: l10n.delete,
                                icon: const Icon(Icons.delete_outline),
                                onPressed: () => guard(
                                  context,
                                  () => ref
                                      .read(planRepositoryProvider)
                                      .saveSlot(plan, meal.slotIndex, {}),
                                ),
                              ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
