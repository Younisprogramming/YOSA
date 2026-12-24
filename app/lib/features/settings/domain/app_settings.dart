import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/utils/format.dart';

/// Device preferences. English is the default whatever the phone's language is.
class AppSettings {
  const AppSettings({
    this.languageCode = 'en',
    this.arabicDigits = false,
    this.seenNutritionIntro = false,
    this.seenTutorial = false,
  });

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
    languageCode: json['language'] as String? ?? 'en',
    arabicDigits: json['arabic_digits'] as bool? ?? false,
    seenNutritionIntro: json['seen_intro'] as bool? ?? false,
    seenTutorial: json['seen_tutorial'] as bool? ?? false,
  );

  static const storageKey = 'settings';

  final String languageCode;
  final bool arabicDigits;
  final bool seenNutritionIntro;
  final bool seenTutorial;

  AppSettings copyWith({
    String? languageCode,
    bool? arabicDigits,
    bool? seenNutritionIntro,
    bool? seenTutorial,
  }) => AppSettings(
    languageCode: languageCode ?? this.languageCode,
    arabicDigits: arabicDigits ?? this.arabicDigits,
    seenNutritionIntro: seenNutritionIntro ?? this.seenNutritionIntro,
    seenTutorial: seenTutorial ?? this.seenTutorial,
  );

  Map<String, dynamic> toJson() => {
    'language': languageCode,
    'arabic_digits': arabicDigits,
    'seen_intro': seenNutritionIntro,
    'seen_tutorial': seenTutorial,
  };
}

/// Overridden in `main` with the stored settings.
final initialSettingsProvider = Provider<AppSettings>(
  (ref) => const AppSettings(),
);

class SettingsController extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(initialSettingsProvider);

  Future<void> update(AppSettings next) async {
    state = next;
    await ref
        .read(secureStoreProvider)
        .write(AppSettings.storageKey, jsonEncode(next.toJson()));
  }

  Future<void> toggleLanguage() => update(
    state.copyWith(languageCode: state.languageCode == 'en' ? 'ar' : 'en'),
  );
}

final settingsProvider = NotifierProvider<SettingsController, AppSettings>(
  SettingsController.new,
);

final numberStyleProvider = Provider<NumberStyle>(
  (ref) => NumberStyle(
    arabicDigits: ref.watch(settingsProvider.select((s) => s.arabicDigits)),
  ),
);
