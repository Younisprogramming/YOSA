import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../../core/widgets/progress.dart';
import '../../food_catalog/data/food_repository.dart';
import '../../food_catalog/domain/food.dart';
import '../../food_catalog/presentation/food_catalog_screen.dart';
import '../../food_catalog/presentation/weight_sheet.dart';
import '../../home/domain/day.dart';
import '../../settings/domain/app_settings.dart';
import '../data/plan_repository.dart';
import '../domain/budget.dart';
import '../domain/meal_type.dart';
import '../domain/plan.dart';

class MealEditorScreen extends ConsumerWidget {
  const MealEditorScreen({super.key, required this.slot});

  final int slot;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(planProvider);
    final value = data.value;
    if (value != null) {
      return _Editor(plan: value.plan, budget: value.budget, slot: slot);
    }
    return Scaffold(
      appBar: AppBar(),
      body: AsyncView(
        value: data,
        onRetry: () => ref.invalidate(planProvider),
        builder: (_) => const SizedBox.shrink(),
      ),
    );
  }
}

class _Editor extends ConsumerStatefulWidget {
  const _Editor({required this.plan, required this.budget, required this.slot});

  final MealPlanView plan;
  final Target budget;
  final int slot;

  @override
  ConsumerState<_Editor> createState() => _EditorState();
}

class _EditorState extends ConsumerState<_Editor> {
  late final Map<int, FoodAmount> _items = {
    for (final item in _meal.items)
      item.food.id: (food: item.food, grams: item.baseWeightGrams),
  };
  bool _busy = false;

  PlanMeal get _meal =>
      widget.plan.meals.firstWhere((m) => m.slotIndex == widget.slot);

  Macros get _others => [
    for (final meal in widget.plan.meals)
      if (meal.slotIndex != widget.slot)
        for (final item in meal.items)
          item.food.macrosFor(item.baseWeightGrams),
  ].fold(const Macros(), (a, b) => a + b);

  Macros get _mine =>
      [for (final item in _items.values) item.food.macrosFor(item.grams)]
          .fold(const Macros(), (a, b) => a + b);

  Macros get _saved => [
    for (final item in _meal.items) item.food.macrosFor(item.baseWeightGrams),
  ].fold(const Macros(), (a, b) => a + b);

  Future<void> _add() async {
    final amount = await FoodCatalogScreen.pick(context);
    if (amount == null) return;
    setState(() {
      final existing = _items[amount.food.id]?.grams ?? 0;
      _items[amount.food.id] = (
        food: amount.food,
        grams: existing + amount.grams,
      );
    });
  }

  Future<void> _edit(FoodAmount item) async {
    final catalog = await ref.read(catalogProvider.future);
    if (!mounted) return;
    final variants = [
      for (final food in catalog)
        if (food.baseFoodId == item.food.baseFoodId) food,
    ];
    final updated = await showWeightSheet(
      context,
      variants.isEmpty ? [item.food] : variants,
      initial: item,
    );
    if (updated == null) return;
    setState(() {
      _items.remove(item.food.id);
      _items[updated.food.id] = updated;
    });
  }

  Future<void> _save() async {
    setState(() => _busy = true);
    MealPlanView? saved;
    await guard(context, () async {
      saved = await ref.read(planRepositoryProvider).saveSlot(
        widget.plan,
        widget.slot,
        {for (final item in _items.values) item.food.id: item.grams},
      );
    });
    if (!mounted) return;
    setState(() => _busy = false);
    if (saved == null) return;
    final firstCompletion =
        saved!.isComplete && !ref.read(settingsProvider).seenTutorial;
    if (firstCompletion) {
      final router = GoRouter.of(context);
      router.go('/home');
      await router.push('/tutorial');
    } else {
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final format = ref.watch(numberStyleProvider);
    final budget = widget.budget;
    final planned = _others + _mine;

    final rows = [
      (
        l10n.calories,
        planned.kcal,
        budget.baseKcal,
        Budget.kcalBlockRatio,
        AppColors.calories,
      ),
      (
        l10n.protein,
        planned.proteinG,
        budget.proteinG,
        Budget.macroBlockRatio,
        AppColors.protein,
      ),
      (
        l10n.carbs,
        planned.carbsG,
        budget.carbsG,
        Budget.macroBlockRatio,
        AppColors.carbs,
      ),
      (
        l10n.fat,
        planned.fatG,
        budget.fatG,
        Budget.macroBlockRatio,
        AppColors.fat,
      ),
    ];
    final over = [
      for (final (name, value, target, ratio, _) in rows)
        if (value > target * ratio) name,
    ];
    final slightly = [
      for (final (name, value, target, ratio, _) in rows)
        if (value > target && value <= target * ratio) name,
    ];
    final separator = context.languageCode == 'ar' ? '، ' : ', ';

    // An already-over plan (targets changed) may still be reduced.
    final mine = _mine;
    final saved = _saved;
    final increased = [
      mine.kcal > saved.kcal + 0.5,
      mine.proteinG > saved.proteinG + 0.5,
      mine.carbsG > saved.carbsG + 0.5,
      mine.fatG > saved.fatG + 0.5,
    ];
    var blocked = false;
    for (var i = 0; i < rows.length; i++) {
      final (_, value, target, ratio, _) = rows[i];
      if (value > target * ratio && increased[i]) blocked = true;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          '${l10n.mealNumber(format(widget.slot))} · '
          '${mealTypeName(l10n, _meal.mealType)}',
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.remainingBudget,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  for (final (name, value, target, ratio, color) in rows)
                    MacroBar(
                      label: name,
                      value: value,
                      target: target.toDouble(),
                      trailing: format(target - value),
                      color: value > target * ratio
                          ? Theme.of(context).colorScheme.error
                          : color,
                    ),
                  if (over.isNotEmpty)
                    Text(
                      l10n.overOn(over.join(separator)),
                      key: const Key('over_budget'),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    )
                  else if (slightly.isNotEmpty)
                    Text(l10n.slightlyOver(slightly.join(separator))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (_items.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(l10n.emptyMeal, textAlign: TextAlign.center),
            ),
          for (final item in _items.values)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(item.food.name(context.languageCode)),
              subtitle: Text(
                '${l10n.gramsValue(format(item.grams, decimals: 1))} · '
                '${l10n.kcalValue(format(item.food.macrosFor(item.grams).kcal))}',
              ),
              onTap: () => _edit(item),
              trailing: IconButton(
                tooltip: l10n.delete,
                icon: const Icon(Icons.delete_outline),
                onPressed: () => setState(() => _items.remove(item.food.id)),
              ),
            ),
          OutlinedButton.icon(
            key: const Key('add_food'),
            onPressed: _add,
            icon: const Icon(Icons.add),
            label: Text(l10n.addFood),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            key: const Key('save_meal'),
            onPressed: !blocked && !_busy ? _save : null,
            child: Text(l10n.saveMeal),
          ),
        ),
      ),
    );
  }
}
