// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'day.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Target _$TargetFromJson(Map<String, dynamic> json) => _Target(
  kcal: (json['kcal'] as num).toInt(),
  baseKcal: (json['base_kcal'] as num).toInt(),
  kcalAdjustment: (json['kcal_adjustment'] as num).toInt(),
  proteinG: (json['protein_g'] as num).toInt(),
  carbsG: (json['carbs_g'] as num).toInt(),
  fatG: (json['fat_g'] as num).toInt(),
  waterMl: (json['water_ml'] as num).toInt(),
  tdee: (json['tdee'] as num).toInt(),
);

Map<String, dynamic> _$TargetToJson(_Target instance) => <String, dynamic>{
  'kcal': instance.kcal,
  'base_kcal': instance.baseKcal,
  'kcal_adjustment': instance.kcalAdjustment,
  'protein_g': instance.proteinG,
  'carbs_g': instance.carbsG,
  'fat_g': instance.fatG,
  'water_ml': instance.waterMl,
  'tdee': instance.tdee,
};

_LogEntry _$LogEntryFromJson(Map<String, dynamic> json) => _LogEntry(
  id: (json['id'] as num?)?.toInt(),
  foodItemId: (json['food_item_id'] as num?)?.toInt(),
  nameEn: json['name_en'] as String?,
  nameAr: json['name_ar'] as String?,
  weightGrams: (json['weight_grams'] as num).toDouble(),
  mealType: json['meal_type'] as String,
  kcal: (json['kcal'] as num).toDouble(),
  proteinG: (json['protein_g'] as num).toDouble(),
  carbsG: (json['carbs_g'] as num).toDouble(),
  fatG: (json['fat_g'] as num).toDouble(),
  clientUuid: json['client_uuid'] as String,
  planMealId: (json['plan_meal_id'] as num?)?.toInt(),
  pending: json['pending'] as bool? ?? false,
);

Map<String, dynamic> _$LogEntryToJson(_LogEntry instance) => <String, dynamic>{
  'id': instance.id,
  'food_item_id': instance.foodItemId,
  'name_en': instance.nameEn,
  'name_ar': instance.nameAr,
  'weight_grams': instance.weightGrams,
  'meal_type': instance.mealType,
  'kcal': instance.kcal,
  'protein_g': instance.proteinG,
  'carbs_g': instance.carbsG,
  'fat_g': instance.fatG,
  'client_uuid': instance.clientUuid,
  'plan_meal_id': instance.planMealId,
  'pending': instance.pending,
};

_DayDashboard _$DayDashboardFromJson(Map<String, dynamic> json) =>
    _DayDashboard(
      date: json['date'] as String,
      target: Target.fromJson(json['target'] as Map<String, dynamic>),
      consumed: Macros.fromJson(json['consumed'] as Map<String, dynamic>),
      logs: (json['logs'] as List<dynamic>)
          .map((e) => LogEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      waterMl: (json['water_ml'] as num).toInt(),
      plan: MealPlanView.fromJson(json['plan'] as Map<String, dynamic>),
      closure: json['closure'] == null
          ? null
          : DayClosure.fromJson(json['closure'] as Map<String, dynamic>),
      pendingAdjustment: json['pending_adjustment'] == null
          ? null
          : Adjustment.fromJson(
              json['pending_adjustment'] as Map<String, dynamic>,
            ),
      stale: json['stale'] as bool? ?? false,
    );

Map<String, dynamic> _$DayDashboardToJson(_DayDashboard instance) =>
    <String, dynamic>{
      'date': instance.date,
      'target': instance.target.toJson(),
      'consumed': instance.consumed.toJson(),
      'logs': instance.logs.map((e) => e.toJson()).toList(),
      'water_ml': instance.waterMl,
      'plan': instance.plan.toJson(),
      'closure': instance.closure?.toJson(),
      'pending_adjustment': instance.pendingAdjustment?.toJson(),
      'stale': instance.stale,
    };
