import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../rebalancing/data/adjustment_repository.dart';
import '../../settings/domain/app_settings.dart';

class AdjustmentHistoryScreen extends ConsumerWidget {
  const AdjustmentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final format = ref.watch(numberStyleProvider);
    final status = {
      'pending': l10n.statusPending,
      'approved': l10n.statusApproved,
      'rejected': l10n.statusRejected,
      'expired': l10n.statusExpired,
      'reverted': l10n.statusReverted,
    };
    return Scaffold(
      appBar: AppBar(title: Text(l10n.adjustmentHistory)),
      body: AsyncView(
        value: ref.watch(adjustmentHistoryProvider),
        onRetry: () => ref.invalidate(adjustmentHistoryProvider),
        builder: (rows) => rows.isEmpty
            ? Center(child: Text(l10n.noAdjustments))
            : ListView(
                children: [
                  for (final row in rows)
                    ListTile(
                      title: Text(
                        '${row.sourceDate} · '
                        '${l10n.kcalValue(format.signed(row.balanceKcal))}',
                      ),
                      subtitle: Text(status[row.status] ?? row.status),
                      trailing: switch (row.status) {
                        'approved' => TextButton(
                          onPressed: () => guard(
                            context,
                            () => ref
                                .read(adjustmentRepositoryProvider)
                                .revert(row.id!),
                          ),
                          child: Text(l10n.undo),
                        ),
                        'pending' => TextButton(
                          onPressed: () =>
                              context.push('/adjustment', extra: row),
                          child: Text(l10n.review),
                        ),
                        _ => null,
                      },
                    ),
                ],
              ),
      ),
    );
  }
}
