import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/ui.dart';
import '../../../core/widgets/slide_deck.dart';
import '../../settings/domain/app_settings.dart';

/// First-time explanation of calories and macros.
class NutritionIntroScreen extends ConsumerWidget {
  const NutritionIntroScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return SlideDeck(
      onDone: () async {
        final settings = ref.read(settingsProvider);
        await ref
            .read(settingsProvider.notifier)
            .update(settings.copyWith(seenNutritionIntro: true));
        if (context.mounted) context.go('/home');
      },
      slides: [
        Slide(
          icon: Icons.local_fire_department_outlined,
          title: l10n.intro1Title,
          body: l10n.intro1Body,
          color: AppColors.calories,
        ),
        Slide(
          icon: Icons.egg_alt_outlined,
          title: l10n.intro2Title,
          body: l10n.intro2Body,
          color: AppColors.protein,
        ),
        Slide(
          icon: Icons.rice_bowl_outlined,
          title: l10n.intro3Title,
          body: l10n.intro3Body,
          color: AppColors.carbs,
        ),
        Slide(
          icon: Icons.water_drop_outlined,
          title: l10n.intro4Title,
          body: l10n.intro4Body,
          color: AppColors.fat,
        ),
        Slide(
          icon: Icons.scale_outlined,
          title: l10n.intro5Title,
          body: l10n.intro5Body,
        ),
      ],
    );
  }
}
