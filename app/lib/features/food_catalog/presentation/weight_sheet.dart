import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/utils/format.dart';
import '../../settings/domain/app_settings.dart';
import '../domain/food.dart';

typedef FoodAmount = ({Food food, double grams});

/// Asks for a weight (and cooking state) for one food.
/// [variants] are the catalog rows of the same food.
Future<FoodAmount?> showWeightSheet(
  BuildContext context,
  List<Food> variants, {
  FoodAmount? initial,
}) {
  return showModalBottomSheet<FoodAmount>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => WeightSheet(variants: variants, initial: initial),
  );
}

class WeightSheet extends ConsumerStatefulWidget {
  const WeightSheet({super.key, required this.variants, this.initial});

  final List<Food> variants;
  final FoodAmount? initial;

  @override
  ConsumerState<WeightSheet> createState() => _WeightSheetState();
}

class _WeightSheetState extends ConsumerState<WeightSheet> {
  late final TextEditingController _grams = TextEditingController(
    text: widget.initial == null
        ? ''
        : const NumberStyle()(widget.initial!.grams, decimals: 1),
  );
  // Unselected until the user says how they weighed it, unless editing.
  late Food? _food =
      widget.initial?.food ??
      (widget.variants.length == 1 ? widget.variants.single : null);

  @override
  void dispose() {
    _grams.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final grams = parseNumber(_grams.text);
    final validGrams = grams != null && grams >= 1 && grams <= 5000;
    final food = _food;
    final shown = food ?? widget.variants.first;
    final hasStates = widget.variants.length > 1;
    final macros = food != null && validGrams ? food.macrosFor(grams) : null;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        24 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              shown.name(context.languageCode),
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('grams_field'),
                    controller: _grams,
                    autofocus: true,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: (_) => setState(() {}),
                    decoration: InputDecoration(
                      labelText: l10n.weightGrams,
                      errorText: _grams.text.isNotEmpty && !validGrams
                          ? l10n.enterWeight
                          : null,
                      errorMaxLines: 3,
                    ),
                  ),
                ),
                if (hasStates) ...[
                  const SizedBox(width: 12),
                  SegmentedButton<String>(
                    direction: Axis.vertical,
                    emptySelectionAllowed: true,
                    showSelectedIcon: false,
                    segments: [
                      ButtonSegment(
                        value: 'raw',
                        label: Text(l10n.beforeCooking),
                      ),
                      ButtonSegment(
                        value: 'cooked',
                        label: Text(l10n.afterCooking),
                      ),
                    ],
                    selected: {if (food != null) food.state},
                    onSelectionChanged: (selection) {
                      if (selection.isEmpty) return;
                      setState(
                        () => _food = widget.variants.firstWhere(
                          (f) => f.state == selection.first,
                        ),
                      );
                    },
                  ),
                ],
              ],
            ),
            if (hasStates)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  l10n.cookingHelper,
                  style: theme.textTheme.bodySmall,
                ),
              ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: [
                for (final portion in shown.commonPortions)
                  ActionChip(
                    label: Text(
                      '${context.languageCode == 'ar' ? portion.labelAr : portion.labelEn}'
                      ' · ${l10n.gramsValue(format(portion.grams))}',
                    ),
                    onPressed: () => setState(
                      () => _grams.text = const NumberStyle()(portion.grams),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            if (macros != null) ...[
              Text(
                l10n.kcalValue(format(macros.kcal)),
                style: theme.textTheme.headlineSmall,
              ),
              Text(
                l10n.macrosLine(
                  format(macros.proteinG),
                  format(macros.carbsG),
                  format(macros.fatG),
                ),
              ),
            ] else if (hasStates && food == null)
              Text(l10n.chooseState),
            const SizedBox(height: 16),
            FilledButton(
              key: const Key('weight_add'),
              onPressed: food != null && validGrams
                  ? () => Navigator.pop(context, (food: food, grams: grams))
                  : null,
              child: Text(widget.initial == null ? l10n.add : l10n.save),
            ),
          ],
        ),
      ),
    );
  }
}
