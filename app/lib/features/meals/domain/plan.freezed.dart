// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlanItem {

 int get id; Food get food; double get weightGrams; double get baseWeightGrams; bool get logged; double get kcal; double get proteinG; double get carbsG; double get fatG;
/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanItemCopyWith<PlanItem> get copyWith => _$PlanItemCopyWithImpl<PlanItem>(this as PlanItem, _$identity);

  /// Serializes this PlanItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlanItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.food, _this.food) || other.food == _this.food)&&(identical(other.weightGrams, _this.weightGrams) || other.weightGrams == _this.weightGrams)&&(identical(other.baseWeightGrams, _this.baseWeightGrams) || other.baseWeightGrams == _this.baseWeightGrams)&&(identical(other.logged, _this.logged) || other.logged == _this.logged)&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.proteinG, _this.proteinG) || other.proteinG == _this.proteinG)&&(identical(other.carbsG, _this.carbsG) || other.carbsG == _this.carbsG)&&(identical(other.fatG, _this.fatG) || other.fatG == _this.fatG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlanItem;
  return Object.hash(runtimeType,_this.id,_this.food,_this.weightGrams,_this.baseWeightGrams,_this.logged,_this.kcal,_this.proteinG,_this.carbsG,_this.fatG);
}

@override
String toString() {
  final _this = this as PlanItem;
  return 'PlanItem(id: ${_this.id}, food: ${_this.food}, weightGrams: ${_this.weightGrams}, baseWeightGrams: ${_this.baseWeightGrams}, logged: ${_this.logged}, kcal: ${_this.kcal}, proteinG: ${_this.proteinG}, carbsG: ${_this.carbsG}, fatG: ${_this.fatG})';
}


}

/// @nodoc
abstract mixin class $PlanItemCopyWith<$Res>  {
  factory $PlanItemCopyWith(PlanItem value, $Res Function(PlanItem) _then) = _$PlanItemCopyWithImpl;
@useResult
$Res call({
 int id, Food food, double weightGrams, double baseWeightGrams, bool logged, double kcal, double proteinG, double carbsG, double fatG
});


$FoodCopyWith<$Res> get food;

}
/// @nodoc
class _$PlanItemCopyWithImpl<$Res>
    implements $PlanItemCopyWith<$Res> {
  _$PlanItemCopyWithImpl(this._self, this._then);

  final PlanItem _self;
  final $Res Function(PlanItem) _then;

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? food = null,Object? weightGrams = null,Object? baseWeightGrams = null,Object? logged = null,Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,}) {
  return _then(PlanItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,food: null == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as Food,weightGrams: null == weightGrams ? _self.weightGrams : weightGrams // ignore: cast_nullable_to_non_nullable
as double,baseWeightGrams: null == baseWeightGrams ? _self.baseWeightGrams : baseWeightGrams // ignore: cast_nullable_to_non_nullable
as double,logged: null == logged ? _self.logged : logged // ignore: cast_nullable_to_non_nullable
as bool,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodCopyWith<$Res> get food {
  
  return $FoodCopyWith<$Res>(_self.food, (value) {
    return _then(_self.copyWith(food: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlanItem].
extension PlanItemPatterns on PlanItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanItem value)  $default,){
final _that = this;
switch (_that) {
case _PlanItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanItem value)?  $default,){
final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  Food food,  double weightGrams,  double baseWeightGrams,  bool logged,  double kcal,  double proteinG,  double carbsG,  double fatG)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
return $default(_that.id,_that.food,_that.weightGrams,_that.baseWeightGrams,_that.logged,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  Food food,  double weightGrams,  double baseWeightGrams,  bool logged,  double kcal,  double proteinG,  double carbsG,  double fatG)  $default,) {final _that = this;
switch (_that) {
case _PlanItem():
return $default(_that.id,_that.food,_that.weightGrams,_that.baseWeightGrams,_that.logged,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  Food food,  double weightGrams,  double baseWeightGrams,  bool logged,  double kcal,  double proteinG,  double carbsG,  double fatG)?  $default,) {final _that = this;
switch (_that) {
case _PlanItem() when $default != null:
return $default(_that.id,_that.food,_that.weightGrams,_that.baseWeightGrams,_that.logged,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanItem implements PlanItem {
  const _PlanItem({required this.id, required this.food, required this.weightGrams, required this.baseWeightGrams, required this.logged, required this.kcal, required this.proteinG, required this.carbsG, required this.fatG});
  factory _PlanItem.fromJson(Map<String, dynamic> json) => _$PlanItemFromJson(json);

@override final  int id;
@override final  Food food;
@override final  double weightGrams;
@override final  double baseWeightGrams;
@override final  bool logged;
@override final  double kcal;
@override final  double proteinG;
@override final  double carbsG;
@override final  double fatG;

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanItemCopyWith<_PlanItem> get copyWith => __$PlanItemCopyWithImpl<_PlanItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanItem&&(identical(other.id, id) || other.id == id)&&(identical(other.food, food) || other.food == food)&&(identical(other.weightGrams, weightGrams) || other.weightGrams == weightGrams)&&(identical(other.baseWeightGrams, baseWeightGrams) || other.baseWeightGrams == baseWeightGrams)&&(identical(other.logged, logged) || other.logged == logged)&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.proteinG, proteinG) || other.proteinG == proteinG)&&(identical(other.carbsG, carbsG) || other.carbsG == carbsG)&&(identical(other.fatG, fatG) || other.fatG == fatG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,food,weightGrams,baseWeightGrams,logged,kcal,proteinG,carbsG,fatG);
}

@override
String toString() {
    return 'PlanItem(id: $id, food: $food, weightGrams: $weightGrams, baseWeightGrams: $baseWeightGrams, logged: $logged, kcal: $kcal, proteinG: $proteinG, carbsG: $carbsG, fatG: $fatG)';
}


}

/// @nodoc
abstract mixin class _$PlanItemCopyWith<$Res> implements $PlanItemCopyWith<$Res> {
  factory _$PlanItemCopyWith(_PlanItem value, $Res Function(_PlanItem) _then) = __$PlanItemCopyWithImpl;
@override @useResult
$Res call({
 int id, Food food, double weightGrams, double baseWeightGrams, bool logged, double kcal, double proteinG, double carbsG, double fatG
});


@override $FoodCopyWith<$Res> get food;

}
/// @nodoc
class __$PlanItemCopyWithImpl<$Res>
    implements _$PlanItemCopyWith<$Res> {
  __$PlanItemCopyWithImpl(this._self, this._then);

  final _PlanItem _self;
  final $Res Function(_PlanItem) _then;

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? food = null,Object? weightGrams = null,Object? baseWeightGrams = null,Object? logged = null,Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,}) {
  return _then(_PlanItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,food: null == food ? _self.food : food // ignore: cast_nullable_to_non_nullable
as Food,weightGrams: null == weightGrams ? _self.weightGrams : weightGrams // ignore: cast_nullable_to_non_nullable
as double,baseWeightGrams: null == baseWeightGrams ? _self.baseWeightGrams : baseWeightGrams // ignore: cast_nullable_to_non_nullable
as double,logged: null == logged ? _self.logged : logged // ignore: cast_nullable_to_non_nullable
as bool,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of PlanItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FoodCopyWith<$Res> get food {
  
  return $FoodCopyWith<$Res>(_self.food, (value) {
    return _then(_self.copyWith(food: value));
  });
}
}


/// @nodoc
mixin _$PlanMeal {

 int? get id; int get slotIndex; String get mealType; List<PlanItem> get items; Macros get totals;
/// Create a copy of PlanMeal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlanMealCopyWith<PlanMeal> get copyWith => _$PlanMealCopyWithImpl<PlanMeal>(this as PlanMeal, _$identity);

  /// Serializes this PlanMeal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlanMeal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlanMeal&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.slotIndex, _this.slotIndex) || other.slotIndex == _this.slotIndex)&&(identical(other.mealType, _this.mealType) || other.mealType == _this.mealType)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.totals, _this.totals) || other.totals == _this.totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlanMeal;
  return Object.hash(runtimeType,_this.id,_this.slotIndex,_this.mealType,const DeepCollectionEquality().hash(_this.items),_this.totals);
}

@override
String toString() {
  final _this = this as PlanMeal;
  return 'PlanMeal(id: ${_this.id}, slotIndex: ${_this.slotIndex}, mealType: ${_this.mealType}, items: ${_this.items}, totals: ${_this.totals})';
}


}

/// @nodoc
abstract mixin class $PlanMealCopyWith<$Res>  {
  factory $PlanMealCopyWith(PlanMeal value, $Res Function(PlanMeal) _then) = _$PlanMealCopyWithImpl;
@useResult
$Res call({
 int? id, int slotIndex, String mealType, List<PlanItem> items, Macros totals
});


$MacrosCopyWith<$Res> get totals;

}
/// @nodoc
class _$PlanMealCopyWithImpl<$Res>
    implements $PlanMealCopyWith<$Res> {
  _$PlanMealCopyWithImpl(this._self, this._then);

  final PlanMeal _self;
  final $Res Function(PlanMeal) _then;

/// Create a copy of PlanMeal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? slotIndex = null,Object? mealType = null,Object? items = null,Object? totals = null,}) {
  return _then(PlanMeal(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,slotIndex: null == slotIndex ? _self.slotIndex : slotIndex // ignore: cast_nullable_to_non_nullable
as int,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<PlanItem>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Macros,
  ));
}
/// Create a copy of PlanMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get totals {
  
  return $MacrosCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [PlanMeal].
extension PlanMealPatterns on PlanMeal {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlanMeal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlanMeal() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlanMeal value)  $default,){
final _that = this;
switch (_that) {
case _PlanMeal():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlanMeal value)?  $default,){
final _that = this;
switch (_that) {
case _PlanMeal() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int slotIndex,  String mealType,  List<PlanItem> items,  Macros totals)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlanMeal() when $default != null:
return $default(_that.id,_that.slotIndex,_that.mealType,_that.items,_that.totals);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int slotIndex,  String mealType,  List<PlanItem> items,  Macros totals)  $default,) {final _that = this;
switch (_that) {
case _PlanMeal():
return $default(_that.id,_that.slotIndex,_that.mealType,_that.items,_that.totals);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int slotIndex,  String mealType,  List<PlanItem> items,  Macros totals)?  $default,) {final _that = this;
switch (_that) {
case _PlanMeal() when $default != null:
return $default(_that.id,_that.slotIndex,_that.mealType,_that.items,_that.totals);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlanMeal implements PlanMeal {
  const _PlanMeal({this.id, required this.slotIndex, required this.mealType, required  List<PlanItem> items, required this.totals}): _items = items;
  factory _PlanMeal.fromJson(Map<String, dynamic> json) => _$PlanMealFromJson(json);

@override final  int? id;
@override final  int slotIndex;
@override final  String mealType;
 final  List<PlanItem> _items;
@override List<PlanItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  Macros totals;

/// Create a copy of PlanMeal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlanMealCopyWith<_PlanMeal> get copyWith => __$PlanMealCopyWithImpl<_PlanMeal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlanMealToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlanMeal&&(identical(other.id, id) || other.id == id)&&(identical(other.slotIndex, slotIndex) || other.slotIndex == slotIndex)&&(identical(other.mealType, mealType) || other.mealType == mealType)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.totals, totals) || other.totals == totals));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,slotIndex,mealType,const DeepCollectionEquality().hash(_items),totals);
}

@override
String toString() {
    return 'PlanMeal(id: $id, slotIndex: $slotIndex, mealType: $mealType, items: $items, totals: $totals)';
}


}

/// @nodoc
abstract mixin class _$PlanMealCopyWith<$Res> implements $PlanMealCopyWith<$Res> {
  factory _$PlanMealCopyWith(_PlanMeal value, $Res Function(_PlanMeal) _then) = __$PlanMealCopyWithImpl;
@override @useResult
$Res call({
 int? id, int slotIndex, String mealType, List<PlanItem> items, Macros totals
});


@override $MacrosCopyWith<$Res> get totals;

}
/// @nodoc
class __$PlanMealCopyWithImpl<$Res>
    implements _$PlanMealCopyWith<$Res> {
  __$PlanMealCopyWithImpl(this._self, this._then);

  final _PlanMeal _self;
  final $Res Function(_PlanMeal) _then;

/// Create a copy of PlanMeal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? slotIndex = null,Object? mealType = null,Object? items = null,Object? totals = null,}) {
  return _then(_PlanMeal(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,slotIndex: null == slotIndex ? _self.slotIndex : slotIndex // ignore: cast_nullable_to_non_nullable
as int,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<PlanItem>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Macros,
  ));
}

/// Create a copy of PlanMeal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get totals {
  
  return $MacrosCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// @nodoc
mixin _$MealPlanView {

 List<PlanMeal> get meals; Macros get totals; bool get isComplete;
/// Create a copy of MealPlanView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MealPlanViewCopyWith<MealPlanView> get copyWith => _$MealPlanViewCopyWithImpl<MealPlanView>(this as MealPlanView, _$identity);

  /// Serializes this MealPlanView to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MealPlanView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MealPlanView&&const DeepCollectionEquality().equals(other.meals, _this.meals)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&(identical(other.isComplete, _this.isComplete) || other.isComplete == _this.isComplete));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MealPlanView;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.meals),_this.totals,_this.isComplete);
}

@override
String toString() {
  final _this = this as MealPlanView;
  return 'MealPlanView(meals: ${_this.meals}, totals: ${_this.totals}, isComplete: ${_this.isComplete})';
}


}

/// @nodoc
abstract mixin class $MealPlanViewCopyWith<$Res>  {
  factory $MealPlanViewCopyWith(MealPlanView value, $Res Function(MealPlanView) _then) = _$MealPlanViewCopyWithImpl;
@useResult
$Res call({
 List<PlanMeal> meals, Macros totals, bool isComplete
});


$MacrosCopyWith<$Res> get totals;

}
/// @nodoc
class _$MealPlanViewCopyWithImpl<$Res>
    implements $MealPlanViewCopyWith<$Res> {
  _$MealPlanViewCopyWithImpl(this._self, this._then);

  final MealPlanView _self;
  final $Res Function(MealPlanView) _then;

/// Create a copy of MealPlanView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? meals = null,Object? totals = null,Object? isComplete = null,}) {
  return _then(MealPlanView(
meals: null == meals ? _self.meals : meals // ignore: cast_nullable_to_non_nullable
as List<PlanMeal>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Macros,isComplete: null == isComplete ? _self.isComplete : isComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of MealPlanView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get totals {
  
  return $MacrosCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}


/// Adds pattern-matching-related methods to [MealPlanView].
extension MealPlanViewPatterns on MealPlanView {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MealPlanView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MealPlanView() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MealPlanView value)  $default,){
final _that = this;
switch (_that) {
case _MealPlanView():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MealPlanView value)?  $default,){
final _that = this;
switch (_that) {
case _MealPlanView() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<PlanMeal> meals,  Macros totals,  bool isComplete)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MealPlanView() when $default != null:
return $default(_that.meals,_that.totals,_that.isComplete);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<PlanMeal> meals,  Macros totals,  bool isComplete)  $default,) {final _that = this;
switch (_that) {
case _MealPlanView():
return $default(_that.meals,_that.totals,_that.isComplete);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<PlanMeal> meals,  Macros totals,  bool isComplete)?  $default,) {final _that = this;
switch (_that) {
case _MealPlanView() when $default != null:
return $default(_that.meals,_that.totals,_that.isComplete);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MealPlanView implements MealPlanView {
  const _MealPlanView({required  List<PlanMeal> meals, required this.totals, required this.isComplete}): _meals = meals;
  factory _MealPlanView.fromJson(Map<String, dynamic> json) => _$MealPlanViewFromJson(json);

 final  List<PlanMeal> _meals;
@override List<PlanMeal> get meals {
  if (_meals is EqualUnmodifiableListView) return _meals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_meals);
}

@override final  Macros totals;
@override final  bool isComplete;

/// Create a copy of MealPlanView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MealPlanViewCopyWith<_MealPlanView> get copyWith => __$MealPlanViewCopyWithImpl<_MealPlanView>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MealPlanViewToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MealPlanView&&const DeepCollectionEquality().equals(other.meals, _meals)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.isComplete, isComplete) || other.isComplete == isComplete));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_meals),totals,isComplete);
}

@override
String toString() {
    return 'MealPlanView(meals: $meals, totals: $totals, isComplete: $isComplete)';
}


}

/// @nodoc
abstract mixin class _$MealPlanViewCopyWith<$Res> implements $MealPlanViewCopyWith<$Res> {
  factory _$MealPlanViewCopyWith(_MealPlanView value, $Res Function(_MealPlanView) _then) = __$MealPlanViewCopyWithImpl;
@override @useResult
$Res call({
 List<PlanMeal> meals, Macros totals, bool isComplete
});


@override $MacrosCopyWith<$Res> get totals;

}
/// @nodoc
class __$MealPlanViewCopyWithImpl<$Res>
    implements _$MealPlanViewCopyWith<$Res> {
  __$MealPlanViewCopyWithImpl(this._self, this._then);

  final _MealPlanView _self;
  final $Res Function(_MealPlanView) _then;

/// Create a copy of MealPlanView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? meals = null,Object? totals = null,Object? isComplete = null,}) {
  return _then(_MealPlanView(
meals: null == meals ? _self._meals : meals // ignore: cast_nullable_to_non_nullable
as List<PlanMeal>,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Macros,isComplete: null == isComplete ? _self.isComplete : isComplete // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of MealPlanView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get totals {
  
  return $MacrosCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}
}

// dart format on
