import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yosa/app.dart';
import 'package:yosa/core/providers.dart';
import 'package:yosa/core/storage/local_store.dart';
import 'package:yosa/core/storage/secure_store.dart';
import 'package:yosa/core/utils/format.dart';
import 'package:yosa/features/food_catalog/domain/food.dart';
import 'package:yosa/features/food_catalog/presentation/weight_sheet.dart';
import 'package:yosa/l10n/app_localizations.dart';

Food rice(int id, String state, double kcal) => Food(
  id: id,
  baseFoodId: 'rice',
  nameEn: 'White rice',
  nameAr: 'أرز أبيض',
  category: 'grains',
  state: state,
  kcalPer100g: kcal,
  proteinG: 3,
  carbsG: 28,
  fatG: 0.3,
);

Widget localized(Widget child, {String language = 'en'}) => ProviderScope(
  child: MaterialApp(
    locale: Locale(language),
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    home: Scaffold(body: child),
  ),
);

bool addEnabled(WidgetTester tester) =>
    tester
        .widget<FilledButton>(find.byKey(const Key('weight_add')))
        .onPressed !=
    null;

void main() {
  testWidgets('starts in English and switches to Arabic right-to-left', (
    tester,
  ) async {
    final secure = MemorySecureStore();
    tester.platformDispatcher.localeTestValue = const Locale('ar', 'EG');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    await tester.pumpWidget(
      ProviderScope(
        retry: (_, _) => null,
        overrides: [
          secureStoreProvider.overrideWithValue(secure),
          localStoreProvider.overrideWithValue(MemoryLocalStore()),
        ],
        child: const YosaApp(),
      ),
    );
    await tester.pump();
    expect(find.text('Science-Based Fitness & Nutrition'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('Lose fat'), findsOneWidget);

    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();

    final title = find.text('اخسر الدهون');
    expect(title, findsOneWidget);
    expect(Directionality.of(tester.element(title)), TextDirection.rtl);
    expect(secure.values['settings'], contains('"language":"ar"'));
  });

  testWidgets('a two-state food needs a cooking state before adding', (
    tester,
  ) async {
    await tester.pumpWidget(
      localized(
        WeightSheet(variants: [rice(1, 'raw', 365), rice(2, 'cooked', 130)]),
      ),
    );
    await tester.enterText(find.byKey(const Key('grams_field')), '200');
    await tester.pump();

    expect(find.textContaining('before or after cooking'), findsWidgets);
    expect(addEnabled(tester), isFalse);

    await tester.tap(find.text('After cooking'));
    await tester.pump();

    expect(find.text('260 kcal'), findsOneWidget);
    expect(addEnabled(tester), isTrue);
  });

  testWidgets(
    'a single-state food hides the toggle and accepts Arabic digits',
    (tester) async {
      await tester.pumpWidget(
        localized(WeightSheet(variants: [rice(1, 'na', 100)]), language: 'ar'),
      );
      expect(find.byType(SegmentedButton<String>), findsNothing);
      expect(find.textContaining('اختار الحالة'), findsNothing);

      await tester.enterText(find.byKey(const Key('grams_field')), '١٥٠');
      await tester.pump();

      expect(find.text('150 سعرة'), findsOneWidget);
    },
  );

  test('numbers use Western digits unless Arabic digits are chosen', () {
    expect(const NumberStyle()(1743.4), '1743');
    expect(const NumberStyle(arabicDigits: true)(1743), '١٧٤٣');
    expect(const NumberStyle()(12.50, decimals: 1), '12.5');
    expect(parseNumber('٧٠٫٥'), 70.5);
    expect(parseNumber('abc'), isNull);
    expect(parseNumber('Infinity'), isNull);
  });
}
