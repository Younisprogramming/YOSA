// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReportDay _$ReportDayFromJson(Map<String, dynamic> json) => _ReportDay(
  date: json['date'] as String,
  logged: json['logged'] as bool,
  targetKcal: (json['target_kcal'] as num).toInt(),
  kcal: (json['kcal'] as num).toDouble(),
);

Map<String, dynamic> _$ReportDayToJson(_ReportDay instance) =>
    <String, dynamic>{
      'date': instance.date,
      'logged': instance.logged,
      'target_kcal': instance.targetKcal,
      'kcal': instance.kcal,
    };

_WeeklyReport _$WeeklyReportFromJson(Map<String, dynamic> json) =>
    _WeeklyReport(
      weekStart: json['week_start'] as String,
      weekEnd: json['week_end'] as String,
      days: (json['days'] as List<dynamic>)
          .map((e) => ReportDay.fromJson(e as Map<String, dynamic>))
          .toList(),
      loggedDays: (json['logged_days'] as num).toInt(),
      totals: Macros.fromJson(json['totals'] as Map<String, dynamic>),
      average: Macros.fromJson(json['average'] as Map<String, dynamic>),
      loggedTargetKcal: (json['logged_target_kcal'] as num).toInt(),
    );

Map<String, dynamic> _$WeeklyReportToJson(_WeeklyReport instance) =>
    <String, dynamic>{
      'week_start': instance.weekStart,
      'week_end': instance.weekEnd,
      'days': instance.days.map((e) => e.toJson()).toList(),
      'logged_days': instance.loggedDays,
      'totals': instance.totals.toJson(),
      'average': instance.average.toJson(),
      'logged_target_kcal': instance.loggedTargetKcal,
    };
