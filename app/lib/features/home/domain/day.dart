import 'package:freezed_annotation/freezed_annotation.dart';

import '../../food_catalog/domain/food.dart';
import '../../meals/domain/plan.dart';
import '../../rebalancing/domain/adjustment.dart';

part 'day.freezed.dart';
part 'day.g.dart';

@freezed
abstract class Target with _$Target {
  const factory Target({
    required int kcal,
    required int baseKcal,
    required int kcalAdjustment,
    required int proteinG,
    required int carbsG,
    required int fatG,
    required int waterMl,
    required int tdee,
  }) = _Target;

  factory Target.fromJson(Map<String, dynamic> json) => _$TargetFromJson(json);
}

@freezed
abstract class LogEntry with _$LogEntry {
  const factory LogEntry({
    int? id,
    int? foodItemId,
    String? nameEn,
    String? nameAr,
    required double weightGrams,
    required String mealType,
    required double kcal,
    required double proteinG,
    required double carbsG,
    required double fatG,
    required String clientUuid,
    int? planMealId,

    /// Saved on this device and not yet sent to the server.
    @Default(false) bool pending,
  }) = _LogEntry;

  factory LogEntry.fromJson(Map<String, dynamic> json) =>
      _$LogEntryFromJson(json);
}

@freezed
abstract class DayDashboard with _$DayDashboard {
  const factory DayDashboard({
    required String date,
    required Target target,
    required Macros consumed,
    required List<LogEntry> logs,
    required int waterMl,
    required MealPlanView plan,
    DayClosure? closure,
    Adjustment? pendingAdjustment,
    @Default(false) bool stale,
  }) = _DayDashboard;

  factory DayDashboard.fromJson(Map<String, dynamic> json) =>
      _$DayDashboardFromJson(json);
}
