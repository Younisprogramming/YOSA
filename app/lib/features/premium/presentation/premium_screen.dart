import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';

/// Locked Premium features. Payments are not part of the MVP.
class PremiumScreen extends StatelessWidget {
  const PremiumScreen({super.key, required this.feature});

  /// `swap` or `plan`.
  final String feature;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final swap = feature == 'swap';
    return Scaffold(
      appBar: AppBar(title: Text(l10n.premium)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                swap ? Icons.swap_horiz : Icons.assignment_outlined,
                size: 72,
                color: theme.colorScheme.tertiary,
              ),
              const SizedBox(height: 12),
              const PremiumBadge(),
              const SizedBox(height: 16),
              Text(
                swap ? l10n.premiumSwapTitle : l10n.premiumPlanTitle,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                swap ? l10n.premiumSwapBody : l10n.premiumPlanBody,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
