import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../settings/domain/app_settings.dart';
import '../data/adjustment_repository.dart';
import '../domain/adjustment.dart';
import 'adjustment_days.dart';

/// Nothing is applied unless the user approves it here.
class AdjustmentScreen extends ConsumerWidget {
  const AdjustmentScreen({super.key, required this.proposal});

  final Adjustment proposal;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final balance = proposal.balanceKcal;
    final id = proposal.id;

    Future<void> decide(
      Future<void> Function(int id) action, {
      bool? ok,
    }) async {
      final done = await guard(context, () => action(id!));
      if (!done || !context.mounted) return;
      if (ok ?? false) showMessage(context, l10n.approved);
      context.pop();
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.adjustTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            balance > 0
                ? l10n.adjustSurplusIntro(format(balance))
                : balance < 0
                ? l10n.adjustDeficitIntro(format(-balance))
                : l10n.adjustCancelIntro,
            style: theme.textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          AdjustmentDays(days: proposal.days),
          if (proposal.forgivenKcal != 0)
            Text(l10n.forgivenNote(format(proposal.forgivenKcal.abs()))),
        ],
      ),
      bottomNavigationBar: id == null || proposal.status != 'pending'
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        key: const Key('reject'),
                        onPressed: () => decide(
                          ref.read(adjustmentRepositoryProvider).reject,
                        ),
                        child: Text(l10n.notNow),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton(
                        key: const Key('approve'),
                        onPressed: () => decide(
                          ref.read(adjustmentRepositoryProvider).approve,
                          ok: true,
                        ),
                        child: Text(l10n.approve),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
