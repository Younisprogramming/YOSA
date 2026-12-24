// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'adjustment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AdjustmentChange _$AdjustmentChangeFromJson(Map<String, dynamic> json) =>
    _AdjustmentChange(
      planMealItemId: (json['plan_meal_item_id'] as num).toInt(),
      mealType: json['meal_type'] as String,
      nameEn: json['name_en'] as String,
      nameAr: json['name_ar'] as String,
      unitGrams: (json['unit_grams'] as num?)?.toDouble(),
      oldGrams: (json['old_grams'] as num).toDouble(),
      newGrams: (json['new_grams'] as num).toDouble(),
      deltaKcal: (json['delta_kcal'] as num).toDouble(),
    );

Map<String, dynamic> _$AdjustmentChangeToJson(_AdjustmentChange instance) =>
    <String, dynamic>{
      'plan_meal_item_id': instance.planMealItemId,
      'meal_type': instance.mealType,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'unit_grams': instance.unitGrams,
      'old_grams': instance.oldGrams,
      'new_grams': instance.newGrams,
      'delta_kcal': instance.deltaKcal,
    };

_AdjustmentDay _$AdjustmentDayFromJson(Map<String, dynamic> json) =>
    _AdjustmentDay(
      date: json['date'] as String,
      kcalDelta: (json['kcal_delta'] as num).toInt(),
      changes: (json['changes'] as List<dynamic>)
          .map((e) => AdjustmentChange.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$AdjustmentDayToJson(_AdjustmentDay instance) =>
    <String, dynamic>{
      'date': instance.date,
      'kcal_delta': instance.kcalDelta,
      'changes': instance.changes.map((e) => e.toJson()).toList(),
    };

_Adjustment _$AdjustmentFromJson(Map<String, dynamic> json) => _Adjustment(
  id: (json['id'] as num?)?.toInt(),
  sourceDate: json['source_date'] as String?,
  status: json['status'] as String,
  balanceKcal: (json['balance_kcal'] as num).toInt(),
  forgivenKcal: (json['forgiven_kcal'] as num).toInt(),
  days: (json['days'] as List<dynamic>)
      .map((e) => AdjustmentDay.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$AdjustmentToJson(_Adjustment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'source_date': instance.sourceDate,
      'status': instance.status,
      'balance_kcal': instance.balanceKcal,
      'forgiven_kcal': instance.forgivenKcal,
      'days': instance.days.map((e) => e.toJson()).toList(),
    };

_DayClosure _$DayClosureFromJson(Map<String, dynamic> json) => _DayClosure(
  logDate: json['log_date'] as String,
  targetKcal: (json['target_kcal'] as num).toInt(),
  consumedKcal: (json['consumed_kcal'] as num).toInt(),
  deltaKcal: (json['delta_kcal'] as num).toInt(),
);

Map<String, dynamic> _$DayClosureToJson(_DayClosure instance) =>
    <String, dynamic>{
      'log_date': instance.logDate,
      'target_kcal': instance.targetKcal,
      'consumed_kcal': instance.consumedKcal,
      'delta_kcal': instance.deltaKcal,
    };

_CloseResult _$CloseResultFromJson(Map<String, dynamic> json) => _CloseResult(
  closure: DayClosure.fromJson(json['closure'] as Map<String, dynamic>),
  proposal: json['proposal'] == null
      ? null
      : Adjustment.fromJson(json['proposal'] as Map<String, dynamic>),
  forgivenKcal: (json['forgiven_kcal'] as num).toInt(),
);

Map<String, dynamic> _$CloseResultToJson(_CloseResult instance) =>
    <String, dynamic>{
      'closure': instance.closure.toJson(),
      'proposal': instance.proposal?.toJson(),
      'forgiven_kcal': instance.forgivenKcal,
    };
