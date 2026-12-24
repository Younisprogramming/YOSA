import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'api/api_exception.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String get languageCode => Localizations.localeOf(this).languageCode;
}

String errorMessage(AppLocalizations l10n, Object error) {
  if (error is! ApiException) return l10n.errorGeneric;
  return switch (error.code) {
    'NETWORK' => l10n.errorNetwork,
    'AGE_NOT_ALLOWED' => l10n.errorAgeNotAllowed,
    'BUDGET_EXCEEDED' => l10n.errorBudgetExceeded,
    'INVALID_LOG_DATE' => l10n.errorInvalidDate,
    'NOTHING_LOGGED' => l10n.nothingToFinish,
    _ => l10n.errorGeneric,
  };
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Runs [action] and reports failures in a snack bar. Returns success.
Future<bool> guard(BuildContext context, Future<void> Function() action) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  try {
    await action();
    return true;
  } on ApiException catch (error) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(errorMessage(l10n, error))));
    return false;
  }
}
