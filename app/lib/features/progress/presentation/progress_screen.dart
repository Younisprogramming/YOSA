import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../home/data/day_repository.dart';
import '../../session/data/session_controller.dart';
import '../../settings/domain/app_settings.dart';

/// Goal and targets, reports and settings.
class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.deleteConfirmTitle),
        content: Text(l10n.deleteConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    final router = GoRouter.of(context);
    final done = await guard(
      context,
      () => ref.read(sessionProvider.notifier).deleteAccount(),
    );
    if (done) router.go('/welcome');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final settings = ref.watch(settingsProvider);
    final profile = ref.watch(profileProvider).value;
    final target = ref.watch(dashboardProvider).value?.target;
    final account = ref.watch(sessionProvider).value;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.goalAndProgress)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (account != null)
            Text(account.name, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                if (profile != null)
                  ListTile(
                    leading: const Icon(Icons.flag_outlined),
                    title: Text(l10n.yourGoal),
                    subtitle: Text(
                      profile.goal == 'cut' ? l10n.goalCut : l10n.goalBulk,
                    ),
                  ),
                if (target != null) ...[
                  ListTile(
                    leading: const Icon(Icons.local_fire_department_outlined),
                    title: Text(l10n.dailyCalories),
                    subtitle: Text(
                      '${l10n.kcalValue(format(target.baseKcal))}\n'
                      '${l10n.macrosLine(format(target.proteinG), format(target.carbsG), format(target.fatG))}',
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.water_drop_outlined),
                    title: Text(l10n.dailyWater),
                    subtitle: Text(l10n.mlValue(format(target.waterMl))),
                  ),
                ],
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(l10n.editProfile),
                  onTap: () async {
                    await context.push('/profile');
                    ref.invalidate(dashboardProvider);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  key: const Key('weekly_report'),
                  leading: const Icon(Icons.bar_chart),
                  title: Text(l10n.weeklyReport),
                  onTap: () => context.push('/weekly'),
                ),
                ListTile(
                  leading: const Icon(Icons.history),
                  title: Text(l10n.adjustmentHistory),
                  onTap: () => context.push('/history'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(l10n.settings, style: theme.textTheme.titleLarge),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.language),
            trailing: const LanguageToggle(),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.pin_outlined),
            title: Text(l10n.arabicDigits),
            value: settings.arabicDigits,
            onChanged: (value) => ref
                .read(settingsProvider.notifier)
                .update(settings.copyWith(arabicDigits: value)),
          ),
          ListTile(
            leading: Icon(Icons.delete_forever, color: theme.colorScheme.error),
            title: Text(l10n.deleteData),
            onTap: () => _delete(context, ref),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.disclaimer,
            style: theme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
