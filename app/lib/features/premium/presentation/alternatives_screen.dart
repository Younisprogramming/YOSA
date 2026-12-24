import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../food_catalog/domain/food.dart';
import '../../meals/data/plan_repository.dart';
import '../../settings/domain/app_settings.dart';

/// Equivalent meals for entitled users. The server enforces the entitlement.
final _alternativesProvider = FutureProvider.autoDispose
    .family<List<dynamic>, int>(
      (ref, mealId) async =>
          await ref.watch(apiClientProvider).get('/meals/$mealId/alternatives')
              as List<dynamic>,
    );

class AlternativesScreen extends ConsumerWidget {
  const AlternativesScreen({super.key, required this.mealId});

  final int mealId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final format = ref.watch(numberStyleProvider);
    final provider = _alternativesProvider(mealId);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.alternativesTitle)),
      body: AsyncView(
        value: ref.watch(provider),
        onRetry: () => ref.invalidate(provider),
        builder: (rows) {
          if (rows.isEmpty) return Center(child: Text(l10n.noAlternatives));
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final row in rows.cast<Map<String, dynamic>>())
                _card(context, ref, row, () {
                  final totals = Macros.fromJson(
                    row['totals'] as Map<String, dynamic>,
                  );
                  return '${l10n.kcalValue(format(totals.kcal))} · '
                      '${l10n.macrosLine(format(totals.proteinG), format(totals.carbsG), format(totals.fatG))}';
                }()),
            ],
          );
        },
      ),
    );
  }

  Widget _card(
    BuildContext context,
    WidgetRef ref,
    Map<String, dynamic> row,
    String totals,
  ) {
    final l10n = context.l10n;
    final format = ref.read(numberStyleProvider);
    final arabic = context.languageCode == 'ar';
    final items = [
      for (final item
          in (row['items'] as List<dynamic>).cast<Map<String, dynamic>>())
        '${Food.fromJson(item['food'] as Map<String, dynamic>).name(context.languageCode)}'
            ' · ${l10n.gramsValue(format(item['weight_grams'] as num, decimals: 1))}',
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                row[arabic ? 'name_ar' : 'name_en'] as String,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(totals),
              const SizedBox(height: 8),
              Text(items.join('\n')),
              const SizedBox(height: 8),
              FilledButton(
                onPressed: () async {
                  final done = await guard(context, () async {
                    await ref.read(apiClientProvider).post(
                      '/meals/$mealId/swap',
                      {'template_id': row['template_id']},
                    );
                    ref.read(planRepositoryProvider).invalidate();
                  });
                  if (done && context.mounted) context.pop();
                },
                child: Text(l10n.useThisMeal),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
