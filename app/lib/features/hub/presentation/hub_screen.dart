import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../settings/domain/app_settings.dart';

/// Module selection. Rows are directional, so Arabic mirrors the cards.
class HubScreen extends ConsumerWidget {
  const HubScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: const [LanguageToggle()],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              l10n.appName,
              textAlign: TextAlign.center,
              style: theme.textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(l10n.tagline, textAlign: TextAlign.center),
            const SizedBox(height: 40),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: _ModuleCard(
                    key: const Key('module_food'),
                    label: l10n.food,
                    caption: l10n.tapToEnter,
                    icon: Icons.restaurant,
                    onTap: () => context.go(
                      ref.read(settingsProvider).seenNutritionIntro
                          ? '/home'
                          : '/nutrition-intro',
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: _ModuleCard(
                    key: const Key('module_gym'),
                    label: l10n.gym,
                    caption: l10n.comingSoon,
                    icon: Icons.fitness_center,
                    muted: true,
                    onTap: () => context.push('/gym'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    super.key,
    required this.label,
    required this.caption,
    required this.icon,
    required this.onTap,
    this.muted = false,
  });

  final String label;
  final String caption;
  final IconData icon;
  final VoidCallback onTap;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = muted ? theme.colorScheme.outline : theme.colorScheme.primary;
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 0.8,
          child: Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 40, color: color),
                    const SizedBox(height: 12),
                    Text(label, style: theme.textTheme.titleLarge),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(caption, style: theme.textTheme.bodySmall),
      ],
    );
  }
}
