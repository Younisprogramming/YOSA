import 'package:freezed_annotation/freezed_annotation.dart';

import '../../food_catalog/domain/food.dart';

part 'plan.freezed.dart';
part 'plan.g.dart';

@freezed
abstract class PlanItem with _$PlanItem {
  const factory PlanItem({
    required int id,
    required Food food,
    required double weightGrams,
    required double baseWeightGrams,
    required bool logged,
    required double kcal,
    required double proteinG,
    required double carbsG,
    required double fatG,
  }) = _PlanItem;

  factory PlanItem.fromJson(Map<String, dynamic> json) =>
      _$PlanItemFromJson(json);
}

@freezed
abstract class PlanMeal with _$PlanMeal {
  const factory PlanMeal({
    int? id,
    required int slotIndex,
    required String mealType,
    required List<PlanItem> items,
    required Macros totals,
  }) = _PlanMeal;

  factory PlanMeal.fromJson(Map<String, dynamic> json) =>
      _$PlanMealFromJson(json);
}

@freezed
abstract class MealPlanView with _$MealPlanView {
  const factory MealPlanView({
    required List<PlanMeal> meals,
    required Macros totals,
    required bool isComplete,
  }) = _MealPlanView;

  factory MealPlanView.fromJson(Map<String, dynamic> json) =>
      _$MealPlanViewFromJson(json);
}
