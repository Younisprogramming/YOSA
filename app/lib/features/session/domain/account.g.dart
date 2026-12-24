// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Account _$AccountFromJson(Map<String, dynamic> json) => _Account(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  isGuest: json['is_guest'] as bool,
  locale: json['locale'] as String,
  digitStyle: json['digit_style'] as String,
  hasProfile: json['has_profile'] as bool,
  entitlements:
      (json['entitlements'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$AccountToJson(_Account instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'is_guest': instance.isGuest,
  'locale': instance.locale,
  'digit_style': instance.digitStyle,
  'has_profile': instance.hasProfile,
  'entitlements': instance.entitlements,
};

_Profile _$ProfileFromJson(Map<String, dynamic> json) => _Profile(
  gender: json['gender'] as String,
  birthDate: json['birth_date'] as String,
  weightKg: (json['weight_kg'] as num).toDouble(),
  heightCm: (json['height_cm'] as num).toDouble(),
  activityLevel: json['activity_level'] as String,
  goal: json['goal'] as String,
  mealsPerDay: (json['meals_per_day'] as num).toInt(),
);

Map<String, dynamic> _$ProfileToJson(_Profile instance) => <String, dynamic>{
  'gender': instance.gender,
  'birth_date': instance.birthDate,
  'weight_kg': instance.weightKg,
  'height_cm': instance.heightCm,
  'activity_level': instance.activityLevel,
  'goal': instance.goal,
  'meals_per_day': instance.mealsPerDay,
};
