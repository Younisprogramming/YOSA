import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/common.dart';
import '../../settings/domain/app_settings.dart';
import '../data/food_repository.dart';
import '../domain/food.dart';
import 'weight_sheet.dart';

/// Searchable catalog. Pops with the chosen food and weight.
class FoodCatalogScreen extends ConsumerStatefulWidget {
  const FoodCatalogScreen({super.key});

  static Future<FoodAmount?> pick(BuildContext context) =>
      Navigator.of(context, rootNavigator: true).push<FoodAmount>(
        MaterialPageRoute(builder: (_) => const FoodCatalogScreen()),
      );

  @override
  ConsumerState<FoodCatalogScreen> createState() => _FoodCatalogScreenState();
}

class _FoodCatalogScreenState extends ConsumerState<FoodCatalogScreen> {
  String _query = '';
  String? _category;

  /// One entry per food; raw and cooked rows stay together.
  List<List<Food>> _group(List<Food> foods) {
    final words = normalizeSearch(_query).split(' ');
    final groups = <String, List<Food>>{};
    for (final food in foods) {
      final text = normalizeSearch('${food.nameEn} ${food.nameAr}');
      if (_category != null && food.category != _category) continue;
      if (!words.every(text.contains)) continue;
      groups.putIfAbsent(food.baseFoodId, () => []).add(food);
    }
    final code = context.languageCode;
    return groups.values.toList()
      ..sort((a, b) => a.first.name(code).compareTo(b.first.name(code)));
  }

  String _categoryName(String category) {
    final l10n = context.l10n;
    return switch (category) {
      'grains' => l10n.categoryGrains,
      'bread' => l10n.categoryBread,
      'protein' => l10n.categoryProtein,
      'legumes' => l10n.categoryLegumes,
      'dairy' => l10n.categoryDairy,
      'fruit' => l10n.categoryFruit,
      'vegetables' => l10n.categoryVegetables,
      'fats' => l10n.categoryFats,
      'sweets' => l10n.categorySweets,
      'snacks' => l10n.categorySnacks,
      'drinks' => l10n.categoryDrinks,
      _ => l10n.categoryDishes,
    };
  }

  Future<void> _choose(List<Food> variants) async {
    final amount = await showWeightSheet(context, variants);
    if (amount != null && mounted) Navigator.pop(context, amount);
  }

  Future<void> _addCustom() async {
    final values = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (_) => const _CustomFoodDialog(),
    );
    if (values == null || !mounted) return;
    Food? created;
    await guard(context, () async {
      created = await ref.read(foodRepositoryProvider).createCustom(values);
    });
    if (created != null && mounted) await _choose([created!]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final format = ref.watch(numberStyleProvider);
    final catalog = ref.watch(catalogProvider);
    const categories = [
      'protein',
      'grains',
      'bread',
      'legumes',
      'dairy',
      'fruit',
      'vegetables',
      'fats',
      'snacks',
      'sweets',
      'drinks',
      'dishes',
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.searchFood)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TextField(
              key: const Key('food_search'),
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.searchFood,
              ),
            ),
          ),
          SizedBox(
            height: 56,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                for (final category in [null, ...categories])
                  Padding(
                    padding: const EdgeInsets.all(4),
                    child: ChoiceChip(
                      label: Text(
                        category == null
                            ? l10n.allCategories
                            : _categoryName(category),
                      ),
                      selected: _category == category,
                      onSelected: (_) => setState(() => _category = category),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: AsyncView(
              value: catalog,
              onRetry: () => ref.invalidate(catalogProvider),
              builder: (foods) {
                final groups = _group(foods);
                return ListView.builder(
                  itemCount: groups.length + 1,
                  itemBuilder: (context, index) {
                    if (index == groups.length) {
                      return Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            if (groups.isEmpty) Text(l10n.noResults),
                            TextButton.icon(
                              onPressed: _addCustom,
                              icon: const Icon(Icons.add),
                              label: Text(l10n.addCustomFood),
                            ),
                          ],
                        ),
                      );
                    }
                    final variants = groups[index];
                    // Most people weigh after cooking, so show that value.
                    final shown = variants.firstWhere(
                      (f) => f.state == 'cooked',
                      orElse: () => variants.first,
                    );
                    return ListTile(
                      title: Text(shown.name(context.languageCode)),
                      subtitle: Text(
                        '${l10n.per100g(format(shown.kcalPer100g))}\n'
                        '${l10n.macrosLine(format(shown.proteinG), format(shown.carbsG), format(shown.fatG))}',
                      ),
                      isThreeLine: true,
                      trailing: const Icon(Icons.add_circle_outline),
                      onTap: () => _choose(variants),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomFoodDialog extends StatefulWidget {
  const _CustomFoodDialog();

  @override
  State<_CustomFoodDialog> createState() => _CustomFoodDialogState();
}

class _CustomFoodDialogState extends State<_CustomFoodDialog> {
  final _name = TextEditingController();
  final _numbers = List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    _name.dispose();
    for (final controller in _numbers) {
      controller.dispose();
    }
    super.dispose();
  }

  Map<String, dynamic>? get _values {
    final values = [for (final c in _numbers) parseNumber(c.text)];
    if (_name.text.trim().isEmpty || values.any((v) => v == null || v < 0)) {
      return null;
    }
    final [kcal!, protein!, carbs!, fat!] = values;
    if (kcal > 900 || protein + carbs + fat > 100) return null;
    return {
      'name': _name.text.trim(),
      'kcal_per_100g': kcal,
      'protein_g': protein,
      'carbs_g': carbs,
      'fat_g': fat,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final labels = [
      l10n.kcalPer100,
      l10n.proteinPer100,
      l10n.carbsPer100,
      l10n.fatPer100,
    ];
    final values = _values;
    return AlertDialog(
      title: Text(l10n.addCustomFood),
      scrollable: true,
      content: Column(
        children: [
          TextField(
            controller: _name,
            maxLength: 120,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              labelText: l10n.foodName,
              counterText: '',
            ),
          ),
          for (var i = 0; i < labels.length; i++)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: TextField(
                controller: _numbers[i],
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(labelText: labels[i]),
              ),
            ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: values == null
              ? null
              : () => Navigator.pop(context, values),
          child: Text(l10n.add),
        ),
      ],
    );
  }
}
