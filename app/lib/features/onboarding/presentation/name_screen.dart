import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/ui.dart';
import '../../../core/widgets/common.dart';
import '../../session/data/session_controller.dart';

/// One centred field. Submitting it creates the guest account.
class NameScreen extends ConsumerStatefulWidget {
  const NameScreen({super.key});

  @override
  ConsumerState<NameScreen> createState() => _NameScreenState();
}

class _NameScreenState extends ConsumerState<NameScreen> {
  final _controller = TextEditingController();
  bool _busy = false;
  bool _empty = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return setState(() => _empty = true);
    setState(() => _busy = true);
    final created = await guard(
      context,
      () => ref.read(sessionProvider.notifier).createGuest(name),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (created) context.go('/setup');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(actions: const [LanguageToggle()]),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: Column(
              children: [
                TextField(
                  key: const Key('name_field'),
                  controller: _controller,
                  textAlign: TextAlign.center,
                  maxLength: 60,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  onChanged: (_) {
                    if (_empty) setState(() => _empty = false);
                  },
                  decoration: InputDecoration(
                    hintText: l10n.usernameHint,
                    errorText: _empty ? l10n.nameRequired : null,
                    counterText: '',
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _busy ? null : _submit,
                  child: _busy
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(l10n.continueLabel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
