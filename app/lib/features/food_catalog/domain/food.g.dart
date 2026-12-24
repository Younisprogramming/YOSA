// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'food.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FoodPortion _$FoodPortionFromJson(Map<String, dynamic> json) => _FoodPortion(
  labelEn: json['label_en'] as String,
  labelAr: json['label_ar'] as String,
  grams: (json['grams'] as num).toDouble(),
);

Map<String, dynamic> _$FoodPortionToJson(_FoodPortion instance) =>
    <String, dynamic>{
      'label_en': instance.labelEn,
      'label_ar': instance.labelAr,
      'grams': instance.grams,
    };

_Macros _$MacrosFromJson(Map<String, dynamic> json) => _Macros(
  kcal: (json['kcal'] as num?)?.toDouble() ?? 0,
  proteinG: (json['protein_g'] as num?)?.toDouble() ?? 0,
  carbsG: (json['carbs_g'] as num?)?.toDouble() ?? 0,
  fatG: (json['fat_g'] as num?)?.toDouble() ?? 0,
);

Map<String, dynamic> _$MacrosToJson(_Macros instance) => <String, dynamic>{
  'kcal': instance.kcal,
  'protein_g': instance.proteinG,
  'carbs_g': instance.carbsG,
  'fat_g': instance.fatG,
};

_Food _$FoodFromJson(Map<String, dynamic> json) => _Food(
  id: (json['id'] as num).toInt(),
  baseFoodId: json['base_food_id'] as String,
  nameEn: json['name_en'] as String,
  nameAr: json['name_ar'] as String,
  category: json['category'] as String,
  state: json['state'] as String,
  kcalPer100g: (json['kcal_per_100g'] as num).toDouble(),
  proteinG: (json['protein_g'] as num).toDouble(),
  carbsG: (json['carbs_g'] as num).toDouble(),
  fatG: (json['fat_g'] as num).toDouble(),
  commonPortions:
      (json['common_portions'] as List<dynamic>?)
          ?.map((e) => FoodPortion.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$FoodToJson(_Food instance) => <String, dynamic>{
  'id': instance.id,
  'base_food_id': instance.baseFoodId,
  'name_en': instance.nameEn,
  'name_ar': instance.nameAr,
  'category': instance.category,
  'state': instance.state,
  'kcal_per_100g': instance.kcalPer100g,
  'protein_g': instance.proteinG,
  'carbs_g': instance.carbsG,
  'fat_g': instance.fatG,
  'common_portions': instance.commonPortions.map((e) => e.toJson()).toList(),
};
