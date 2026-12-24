import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../session/data/session_controller.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  static const minimumDuration = Duration(milliseconds: 1200);

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  Object? _error;

  @override
  void initState() {
    super.initState();
    unawaited(_start());
  }

  Future<void> _start() async {
    final minimum = Future<void>.delayed(SplashScreen.minimumDuration);
    try {
      final account = await ref.read(sessionProvider.future);
      await minimum;
      if (!mounted) return;
      context.go(
        account == null
            ? '/welcome'
            : account.hasProfile
            ? '/home'
            : '/setup',
      );
    } on Exception catch (error) {
      if (mounted) setState(() => _error = error);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final error = _error;
    return Scaffold(
      body: error != null
          ? ErrorRetry(
              error: error,
              onRetry: () {
                setState(() => _error = null);
                ref.invalidate(sessionProvider);
                unawaited(_start());
              },
            )
          : Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    context.l10n.appName,
                    style: theme.textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(context.l10n.tagline, style: theme.textTheme.bodyLarge),
                ],
              ),
            ),
    );
  }
}
