import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/api/sync_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/ui.dart';
import '../../../core/widgets/progress.dart';
import '../../logging/data/log_repository.dart';
import '../../settings/domain/app_settings.dart';

/// Same ring as calories, with three quick-add containers below it.
class WaterPage extends ConsumerWidget {
  const WaterPage({super.key, required this.totalMl, required this.targetMl});

  final int totalMl;
  final int targetMl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final format = ref.watch(numberStyleProvider);
    final theme = Theme.of(context);
    final containers = [
      (1500, 'large_bottle', l10n.largeBottle, Icons.water_drop),
      (650, 'small_bottle', l10n.smallBottle, Icons.local_drink),
      (300, 'small_cup', l10n.smallCup, Icons.coffee_outlined),
    ];
    return Column(
      children: [
        Text(l10n.water, style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        ProgressRing(
          progress: targetMl == 0 ? 0 : totalMl / targetMl,
          color: AppColors.water,
          child: Column(
            children: [
              Text(
                format(totalMl),
                key: const Key('water_total'),
                style: theme.textTheme.displaySmall,
              ),
              Text(l10n.waterOfTarget(format(targetMl))),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            for (final (volume, container, name, icon) in containers)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: OutlinedButton(
                    key: Key('water_$volume'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 4,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    onPressed: () => guard(context, () async {
                      final result = await ref
                          .read(logRepositoryProvider)
                          .addWater(volume, container);
                      if (result == WriteResult.queued && context.mounted) {
                        showMessage(context, l10n.offlineSaved);
                      }
                    }),
                    child: Column(
                      children: [
                        Icon(icon, color: AppColors.water),
                        Text(
                          name,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodySmall,
                        ),
                        Text(l10n.mlValue(format(volume))),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
