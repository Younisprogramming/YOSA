import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/slide_deck.dart';
import '../../settings/domain/app_settings.dart';
import '../data/adjustment_repository.dart';
import '../domain/adjustment.dart';
import 'adjustment_days.dart';

/// Tap-to-advance walkthrough shown once, after the first full meal plan.
class TutorialScreen extends ConsumerStatefulWidget {
  const TutorialScreen({super.key});

  @override
  ConsumerState<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends ConsumerState<TutorialScreen> {
  static const _exampleEaten = 2000;
  static const _exampleTarget = 1600;
  static const _surplus = _exampleEaten - _exampleTarget;
  static const _steps = 5;

  int _step = 0;
  late final Future<Adjustment?> _preview = ref
      .read(adjustmentRepositoryProvider)
      .preview(_surplus)
      .then<Adjustment?>((value) => value)
      // Offline: the walkthrough still explains the idea.
      .catchError((Object _) => null);

  Future<void> _advance() async {
    if (_step < _steps - 1) return setState(() => _step++);
    final settings = ref.read(settingsProvider);
    await ref
        .read(settingsProvider.notifier)
        .update(settings.copyWith(seenTutorial: true));
    if (mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final format = ref.watch(numberStyleProvider);
    final (icon, text) = switch (_step) {
      0 => (Icons.help_outline, l10n.tutorialHook),
      1 => (Icons.balance, l10n.tutorialExplain),
      2 => (
        Icons.restaurant,
        l10n.tutorialExample1(format(_exampleEaten), format(_exampleTarget)),
      ),
      3 => (Icons.spa_outlined, l10n.tutorialExample2(format(_surplus))),
      _ => (Icons.event_repeat, l10n.tutorialExample3),
    };

    return Scaffold(
      body: GestureDetector(
        key: const Key('tutorial'),
        behavior: HitTestBehavior.opaque,
        onTap: _advance,
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Icon(icon, size: 72, color: theme.colorScheme.primary),
                        const SizedBox(height: 24),
                        Text(
                          text,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleLarge,
                        ),
                        if (_step == _steps - 1)
                          Padding(
                            padding: const EdgeInsets.only(top: 24),
                            child: FutureBuilder(
                              future: _preview,
                              builder: (context, snapshot) {
                                final preview = snapshot.data;
                                if (preview == null) {
                                  return const SizedBox.shrink();
                                }
                                return AdjustmentDays(days: preview.days);
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              PageDots(count: _steps, current: _step),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Text(l10n.tutorialTap),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
