// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'food.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FoodPortion {

 String get labelEn; String get labelAr; double get grams;
/// Create a copy of FoodPortion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodPortionCopyWith<FoodPortion> get copyWith => _$FoodPortionCopyWithImpl<FoodPortion>(this as FoodPortion, _$identity);

  /// Serializes this FoodPortion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FoodPortion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FoodPortion&&(identical(other.labelEn, _this.labelEn) || other.labelEn == _this.labelEn)&&(identical(other.labelAr, _this.labelAr) || other.labelAr == _this.labelAr)&&(identical(other.grams, _this.grams) || other.grams == _this.grams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FoodPortion;
  return Object.hash(runtimeType,_this.labelEn,_this.labelAr,_this.grams);
}

@override
String toString() {
  final _this = this as FoodPortion;
  return 'FoodPortion(labelEn: ${_this.labelEn}, labelAr: ${_this.labelAr}, grams: ${_this.grams})';
}


}

/// @nodoc
abstract mixin class $FoodPortionCopyWith<$Res>  {
  factory $FoodPortionCopyWith(FoodPortion value, $Res Function(FoodPortion) _then) = _$FoodPortionCopyWithImpl;
@useResult
$Res call({
 String labelEn, String labelAr, double grams
});




}
/// @nodoc
class _$FoodPortionCopyWithImpl<$Res>
    implements $FoodPortionCopyWith<$Res> {
  _$FoodPortionCopyWithImpl(this._self, this._then);

  final FoodPortion _self;
  final $Res Function(FoodPortion) _then;

/// Create a copy of FoodPortion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? labelEn = null,Object? labelAr = null,Object? grams = null,}) {
  return _then(FoodPortion(
labelEn: null == labelEn ? _self.labelEn : labelEn // ignore: cast_nullable_to_non_nullable
as String,labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FoodPortion].
extension FoodPortionPatterns on FoodPortion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FoodPortion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FoodPortion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FoodPortion value)  $default,){
final _that = this;
switch (_that) {
case _FoodPortion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FoodPortion value)?  $default,){
final _that = this;
switch (_that) {
case _FoodPortion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String labelEn,  String labelAr,  double grams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FoodPortion() when $default != null:
return $default(_that.labelEn,_that.labelAr,_that.grams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String labelEn,  String labelAr,  double grams)  $default,) {final _that = this;
switch (_that) {
case _FoodPortion():
return $default(_that.labelEn,_that.labelAr,_that.grams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String labelEn,  String labelAr,  double grams)?  $default,) {final _that = this;
switch (_that) {
case _FoodPortion() when $default != null:
return $default(_that.labelEn,_that.labelAr,_that.grams);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FoodPortion implements FoodPortion {
  const _FoodPortion({required this.labelEn, required this.labelAr, required this.grams});
  factory _FoodPortion.fromJson(Map<String, dynamic> json) => _$FoodPortionFromJson(json);

@override final  String labelEn;
@override final  String labelAr;
@override final  double grams;

/// Create a copy of FoodPortion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodPortionCopyWith<_FoodPortion> get copyWith => __$FoodPortionCopyWithImpl<_FoodPortion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodPortionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FoodPortion&&(identical(other.labelEn, labelEn) || other.labelEn == labelEn)&&(identical(other.labelAr, labelAr) || other.labelAr == labelAr)&&(identical(other.grams, grams) || other.grams == grams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,labelEn,labelAr,grams);
}

@override
String toString() {
    return 'FoodPortion(labelEn: $labelEn, labelAr: $labelAr, grams: $grams)';
}


}

/// @nodoc
abstract mixin class _$FoodPortionCopyWith<$Res> implements $FoodPortionCopyWith<$Res> {
  factory _$FoodPortionCopyWith(_FoodPortion value, $Res Function(_FoodPortion) _then) = __$FoodPortionCopyWithImpl;
@override @useResult
$Res call({
 String labelEn, String labelAr, double grams
});




}
/// @nodoc
class __$FoodPortionCopyWithImpl<$Res>
    implements _$FoodPortionCopyWith<$Res> {
  __$FoodPortionCopyWithImpl(this._self, this._then);

  final _FoodPortion _self;
  final $Res Function(_FoodPortion) _then;

/// Create a copy of FoodPortion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? labelEn = null,Object? labelAr = null,Object? grams = null,}) {
  return _then(_FoodPortion(
labelEn: null == labelEn ? _self.labelEn : labelEn // ignore: cast_nullable_to_non_nullable
as String,labelAr: null == labelAr ? _self.labelAr : labelAr // ignore: cast_nullable_to_non_nullable
as String,grams: null == grams ? _self.grams : grams // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Macros {

 double get kcal; double get proteinG; double get carbsG; double get fatG;
/// Create a copy of Macros
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MacrosCopyWith<Macros> get copyWith => _$MacrosCopyWithImpl<Macros>(this as Macros, _$identity);

  /// Serializes this Macros to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Macros;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Macros&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.proteinG, _this.proteinG) || other.proteinG == _this.proteinG)&&(identical(other.carbsG, _this.carbsG) || other.carbsG == _this.carbsG)&&(identical(other.fatG, _this.fatG) || other.fatG == _this.fatG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Macros;
  return Object.hash(runtimeType,_this.kcal,_this.proteinG,_this.carbsG,_this.fatG);
}

@override
String toString() {
  final _this = this as Macros;
  return 'Macros(kcal: ${_this.kcal}, proteinG: ${_this.proteinG}, carbsG: ${_this.carbsG}, fatG: ${_this.fatG})';
}


}

/// @nodoc
abstract mixin class $MacrosCopyWith<$Res>  {
  factory $MacrosCopyWith(Macros value, $Res Function(Macros) _then) = _$MacrosCopyWithImpl;
@useResult
$Res call({
 double kcal, double proteinG, double carbsG, double fatG
});




}
/// @nodoc
class _$MacrosCopyWithImpl<$Res>
    implements $MacrosCopyWith<$Res> {
  _$MacrosCopyWithImpl(this._self, this._then);

  final Macros _self;
  final $Res Function(Macros) _then;

/// Create a copy of Macros
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,}) {
  return _then(Macros(
kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [Macros].
extension MacrosPatterns on Macros {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Macros value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Macros() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Macros value)  $default,){
final _that = this;
switch (_that) {
case _Macros():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Macros value)?  $default,){
final _that = this;
switch (_that) {
case _Macros() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double kcal,  double proteinG,  double carbsG,  double fatG)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Macros() when $default != null:
return $default(_that.kcal,_that.proteinG,_that.carbsG,_that.fatG);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double kcal,  double proteinG,  double carbsG,  double fatG)  $default,) {final _that = this;
switch (_that) {
case _Macros():
return $default(_that.kcal,_that.proteinG,_that.carbsG,_that.fatG);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double kcal,  double proteinG,  double carbsG,  double fatG)?  $default,) {final _that = this;
switch (_that) {
case _Macros() when $default != null:
return $default(_that.kcal,_that.proteinG,_that.carbsG,_that.fatG);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Macros extends Macros {
  const _Macros({this.kcal = 0, this.proteinG = 0, this.carbsG = 0, this.fatG = 0}): super._();
  factory _Macros.fromJson(Map<String, dynamic> json) => _$MacrosFromJson(json);

@override@JsonKey() final  double kcal;
@override@JsonKey() final  double proteinG;
@override@JsonKey() final  double carbsG;
@override@JsonKey() final  double fatG;

/// Create a copy of Macros
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MacrosCopyWith<_Macros> get copyWith => __$MacrosCopyWithImpl<_Macros>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MacrosToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Macros&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.proteinG, proteinG) || other.proteinG == proteinG)&&(identical(other.carbsG, carbsG) || other.carbsG == carbsG)&&(identical(other.fatG, fatG) || other.fatG == fatG));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kcal,proteinG,carbsG,fatG);
}

@override
String toString() {
    return 'Macros(kcal: $kcal, proteinG: $proteinG, carbsG: $carbsG, fatG: $fatG)';
}


}

/// @nodoc
abstract mixin class _$MacrosCopyWith<$Res> implements $MacrosCopyWith<$Res> {
  factory _$MacrosCopyWith(_Macros value, $Res Function(_Macros) _then) = __$MacrosCopyWithImpl;
@override @useResult
$Res call({
 double kcal, double proteinG, double carbsG, double fatG
});




}
/// @nodoc
class __$MacrosCopyWithImpl<$Res>
    implements _$MacrosCopyWith<$Res> {
  __$MacrosCopyWithImpl(this._self, this._then);

  final _Macros _self;
  final $Res Function(_Macros) _then;

/// Create a copy of Macros
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,}) {
  return _then(_Macros(
kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$Food {

 int get id; String get baseFoodId; String get nameEn; String get nameAr; String get category; String get state;@JsonKey(name: 'kcal_per_100g') double get kcalPer100g; double get proteinG; double get carbsG; double get fatG; List<FoodPortion> get commonPortions;
/// Create a copy of Food
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FoodCopyWith<Food> get copyWith => _$FoodCopyWithImpl<Food>(this as Food, _$identity);

  /// Serializes this Food to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Food;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Food&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.baseFoodId, _this.baseFoodId) || other.baseFoodId == _this.baseFoodId)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.kcalPer100g, _this.kcalPer100g) || other.kcalPer100g == _this.kcalPer100g)&&(identical(other.proteinG, _this.proteinG) || other.proteinG == _this.proteinG)&&(identical(other.carbsG, _this.carbsG) || other.carbsG == _this.carbsG)&&(identical(other.fatG, _this.fatG) || other.fatG == _this.fatG)&&const DeepCollectionEquality().equals(other.commonPortions, _this.commonPortions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Food;
  return Object.hash(runtimeType,_this.id,_this.baseFoodId,_this.nameEn,_this.nameAr,_this.category,_this.state,_this.kcalPer100g,_this.proteinG,_this.carbsG,_this.fatG,const DeepCollectionEquality().hash(_this.commonPortions));
}

@override
String toString() {
  final _this = this as Food;
  return 'Food(id: ${_this.id}, baseFoodId: ${_this.baseFoodId}, nameEn: ${_this.nameEn}, nameAr: ${_this.nameAr}, category: ${_this.category}, state: ${_this.state}, kcalPer100g: ${_this.kcalPer100g}, proteinG: ${_this.proteinG}, carbsG: ${_this.carbsG}, fatG: ${_this.fatG}, commonPortions: ${_this.commonPortions})';
}


}

/// @nodoc
abstract mixin class $FoodCopyWith<$Res>  {
  factory $FoodCopyWith(Food value, $Res Function(Food) _then) = _$FoodCopyWithImpl;
@useResult
$Res call({
 int id, String baseFoodId, String nameEn, String nameAr, String category, String state,@JsonKey(name: 'kcal_per_100g') double kcalPer100g, double proteinG, double carbsG, double fatG, List<FoodPortion> commonPortions
});




}
/// @nodoc
class _$FoodCopyWithImpl<$Res>
    implements $FoodCopyWith<$Res> {
  _$FoodCopyWithImpl(this._self, this._then);

  final Food _self;
  final $Res Function(Food) _then;

/// Create a copy of Food
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? baseFoodId = null,Object? nameEn = null,Object? nameAr = null,Object? category = null,Object? state = null,Object? kcalPer100g = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? commonPortions = null,}) {
  return _then(Food(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,baseFoodId: null == baseFoodId ? _self.baseFoodId : baseFoodId // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,kcalPer100g: null == kcalPer100g ? _self.kcalPer100g : kcalPer100g // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,commonPortions: null == commonPortions ? _self.commonPortions : commonPortions // ignore: cast_nullable_to_non_nullable
as List<FoodPortion>,
  ));
}

}


/// Adds pattern-matching-related methods to [Food].
extension FoodPatterns on Food {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Food value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Food() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Food value)  $default,){
final _that = this;
switch (_that) {
case _Food():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Food value)?  $default,){
final _that = this;
switch (_that) {
case _Food() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String baseFoodId,  String nameEn,  String nameAr,  String category,  String state, @JsonKey(name: 'kcal_per_100g')  double kcalPer100g,  double proteinG,  double carbsG,  double fatG,  List<FoodPortion> commonPortions)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Food() when $default != null:
return $default(_that.id,_that.baseFoodId,_that.nameEn,_that.nameAr,_that.category,_that.state,_that.kcalPer100g,_that.proteinG,_that.carbsG,_that.fatG,_that.commonPortions);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String baseFoodId,  String nameEn,  String nameAr,  String category,  String state, @JsonKey(name: 'kcal_per_100g')  double kcalPer100g,  double proteinG,  double carbsG,  double fatG,  List<FoodPortion> commonPortions)  $default,) {final _that = this;
switch (_that) {
case _Food():
return $default(_that.id,_that.baseFoodId,_that.nameEn,_that.nameAr,_that.category,_that.state,_that.kcalPer100g,_that.proteinG,_that.carbsG,_that.fatG,_that.commonPortions);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String baseFoodId,  String nameEn,  String nameAr,  String category,  String state, @JsonKey(name: 'kcal_per_100g')  double kcalPer100g,  double proteinG,  double carbsG,  double fatG,  List<FoodPortion> commonPortions)?  $default,) {final _that = this;
switch (_that) {
case _Food() when $default != null:
return $default(_that.id,_that.baseFoodId,_that.nameEn,_that.nameAr,_that.category,_that.state,_that.kcalPer100g,_that.proteinG,_that.carbsG,_that.fatG,_that.commonPortions);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Food extends Food {
  const _Food({required this.id, required this.baseFoodId, required this.nameEn, required this.nameAr, required this.category, required this.state, @JsonKey(name: 'kcal_per_100g') required this.kcalPer100g, required this.proteinG, required this.carbsG, required this.fatG,  List<FoodPortion> commonPortions = const []}): _commonPortions = commonPortions,super._();
  factory _Food.fromJson(Map<String, dynamic> json) => _$FoodFromJson(json);

@override final  int id;
@override final  String baseFoodId;
@override final  String nameEn;
@override final  String nameAr;
@override final  String category;
@override final  String state;
@override@JsonKey(name: 'kcal_per_100g') final  double kcalPer100g;
@override final  double proteinG;
@override final  double carbsG;
@override final  double fatG;
 final  List<FoodPortion> _commonPortions;
@override@JsonKey() List<FoodPortion> get commonPortions {
  if (_commonPortions is EqualUnmodifiableListView) return _commonPortions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commonPortions);
}


/// Create a copy of Food
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FoodCopyWith<_Food> get copyWith => __$FoodCopyWithImpl<_Food>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FoodToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Food&&(identical(other.id, id) || other.id == id)&&(identical(other.baseFoodId, baseFoodId) || other.baseFoodId == baseFoodId)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.category, category) || other.category == category)&&(identical(other.state, state) || other.state == state)&&(identical(other.kcalPer100g, kcalPer100g) || other.kcalPer100g == kcalPer100g)&&(identical(other.proteinG, proteinG) || other.proteinG == proteinG)&&(identical(other.carbsG, carbsG) || other.carbsG == carbsG)&&(identical(other.fatG, fatG) || other.fatG == fatG)&&const DeepCollectionEquality().equals(other.commonPortions, _commonPortions));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,baseFoodId,nameEn,nameAr,category,state,kcalPer100g,proteinG,carbsG,fatG,const DeepCollectionEquality().hash(_commonPortions));
}

@override
String toString() {
    return 'Food(id: $id, baseFoodId: $baseFoodId, nameEn: $nameEn, nameAr: $nameAr, category: $category, state: $state, kcalPer100g: $kcalPer100g, proteinG: $proteinG, carbsG: $carbsG, fatG: $fatG, commonPortions: $commonPortions)';
}


}

/// @nodoc
abstract mixin class _$FoodCopyWith<$Res> implements $FoodCopyWith<$Res> {
  factory _$FoodCopyWith(_Food value, $Res Function(_Food) _then) = __$FoodCopyWithImpl;
@override @useResult
$Res call({
 int id, String baseFoodId, String nameEn, String nameAr, String category, String state,@JsonKey(name: 'kcal_per_100g') double kcalPer100g, double proteinG, double carbsG, double fatG, List<FoodPortion> commonPortions
});




}
/// @nodoc
class __$FoodCopyWithImpl<$Res>
    implements _$FoodCopyWith<$Res> {
  __$FoodCopyWithImpl(this._self, this._then);

  final _Food _self;
  final $Res Function(_Food) _then;

/// Create a copy of Food
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? baseFoodId = null,Object? nameEn = null,Object? nameAr = null,Object? category = null,Object? state = null,Object? kcalPer100g = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? commonPortions = null,}) {
  return _then(_Food(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,baseFoodId: null == baseFoodId ? _self.baseFoodId : baseFoodId // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as String,kcalPer100g: null == kcalPer100g ? _self.kcalPer100g : kcalPer100g // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,commonPortions: null == commonPortions ? _self._commonPortions : commonPortions // ignore: cast_nullable_to_non_nullable
as List<FoodPortion>,
  ));
}


}

// dart format on
