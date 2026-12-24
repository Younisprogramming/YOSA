import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/providers.dart';
import '../../../core/ui.dart';
import '../../../core/utils/format.dart';
import '../../../core/widgets/common.dart';
import '../../session/data/session_controller.dart';
import '../../session/domain/account.dart';
import '../../settings/domain/app_settings.dart';

/// The start questions, one per step. Also used to edit them later.
class SetupScreen extends ConsumerStatefulWidget {
  const SetupScreen({super.key, this.editing = false});

  final bool editing;

  @override
  ConsumerState<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends ConsumerState<SetupScreen> {
  static const _steps = 7;

  final _weight = TextEditingController();
  final _height = TextEditingController();
  int _step = 0;
  bool _busy = false;
  String? _gender;
  DateTime? _birthDate;
  String? _activity;
  String? _goal;
  int? _meals;

  @override
  void initState() {
    super.initState();
    if (widget.editing) _prefill();
  }

  @override
  void dispose() {
    _weight.dispose();
    _height.dispose();
    super.dispose();
  }

  Future<void> _prefill() async {
    await guard(context, () async {
      final profile = await ref.read(sessionProvider.notifier).fetchProfile();
      if (!mounted) return;
      setState(() {
        _gender = profile.gender;
        _birthDate = DateTime.parse(profile.birthDate);
        _weight.text = const NumberStyle()(profile.weightKg, decimals: 1);
        _height.text = const NumberStyle()(profile.heightCm, decimals: 1);
        _activity = profile.activityLevel;
        _goal = profile.goal;
        _meals = profile.mealsPerDay;
      });
    });
  }

  double? _inRange(TextEditingController field, double min, double max) {
    final value = parseNumber(field.text);
    return value != null && value >= min && value <= max ? value : null;
  }

  bool get _valid => switch (_step) {
    0 => _gender != null,
    1 => _birthDate != null,
    2 => _inRange(_weight, 30, 300) != null,
    3 => _inRange(_height, 100, 250) != null,
    4 => _activity != null,
    5 => _goal != null,
    _ => _meals != null,
  };

  int? get _age {
    final birth = _birthDate;
    if (birth == null) return null;
    final now = ref.read(clockProvider)();
    final hadBirthday =
        now.month > birth.month ||
        (now.month == birth.month && now.day >= birth.day);
    return now.year - birth.year - (hadBirthday ? 0 : 1);
  }

  Future<void> _next() async {
    FocusScope.of(context).unfocus();
    if (_step < _steps - 1) return setState(() => _step++);
    setState(() => _busy = true);
    final saved = await guard(
      context,
      () => ref
          .read(sessionProvider.notifier)
          .saveProfile(
            Profile(
              gender: _gender!,
              birthDate: isoDate(_birthDate!),
              weightKg: _inRange(_weight, 30, 300)!,
              heightCm: _inRange(_height, 100, 250)!,
              activityLevel: _activity!,
              goal: _goal!,
              mealsPerDay: _meals!,
            ),
          ),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    if (!saved) return;
    widget.editing ? context.pop() : context.go('/hub');
  }

  Future<void> _pickDate() async {
    final now = ref.read(clockProvider)();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 25),
      firstDate: DateTime(now.year - 100),
      lastDate: now,
      initialDatePickerMode: DatePickerMode.year,
    );
    if (picked != null) setState(() => _birthDate = picked);
  }

  Widget _choices<T>(
    List<(T, String, String?)> options,
    T? selected,
    ValueChanged<T> onSelected,
  ) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        for (final (value, title, hint) in options)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Card(
              color: value == selected ? scheme.primaryContainer : null,
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                title: Text(title),
                subtitle: hint == null ? null : Text(hint),
                selected: value == selected,
                trailing: value == selected
                    ? const Icon(Icons.check_circle)
                    : null,
                onTap: () => setState(() => onSelected(value)),
              ),
            ),
          ),
      ],
    );
  }

  Widget _numberField(
    TextEditingController controller,
    String label,
    int min,
    int max,
  ) {
    final format = ref.read(numberStyleProvider);
    final invalid =
        controller.text.isNotEmpty &&
        _inRange(controller, min.toDouble(), max.toDouble()) == null;
    return TextField(
      key: ValueKey(label),
      controller: controller,
      autofocus: true,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.headlineMedium,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(
        labelText: label,
        errorText: invalid
            ? context.l10n.outOfRange(format(min), format(max))
            : null,
      ),
    );
  }

  (String, Widget) _question() {
    final l10n = context.l10n;
    final format = ref.read(numberStyleProvider);
    final age = _age;
    return switch (_step) {
      0 => (
        l10n.questionGender,
        _choices<String>(
          [('male', l10n.male, null), ('female', l10n.female, null)],
          _gender,
          (value) => _gender = value,
        ),
      ),
      1 => (
        l10n.questionAge,
        Column(
          children: [
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.cake_outlined),
              label: Text(
                age == null ? l10n.chooseBirthDate : l10n.ageYears(format(age)),
              ),
            ),
            if (age != null && age < 18 && age >= 13)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(l10n.teenNotice, textAlign: TextAlign.center),
              ),
            if (age != null && age < 13)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(l10n.errorAgeNotAllowed),
              ),
          ],
        ),
      ),
      2 => (l10n.questionWeight, _numberField(_weight, l10n.weightKg, 30, 300)),
      3 => (
        l10n.questionHeight,
        _numberField(_height, l10n.heightCm, 100, 250),
      ),
      4 => (
        l10n.questionActivity,
        _choices<String>(
          [
            ('sedentary', l10n.activitySedentary, l10n.activitySedentaryHint),
            ('light', l10n.activityLight, l10n.activityLightHint),
            ('moderate', l10n.activityModerate, l10n.activityModerateHint),
            (
              'very_active',
              l10n.activityVeryActive,
              l10n.activityVeryActiveHint,
            ),
          ],
          _activity,
          (value) => _activity = value,
        ),
      ),
      5 => (
        l10n.questionGoal,
        _choices<String>(
          [
            ('cut', l10n.goalCut, l10n.goalCutHint),
            ('lean_bulk', l10n.goalBulk, l10n.goalBulkHint),
          ],
          _goal,
          (value) => _goal = value,
        ),
      ),
      _ => (
        l10n.questionMeals,
        _choices<int>(
          [
            for (final count in [3, 4, 5])
              (count, l10n.mealsCount(format(count)), null),
          ],
          _meals,
          (value) => _meals = value,
        ),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (title, body) = _question();
    final tooYoung = _step == 1 && (_age ?? 99) < 13;
    return PopScope(
      canPop: widget.editing && _step == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _step > 0) setState(() => _step--);
      },
      child: Scaffold(
        appBar: AppBar(
          leading: _step > 0
              ? BackButton(onPressed: () => setState(() => _step--))
              : widget.editing
              ? const BackButton()
              : null,
          title: LinearProgressIndicator(value: (_step + 1) / _steps),
          actions: const [LanguageToggle()],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 32),
                    body,
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: FilledButton(
                  key: const Key('setup_next'),
                  style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(52),
                  ),
                  onPressed: _valid && !tooYoung && !_busy ? _next : null,
                  child: Text(_step == _steps - 1 ? l10n.save : l10n.next),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
