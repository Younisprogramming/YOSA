import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/api_exception.dart';
import '../../../core/api/sync_service.dart';
import '../../../core/providers.dart';
import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../food_catalog/presentation/food_catalog_screen.dart';
import '../../food_catalog/presentation/weight_sheet.dart';
import '../../food_catalog/data/food_repository.dart';
import '../../logging/data/log_repository.dart';
import '../../meals/domain/meal_type.dart';
import '../../rebalancing/data/adjustment_repository.dart';
import '../../rebalancing/domain/adjustment.dart';
import '../../settings/domain/app_settings.dart';
import '../data/day_repository.dart';
import '../domain/day.dart';
import 'meal_card.dart';
import 'tracker_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final dashboard = ref.watch(dashboardProvider);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: l10n.back,
          icon: const BackButtonIcon(),
          onPressed: () => context.go('/hub'),
        ),
        title: Text(l10n.today),
      ),
      body: AsyncView(
        value: dashboard,
        onRetry: () => ref.invalidate(dashboardProvider),
        builder: (day) => RefreshIndicator(
          onRefresh: () => ref.refresh(dashboardProvider.future),
          child: _Dashboard(day: day),
        ),
      ),
    );
  }
}

class _Dashboard extends ConsumerWidget {
  const _Dashboard({required this.day});

  final DayDashboard day;

  Future<void> _addFood(BuildContext context, WidgetRef ref) async {
    final amount = await FoodCatalogScreen.pick(context);
    if (amount == null || !context.mounted) return;
    await guard(context, () async {
      final result = await ref
          .read(logRepositoryProvider)
          .logFood(
            foodId: amount.food.id,
            grams: amount.grams,
            mealType: mealTypeAt(ref.read(clockProvider)()),
          );
      if (result == WriteResult.queued && context.mounted) {
        showMessage(context, context.l10n.offlineSaved);
      }
    });
  }

  Future<void> _editLog(
    BuildContext context,
    WidgetRef ref,
    LogEntry log,
  ) async {
    await guard(context, () async {
      final foods = await ref.read(catalogProvider.future);
      final food = foods.where((f) => f.id == log.foodItemId).firstOrNull;
      if (food == null || !context.mounted) return;
      // Only the weight can change; the stored snapshot is scaled.
      final amount = await showWeightSheet(
        context,
        [food],
        initial: (food: food, grams: log.weightGrams),
      );
      if (amount == null) return;
      await ref.read(logRepositoryProvider).updateWeight(log, amount.grams);
    });
  }

  Future<void> _finishDay(BuildContext context, WidgetRef ref) async {
    final repository = ref.read(adjustmentRepositoryProvider);
    final l10n = context.l10n;
    CloseResult? result;
    try {
      try {
        result = await repository.closeDay(day.date);
      } on ApiException catch (error) {
        if (error.code != 'CONFIRM_LOW_INTAKE' || !context.mounted) rethrow;
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(l10n.confirmLowTitle),
            content: Text(l10n.confirmLowBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n.yesFinish),
              ),
            ],
          ),
        );
        if (confirmed != true) return;
        result = await repository.closeDay(day.date, confirmLow: true);
      }
    } on ApiException catch (error) {
      if (context.mounted) showMessage(context, errorMessage(l10n, error));
      return;
    }
    if (!context.mounted) return;
    final proposal = result.proposal;
    if (proposal != null) {
      await context.push('/adjustment', extra: proposal);
    } else {
      showMessage(
        context,
        result.forgivenKcal == 0
            ? l10n.dayFinishedOnTarget
            : l10n.dayFinishedForgiven,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final pending = day.pendingAdjustment;
    final meals = [
      for (final meal in day.plan.meals)
        if (meal.items.isNotEmpty) meal,
    ];
    Widget section(String title) => Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 8),
      child: Text(title, style: theme.textTheme.titleLarge),
    );

    return ListView(
      key: const Key('home_list'),
      padding: const EdgeInsets.all(16),
      children: [
        if (day.stale)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(l10n.offlineData, textAlign: TextAlign.center),
          ),
        if (pending != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Card(
              color: theme.colorScheme.secondaryContainer,
              child: ListTile(
                leading: const Icon(Icons.balance),
                title: Text(l10n.suggestionWaiting),
                trailing: TextButton(
                  onPressed: () => context.push('/adjustment', extra: pending),
                  child: Text(l10n.review),
                ),
              ),
            ),
          ),
        TrackerCard(day: day),
        section(l10n.todaysMeals),
        for (final meal in meals)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: MealCard(meal: meal),
          ),
        if (meals.isEmpty)
          FilledButton.tonal(
            onPressed: () => context.go('/meals'),
            child: Text(l10n.setUpMeals),
          ),
        section(l10n.loggedFood),
        if (day.logs.isEmpty) Text(l10n.nothingLogged),
        for (final log in day.logs)
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              (context.languageCode == 'ar' ? log.nameAr : log.nameEn) ?? '',
            ),
            subtitle: Text(
              '${l10n.gramsValue(format(log.weightGrams, decimals: 1))} · '
              '${l10n.kcalValue(format(log.kcal))}'
              '${log.pending ? ' · ${l10n.pendingSync}' : ''}',
            ),
            onTap: log.pending || log.foodItemId == null
                ? null
                : () => _editLog(context, ref, log),
            trailing: IconButton(
              tooltip: l10n.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () => guard(
                context,
                () => ref.read(logRepositoryProvider).delete(log),
              ),
            ),
          ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          key: const Key('log_food'),
          onPressed: () => _addFood(context, ref),
          icon: const Icon(Icons.add),
          label: Text(l10n.addFood),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          key: const Key('finish_day'),
          onPressed: day.closure == null
              ? () => _finishDay(context, ref)
              : null,
          icon: const Icon(Icons.flag_outlined),
          label: Text(day.closure == null ? l10n.finishDay : l10n.dayFinished),
        ),
      ],
    );
  }
}
