import '../../../l10n/app_localizations.dart';

String mealTypeName(AppLocalizations l10n, String type) => switch (type) {
  'breakfast' => l10n.mealBreakfast,
  'lunch' => l10n.mealLunch,
  'dinner' => l10n.mealDinner,
  _ => l10n.mealSnack,
};

/// A sensible default for food logged outside the plan.
String mealTypeAt(DateTime time) => switch (time.hour) {
  < 11 => 'breakfast',
  < 16 => 'lunch',
  < 22 => 'dinner',
  _ => 'snack',
};
