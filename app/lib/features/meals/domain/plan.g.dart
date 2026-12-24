// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PlanItem _$PlanItemFromJson(Map<String, dynamic> json) => _PlanItem(
  id: (json['id'] as num).toInt(),
  food: Food.fromJson(json['food'] as Map<String, dynamic>),
  weightGrams: (json['weight_grams'] as num).toDouble(),
  baseWeightGrams: (json['base_weight_grams'] as num).toDouble(),
  logged: json['logged'] as bool,
  kcal: (json['kcal'] as num).toDouble(),
  proteinG: (json['protein_g'] as num).toDouble(),
  carbsG: (json['carbs_g'] as num).toDouble(),
  fatG: (json['fat_g'] as num).toDouble(),
);

Map<String, dynamic> _$PlanItemToJson(_PlanItem instance) => <String, dynamic>{
  'id': instance.id,
  'food': instance.food.toJson(),
  'weight_grams': instance.weightGrams,
  'base_weight_grams': instance.baseWeightGrams,
  'logged': instance.logged,
  'kcal': instance.kcal,
  'protein_g': instance.proteinG,
  'carbs_g': instance.carbsG,
  'fat_g': instance.fatG,
};

_PlanMeal _$PlanMealFromJson(Map<String, dynamic> json) => _PlanMeal(
  id: (json['id'] as num?)?.toInt(),
  slotIndex: (json['slot_index'] as num).toInt(),
  mealType: json['meal_type'] as String,
  items: (json['items'] as List<dynamic>)
      .map((e) => PlanItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  totals: Macros.fromJson(json['totals'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PlanMealToJson(_PlanMeal instance) => <String, dynamic>{
  'id': instance.id,
  'slot_index': instance.slotIndex,
  'meal_type': instance.mealType,
  'items': instance.items.map((e) => e.toJson()).toList(),
  'totals': instance.totals.toJson(),
};

_MealPlanView _$MealPlanViewFromJson(Map<String, dynamic> json) =>
    _MealPlanView(
      meals: (json['meals'] as List<dynamic>)
          .map((e) => PlanMeal.fromJson(e as Map<String, dynamic>))
          .toList(),
      totals: Macros.fromJson(json['totals'] as Map<String, dynamic>),
      isComplete: json['is_complete'] as bool,
    );

Map<String, dynamic> _$MealPlanViewToJson(_MealPlanView instance) =>
    <String, dynamic>{
      'meals': instance.meals.map((e) => e.toJson()).toList(),
      'totals': instance.totals.toJson(),
      'is_complete': instance.isComplete,
    };
