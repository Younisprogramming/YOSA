import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';

/// Phase 2 placeholder. The gym module plugs in behind the `/gym` route.
class GymScreen extends StatelessWidget {
  const GymScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.gym)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.fitness_center,
                size: 72,
                color: theme.colorScheme.outline,
              ),
              const SizedBox(height: 16),
              Text(l10n.gymTitle, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text(l10n.gymBody, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
