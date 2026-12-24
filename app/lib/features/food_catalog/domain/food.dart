import 'package:freezed_annotation/freezed_annotation.dart';

part 'food.freezed.dart';
part 'food.g.dart';

@freezed
abstract class FoodPortion with _$FoodPortion {
  const factory FoodPortion({
    required String labelEn,
    required String labelAr,
    required double grams,
  }) = _FoodPortion;

  factory FoodPortion.fromJson(Map<String, dynamic> json) =>
      _$FoodPortionFromJson(json);
}

@freezed
abstract class Macros with _$Macros {
  const Macros._();

  const factory Macros({
    @Default(0) double kcal,
    @Default(0) double proteinG,
    @Default(0) double carbsG,
    @Default(0) double fatG,
  }) = _Macros;

  factory Macros.fromJson(Map<String, dynamic> json) => _$MacrosFromJson(json);

  Macros operator +(Macros other) => Macros(
    kcal: kcal + other.kcal,
    proteinG: proteinG + other.proteinG,
    carbsG: carbsG + other.carbsG,
    fatG: fatG + other.fatG,
  );
}

/// One catalog row, i.e. one food in one cooking state.
@freezed
abstract class Food with _$Food {
  const Food._();

  const factory Food({
    required int id,
    required String baseFoodId,
    required String nameEn,
    required String nameAr,
    required String category,
    required String state,
    @JsonKey(name: 'kcal_per_100g') required double kcalPer100g,
    required double proteinG,
    required double carbsG,
    required double fatG,
    @Default([]) List<FoodPortion> commonPortions,
  }) = _Food;

  factory Food.fromJson(Map<String, dynamic> json) => _$FoodFromJson(json);

  String name(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;

  /// Preview only; the server computes the stored values.
  Macros macrosFor(double grams) {
    final ratio = grams / 100;
    return Macros(
      kcal: kcalPer100g * ratio,
      proteinG: proteinG * ratio,
      carbsG: carbsG * ratio,
      fatG: fatG * ratio,
    );
  }
}
