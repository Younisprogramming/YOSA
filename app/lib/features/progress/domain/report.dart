import 'package:freezed_annotation/freezed_annotation.dart';

import '../../food_catalog/domain/food.dart';

part 'report.freezed.dart';
part 'report.g.dart';

@freezed
abstract class ReportDay with _$ReportDay {
  const factory ReportDay({
    required String date,
    required bool logged,
    required int targetKcal,
    required double kcal,
  }) = _ReportDay;

  factory ReportDay.fromJson(Map<String, dynamic> json) =>
      _$ReportDayFromJson(json);
}

@freezed
abstract class WeeklyReport with _$WeeklyReport {
  const factory WeeklyReport({
    required String weekStart,
    required String weekEnd,
    required List<ReportDay> days,
    required int loggedDays,
    required Macros totals,
    required Macros average,
    required int loggedTargetKcal,
  }) = _WeeklyReport;

  factory WeeklyReport.fromJson(Map<String, dynamic> json) =>
      _$WeeklyReportFromJson(json);
}
