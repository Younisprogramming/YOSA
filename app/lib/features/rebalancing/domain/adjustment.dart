import 'package:freezed_annotation/freezed_annotation.dart';

part 'adjustment.freezed.dart';
part 'adjustment.g.dart';

@freezed
abstract class AdjustmentChange with _$AdjustmentChange {
  const factory AdjustmentChange({
    required int planMealItemId,
    required String mealType,
    required String nameEn,
    required String nameAr,
    double? unitGrams,
    required double oldGrams,
    required double newGrams,
    required double deltaKcal,
  }) = _AdjustmentChange;

  factory AdjustmentChange.fromJson(Map<String, dynamic> json) =>
      _$AdjustmentChangeFromJson(json);
}

@freezed
abstract class AdjustmentDay with _$AdjustmentDay {
  const factory AdjustmentDay({
    required String date,
    required int kcalDelta,
    required List<AdjustmentChange> changes,
  }) = _AdjustmentDay;

  factory AdjustmentDay.fromJson(Map<String, dynamic> json) =>
      _$AdjustmentDayFromJson(json);
}

@freezed
abstract class Adjustment with _$Adjustment {
  const factory Adjustment({
    int? id,
    String? sourceDate,
    required String status,
    required int balanceKcal,
    required int forgivenKcal,
    required List<AdjustmentDay> days,
  }) = _Adjustment;

  factory Adjustment.fromJson(Map<String, dynamic> json) =>
      _$AdjustmentFromJson(json);
}

@freezed
abstract class DayClosure with _$DayClosure {
  const factory DayClosure({
    required String logDate,
    required int targetKcal,
    required int consumedKcal,
    required int deltaKcal,
  }) = _DayClosure;

  factory DayClosure.fromJson(Map<String, dynamic> json) =>
      _$DayClosureFromJson(json);
}

@freezed
abstract class CloseResult with _$CloseResult {
  const factory CloseResult({
    required DayClosure closure,
    Adjustment? proposal,
    required int forgivenKcal,
  }) = _CloseResult;

  factory CloseResult.fromJson(Map<String, dynamic> json) =>
      _$CloseResultFromJson(json);
}
