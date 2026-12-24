// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'adjustment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AdjustmentChange {

 int get planMealItemId; String get mealType; String get nameEn; String get nameAr; double? get unitGrams; double get oldGrams; double get newGrams; double get deltaKcal;
/// Create a copy of AdjustmentChange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdjustmentChangeCopyWith<AdjustmentChange> get copyWith => _$AdjustmentChangeCopyWithImpl<AdjustmentChange>(this as AdjustmentChange, _$identity);

  /// Serializes this AdjustmentChange to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdjustmentChange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdjustmentChange&&(identical(other.planMealItemId, _this.planMealItemId) || other.planMealItemId == _this.planMealItemId)&&(identical(other.mealType, _this.mealType) || other.mealType == _this.mealType)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.unitGrams, _this.unitGrams) || other.unitGrams == _this.unitGrams)&&(identical(other.oldGrams, _this.oldGrams) || other.oldGrams == _this.oldGrams)&&(identical(other.newGrams, _this.newGrams) || other.newGrams == _this.newGrams)&&(identical(other.deltaKcal, _this.deltaKcal) || other.deltaKcal == _this.deltaKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdjustmentChange;
  return Object.hash(runtimeType,_this.planMealItemId,_this.mealType,_this.nameEn,_this.nameAr,_this.unitGrams,_this.oldGrams,_this.newGrams,_this.deltaKcal);
}

@override
String toString() {
  final _this = this as AdjustmentChange;
  return 'AdjustmentChange(planMealItemId: ${_this.planMealItemId}, mealType: ${_this.mealType}, nameEn: ${_this.nameEn}, nameAr: ${_this.nameAr}, unitGrams: ${_this.unitGrams}, oldGrams: ${_this.oldGrams}, newGrams: ${_this.newGrams}, deltaKcal: ${_this.deltaKcal})';
}


}

/// @nodoc
abstract mixin class $AdjustmentChangeCopyWith<$Res>  {
  factory $AdjustmentChangeCopyWith(AdjustmentChange value, $Res Function(AdjustmentChange) _then) = _$AdjustmentChangeCopyWithImpl;
@useResult
$Res call({
 int planMealItemId, String mealType, String nameEn, String nameAr, double? unitGrams, double oldGrams, double newGrams, double deltaKcal
});




}
/// @nodoc
class _$AdjustmentChangeCopyWithImpl<$Res>
    implements $AdjustmentChangeCopyWith<$Res> {
  _$AdjustmentChangeCopyWithImpl(this._self, this._then);

  final AdjustmentChange _self;
  final $Res Function(AdjustmentChange) _then;

/// Create a copy of AdjustmentChange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? planMealItemId = null,Object? mealType = null,Object? nameEn = null,Object? nameAr = null,Object? unitGrams = freezed,Object? oldGrams = null,Object? newGrams = null,Object? deltaKcal = null,}) {
  return _then(AdjustmentChange(
planMealItemId: null == planMealItemId ? _self.planMealItemId : planMealItemId // ignore: cast_nullable_to_non_nullable
as int,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,unitGrams: freezed == unitGrams ? _self.unitGrams : unitGrams // ignore: cast_nullable_to_non_nullable
as double?,oldGrams: null == oldGrams ? _self.oldGrams : oldGrams // ignore: cast_nullable_to_non_nullable
as double,newGrams: null == newGrams ? _self.newGrams : newGrams // ignore: cast_nullable_to_non_nullable
as double,deltaKcal: null == deltaKcal ? _self.deltaKcal : deltaKcal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AdjustmentChange].
extension AdjustmentChangePatterns on AdjustmentChange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdjustmentChange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdjustmentChange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdjustmentChange value)  $default,){
final _that = this;
switch (_that) {
case _AdjustmentChange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdjustmentChange value)?  $default,){
final _that = this;
switch (_that) {
case _AdjustmentChange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int planMealItemId,  String mealType,  String nameEn,  String nameAr,  double? unitGrams,  double oldGrams,  double newGrams,  double deltaKcal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdjustmentChange() when $default != null:
return $default(_that.planMealItemId,_that.mealType,_that.nameEn,_that.nameAr,_that.unitGrams,_that.oldGrams,_that.newGrams,_that.deltaKcal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int planMealItemId,  String mealType,  String nameEn,  String nameAr,  double? unitGrams,  double oldGrams,  double newGrams,  double deltaKcal)  $default,) {final _that = this;
switch (_that) {
case _AdjustmentChange():
return $default(_that.planMealItemId,_that.mealType,_that.nameEn,_that.nameAr,_that.unitGrams,_that.oldGrams,_that.newGrams,_that.deltaKcal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int planMealItemId,  String mealType,  String nameEn,  String nameAr,  double? unitGrams,  double oldGrams,  double newGrams,  double deltaKcal)?  $default,) {final _that = this;
switch (_that) {
case _AdjustmentChange() when $default != null:
return $default(_that.planMealItemId,_that.mealType,_that.nameEn,_that.nameAr,_that.unitGrams,_that.oldGrams,_that.newGrams,_that.deltaKcal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdjustmentChange implements AdjustmentChange {
  const _AdjustmentChange({required this.planMealItemId, required this.mealType, required this.nameEn, required this.nameAr, this.unitGrams, required this.oldGrams, required this.newGrams, required this.deltaKcal});
  factory _AdjustmentChange.fromJson(Map<String, dynamic> json) => _$AdjustmentChangeFromJson(json);

@override final  int planMealItemId;
@override final  String mealType;
@override final  String nameEn;
@override final  String nameAr;
@override final  double? unitGrams;
@override final  double oldGrams;
@override final  double newGrams;
@override final  double deltaKcal;

/// Create a copy of AdjustmentChange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdjustmentChangeCopyWith<_AdjustmentChange> get copyWith => __$AdjustmentChangeCopyWithImpl<_AdjustmentChange>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdjustmentChangeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdjustmentChange&&(identical(other.planMealItemId, planMealItemId) || other.planMealItemId == planMealItemId)&&(identical(other.mealType, mealType) || other.mealType == mealType)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.unitGrams, unitGrams) || other.unitGrams == unitGrams)&&(identical(other.oldGrams, oldGrams) || other.oldGrams == oldGrams)&&(identical(other.newGrams, newGrams) || other.newGrams == newGrams)&&(identical(other.deltaKcal, deltaKcal) || other.deltaKcal == deltaKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,planMealItemId,mealType,nameEn,nameAr,unitGrams,oldGrams,newGrams,deltaKcal);
}

@override
String toString() {
    return 'AdjustmentChange(planMealItemId: $planMealItemId, mealType: $mealType, nameEn: $nameEn, nameAr: $nameAr, unitGrams: $unitGrams, oldGrams: $oldGrams, newGrams: $newGrams, deltaKcal: $deltaKcal)';
}


}

/// @nodoc
abstract mixin class _$AdjustmentChangeCopyWith<$Res> implements $AdjustmentChangeCopyWith<$Res> {
  factory _$AdjustmentChangeCopyWith(_AdjustmentChange value, $Res Function(_AdjustmentChange) _then) = __$AdjustmentChangeCopyWithImpl;
@override @useResult
$Res call({
 int planMealItemId, String mealType, String nameEn, String nameAr, double? unitGrams, double oldGrams, double newGrams, double deltaKcal
});




}
/// @nodoc
class __$AdjustmentChangeCopyWithImpl<$Res>
    implements _$AdjustmentChangeCopyWith<$Res> {
  __$AdjustmentChangeCopyWithImpl(this._self, this._then);

  final _AdjustmentChange _self;
  final $Res Function(_AdjustmentChange) _then;

/// Create a copy of AdjustmentChange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? planMealItemId = null,Object? mealType = null,Object? nameEn = null,Object? nameAr = null,Object? unitGrams = freezed,Object? oldGrams = null,Object? newGrams = null,Object? deltaKcal = null,}) {
  return _then(_AdjustmentChange(
planMealItemId: null == planMealItemId ? _self.planMealItemId : planMealItemId // ignore: cast_nullable_to_non_nullable
as int,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,nameEn: null == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String,nameAr: null == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String,unitGrams: freezed == unitGrams ? _self.unitGrams : unitGrams // ignore: cast_nullable_to_non_nullable
as double?,oldGrams: null == oldGrams ? _self.oldGrams : oldGrams // ignore: cast_nullable_to_non_nullable
as double,newGrams: null == newGrams ? _self.newGrams : newGrams // ignore: cast_nullable_to_non_nullable
as double,deltaKcal: null == deltaKcal ? _self.deltaKcal : deltaKcal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$AdjustmentDay {

 String get date; int get kcalDelta; List<AdjustmentChange> get changes;
/// Create a copy of AdjustmentDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdjustmentDayCopyWith<AdjustmentDay> get copyWith => _$AdjustmentDayCopyWithImpl<AdjustmentDay>(this as AdjustmentDay, _$identity);

  /// Serializes this AdjustmentDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AdjustmentDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdjustmentDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.kcalDelta, _this.kcalDelta) || other.kcalDelta == _this.kcalDelta)&&const DeepCollectionEquality().equals(other.changes, _this.changes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AdjustmentDay;
  return Object.hash(runtimeType,_this.date,_this.kcalDelta,const DeepCollectionEquality().hash(_this.changes));
}

@override
String toString() {
  final _this = this as AdjustmentDay;
  return 'AdjustmentDay(date: ${_this.date}, kcalDelta: ${_this.kcalDelta}, changes: ${_this.changes})';
}


}

/// @nodoc
abstract mixin class $AdjustmentDayCopyWith<$Res>  {
  factory $AdjustmentDayCopyWith(AdjustmentDay value, $Res Function(AdjustmentDay) _then) = _$AdjustmentDayCopyWithImpl;
@useResult
$Res call({
 String date, int kcalDelta, List<AdjustmentChange> changes
});




}
/// @nodoc
class _$AdjustmentDayCopyWithImpl<$Res>
    implements $AdjustmentDayCopyWith<$Res> {
  _$AdjustmentDayCopyWithImpl(this._self, this._then);

  final AdjustmentDay _self;
  final $Res Function(AdjustmentDay) _then;

/// Create a copy of AdjustmentDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? kcalDelta = null,Object? changes = null,}) {
  return _then(AdjustmentDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,kcalDelta: null == kcalDelta ? _self.kcalDelta : kcalDelta // ignore: cast_nullable_to_non_nullable
as int,changes: null == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as List<AdjustmentChange>,
  ));
}

}


/// Adds pattern-matching-related methods to [AdjustmentDay].
extension AdjustmentDayPatterns on AdjustmentDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdjustmentDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdjustmentDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdjustmentDay value)  $default,){
final _that = this;
switch (_that) {
case _AdjustmentDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdjustmentDay value)?  $default,){
final _that = this;
switch (_that) {
case _AdjustmentDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  int kcalDelta,  List<AdjustmentChange> changes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdjustmentDay() when $default != null:
return $default(_that.date,_that.kcalDelta,_that.changes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  int kcalDelta,  List<AdjustmentChange> changes)  $default,) {final _that = this;
switch (_that) {
case _AdjustmentDay():
return $default(_that.date,_that.kcalDelta,_that.changes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  int kcalDelta,  List<AdjustmentChange> changes)?  $default,) {final _that = this;
switch (_that) {
case _AdjustmentDay() when $default != null:
return $default(_that.date,_that.kcalDelta,_that.changes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AdjustmentDay implements AdjustmentDay {
  const _AdjustmentDay({required this.date, required this.kcalDelta, required  List<AdjustmentChange> changes}): _changes = changes;
  factory _AdjustmentDay.fromJson(Map<String, dynamic> json) => _$AdjustmentDayFromJson(json);

@override final  String date;
@override final  int kcalDelta;
 final  List<AdjustmentChange> _changes;
@override List<AdjustmentChange> get changes {
  if (_changes is EqualUnmodifiableListView) return _changes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_changes);
}


/// Create a copy of AdjustmentDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdjustmentDayCopyWith<_AdjustmentDay> get copyWith => __$AdjustmentDayCopyWithImpl<_AdjustmentDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdjustmentDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdjustmentDay&&(identical(other.date, date) || other.date == date)&&(identical(other.kcalDelta, kcalDelta) || other.kcalDelta == kcalDelta)&&const DeepCollectionEquality().equals(other.changes, _changes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,kcalDelta,const DeepCollectionEquality().hash(_changes));
}

@override
String toString() {
    return 'AdjustmentDay(date: $date, kcalDelta: $kcalDelta, changes: $changes)';
}


}

/// @nodoc
abstract mixin class _$AdjustmentDayCopyWith<$Res> implements $AdjustmentDayCopyWith<$Res> {
  factory _$AdjustmentDayCopyWith(_AdjustmentDay value, $Res Function(_AdjustmentDay) _then) = __$AdjustmentDayCopyWithImpl;
@override @useResult
$Res call({
 String date, int kcalDelta, List<AdjustmentChange> changes
});




}
/// @nodoc
class __$AdjustmentDayCopyWithImpl<$Res>
    implements _$AdjustmentDayCopyWith<$Res> {
  __$AdjustmentDayCopyWithImpl(this._self, this._then);

  final _AdjustmentDay _self;
  final $Res Function(_AdjustmentDay) _then;

/// Create a copy of AdjustmentDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? kcalDelta = null,Object? changes = null,}) {
  return _then(_AdjustmentDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,kcalDelta: null == kcalDelta ? _self.kcalDelta : kcalDelta // ignore: cast_nullable_to_non_nullable
as int,changes: null == changes ? _self._changes : changes // ignore: cast_nullable_to_non_nullable
as List<AdjustmentChange>,
  ));
}


}


/// @nodoc
mixin _$Adjustment {

 int? get id; String? get sourceDate; String get status; int get balanceKcal; int get forgivenKcal; List<AdjustmentDay> get days;
/// Create a copy of Adjustment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdjustmentCopyWith<Adjustment> get copyWith => _$AdjustmentCopyWithImpl<Adjustment>(this as Adjustment, _$identity);

  /// Serializes this Adjustment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Adjustment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Adjustment&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sourceDate, _this.sourceDate) || other.sourceDate == _this.sourceDate)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.balanceKcal, _this.balanceKcal) || other.balanceKcal == _this.balanceKcal)&&(identical(other.forgivenKcal, _this.forgivenKcal) || other.forgivenKcal == _this.forgivenKcal)&&const DeepCollectionEquality().equals(other.days, _this.days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Adjustment;
  return Object.hash(runtimeType,_this.id,_this.sourceDate,_this.status,_this.balanceKcal,_this.forgivenKcal,const DeepCollectionEquality().hash(_this.days));
}

@override
String toString() {
  final _this = this as Adjustment;
  return 'Adjustment(id: ${_this.id}, sourceDate: ${_this.sourceDate}, status: ${_this.status}, balanceKcal: ${_this.balanceKcal}, forgivenKcal: ${_this.forgivenKcal}, days: ${_this.days})';
}


}

/// @nodoc
abstract mixin class $AdjustmentCopyWith<$Res>  {
  factory $AdjustmentCopyWith(Adjustment value, $Res Function(Adjustment) _then) = _$AdjustmentCopyWithImpl;
@useResult
$Res call({
 int? id, String? sourceDate, String status, int balanceKcal, int forgivenKcal, List<AdjustmentDay> days
});




}
/// @nodoc
class _$AdjustmentCopyWithImpl<$Res>
    implements $AdjustmentCopyWith<$Res> {
  _$AdjustmentCopyWithImpl(this._self, this._then);

  final Adjustment _self;
  final $Res Function(Adjustment) _then;

/// Create a copy of Adjustment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? sourceDate = freezed,Object? status = null,Object? balanceKcal = null,Object? forgivenKcal = null,Object? days = null,}) {
  return _then(Adjustment(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,sourceDate: freezed == sourceDate ? _self.sourceDate : sourceDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,balanceKcal: null == balanceKcal ? _self.balanceKcal : balanceKcal // ignore: cast_nullable_to_non_nullable
as int,forgivenKcal: null == forgivenKcal ? _self.forgivenKcal : forgivenKcal // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<AdjustmentDay>,
  ));
}

}


/// Adds pattern-matching-related methods to [Adjustment].
extension AdjustmentPatterns on Adjustment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Adjustment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Adjustment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Adjustment value)  $default,){
final _that = this;
switch (_that) {
case _Adjustment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Adjustment value)?  $default,){
final _that = this;
switch (_that) {
case _Adjustment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String? sourceDate,  String status,  int balanceKcal,  int forgivenKcal,  List<AdjustmentDay> days)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Adjustment() when $default != null:
return $default(_that.id,_that.sourceDate,_that.status,_that.balanceKcal,_that.forgivenKcal,_that.days);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String? sourceDate,  String status,  int balanceKcal,  int forgivenKcal,  List<AdjustmentDay> days)  $default,) {final _that = this;
switch (_that) {
case _Adjustment():
return $default(_that.id,_that.sourceDate,_that.status,_that.balanceKcal,_that.forgivenKcal,_that.days);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String? sourceDate,  String status,  int balanceKcal,  int forgivenKcal,  List<AdjustmentDay> days)?  $default,) {final _that = this;
switch (_that) {
case _Adjustment() when $default != null:
return $default(_that.id,_that.sourceDate,_that.status,_that.balanceKcal,_that.forgivenKcal,_that.days);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Adjustment implements Adjustment {
  const _Adjustment({this.id, this.sourceDate, required this.status, required this.balanceKcal, required this.forgivenKcal, required  List<AdjustmentDay> days}): _days = days;
  factory _Adjustment.fromJson(Map<String, dynamic> json) => _$AdjustmentFromJson(json);

@override final  int? id;
@override final  String? sourceDate;
@override final  String status;
@override final  int balanceKcal;
@override final  int forgivenKcal;
 final  List<AdjustmentDay> _days;
@override List<AdjustmentDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}


/// Create a copy of Adjustment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdjustmentCopyWith<_Adjustment> get copyWith => __$AdjustmentCopyWithImpl<_Adjustment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdjustmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Adjustment&&(identical(other.id, id) || other.id == id)&&(identical(other.sourceDate, sourceDate) || other.sourceDate == sourceDate)&&(identical(other.status, status) || other.status == status)&&(identical(other.balanceKcal, balanceKcal) || other.balanceKcal == balanceKcal)&&(identical(other.forgivenKcal, forgivenKcal) || other.forgivenKcal == forgivenKcal)&&const DeepCollectionEquality().equals(other.days, _days));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,sourceDate,status,balanceKcal,forgivenKcal,const DeepCollectionEquality().hash(_days));
}

@override
String toString() {
    return 'Adjustment(id: $id, sourceDate: $sourceDate, status: $status, balanceKcal: $balanceKcal, forgivenKcal: $forgivenKcal, days: $days)';
}


}

/// @nodoc
abstract mixin class _$AdjustmentCopyWith<$Res> implements $AdjustmentCopyWith<$Res> {
  factory _$AdjustmentCopyWith(_Adjustment value, $Res Function(_Adjustment) _then) = __$AdjustmentCopyWithImpl;
@override @useResult
$Res call({
 int? id, String? sourceDate, String status, int balanceKcal, int forgivenKcal, List<AdjustmentDay> days
});




}
/// @nodoc
class __$AdjustmentCopyWithImpl<$Res>
    implements _$AdjustmentCopyWith<$Res> {
  __$AdjustmentCopyWithImpl(this._self, this._then);

  final _Adjustment _self;
  final $Res Function(_Adjustment) _then;

/// Create a copy of Adjustment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? sourceDate = freezed,Object? status = null,Object? balanceKcal = null,Object? forgivenKcal = null,Object? days = null,}) {
  return _then(_Adjustment(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,sourceDate: freezed == sourceDate ? _self.sourceDate : sourceDate // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,balanceKcal: null == balanceKcal ? _self.balanceKcal : balanceKcal // ignore: cast_nullable_to_non_nullable
as int,forgivenKcal: null == forgivenKcal ? _self.forgivenKcal : forgivenKcal // ignore: cast_nullable_to_non_nullable
as int,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<AdjustmentDay>,
  ));
}


}


/// @nodoc
mixin _$DayClosure {

 String get logDate; int get targetKcal; int get consumedKcal; int get deltaKcal;
/// Create a copy of DayClosure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayClosureCopyWith<DayClosure> get copyWith => _$DayClosureCopyWithImpl<DayClosure>(this as DayClosure, _$identity);

  /// Serializes this DayClosure to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DayClosure;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayClosure&&(identical(other.logDate, _this.logDate) || other.logDate == _this.logDate)&&(identical(other.targetKcal, _this.targetKcal) || other.targetKcal == _this.targetKcal)&&(identical(other.consumedKcal, _this.consumedKcal) || other.consumedKcal == _this.consumedKcal)&&(identical(other.deltaKcal, _this.deltaKcal) || other.deltaKcal == _this.deltaKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DayClosure;
  return Object.hash(runtimeType,_this.logDate,_this.targetKcal,_this.consumedKcal,_this.deltaKcal);
}

@override
String toString() {
  final _this = this as DayClosure;
  return 'DayClosure(logDate: ${_this.logDate}, targetKcal: ${_this.targetKcal}, consumedKcal: ${_this.consumedKcal}, deltaKcal: ${_this.deltaKcal})';
}


}

/// @nodoc
abstract mixin class $DayClosureCopyWith<$Res>  {
  factory $DayClosureCopyWith(DayClosure value, $Res Function(DayClosure) _then) = _$DayClosureCopyWithImpl;
@useResult
$Res call({
 String logDate, int targetKcal, int consumedKcal, int deltaKcal
});




}
/// @nodoc
class _$DayClosureCopyWithImpl<$Res>
    implements $DayClosureCopyWith<$Res> {
  _$DayClosureCopyWithImpl(this._self, this._then);

  final DayClosure _self;
  final $Res Function(DayClosure) _then;

/// Create a copy of DayClosure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? logDate = null,Object? targetKcal = null,Object? consumedKcal = null,Object? deltaKcal = null,}) {
  return _then(DayClosure(
logDate: null == logDate ? _self.logDate : logDate // ignore: cast_nullable_to_non_nullable
as String,targetKcal: null == targetKcal ? _self.targetKcal : targetKcal // ignore: cast_nullable_to_non_nullable
as int,consumedKcal: null == consumedKcal ? _self.consumedKcal : consumedKcal // ignore: cast_nullable_to_non_nullable
as int,deltaKcal: null == deltaKcal ? _self.deltaKcal : deltaKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DayClosure].
extension DayClosurePatterns on DayClosure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayClosure value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayClosure() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayClosure value)  $default,){
final _that = this;
switch (_that) {
case _DayClosure():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayClosure value)?  $default,){
final _that = this;
switch (_that) {
case _DayClosure() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String logDate,  int targetKcal,  int consumedKcal,  int deltaKcal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayClosure() when $default != null:
return $default(_that.logDate,_that.targetKcal,_that.consumedKcal,_that.deltaKcal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String logDate,  int targetKcal,  int consumedKcal,  int deltaKcal)  $default,) {final _that = this;
switch (_that) {
case _DayClosure():
return $default(_that.logDate,_that.targetKcal,_that.consumedKcal,_that.deltaKcal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String logDate,  int targetKcal,  int consumedKcal,  int deltaKcal)?  $default,) {final _that = this;
switch (_that) {
case _DayClosure() when $default != null:
return $default(_that.logDate,_that.targetKcal,_that.consumedKcal,_that.deltaKcal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DayClosure implements DayClosure {
  const _DayClosure({required this.logDate, required this.targetKcal, required this.consumedKcal, required this.deltaKcal});
  factory _DayClosure.fromJson(Map<String, dynamic> json) => _$DayClosureFromJson(json);

@override final  String logDate;
@override final  int targetKcal;
@override final  int consumedKcal;
@override final  int deltaKcal;

/// Create a copy of DayClosure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayClosureCopyWith<_DayClosure> get copyWith => __$DayClosureCopyWithImpl<_DayClosure>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayClosureToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayClosure&&(identical(other.logDate, logDate) || other.logDate == logDate)&&(identical(other.targetKcal, targetKcal) || other.targetKcal == targetKcal)&&(identical(other.consumedKcal, consumedKcal) || other.consumedKcal == consumedKcal)&&(identical(other.deltaKcal, deltaKcal) || other.deltaKcal == deltaKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,logDate,targetKcal,consumedKcal,deltaKcal);
}

@override
String toString() {
    return 'DayClosure(logDate: $logDate, targetKcal: $targetKcal, consumedKcal: $consumedKcal, deltaKcal: $deltaKcal)';
}


}

/// @nodoc
abstract mixin class _$DayClosureCopyWith<$Res> implements $DayClosureCopyWith<$Res> {
  factory _$DayClosureCopyWith(_DayClosure value, $Res Function(_DayClosure) _then) = __$DayClosureCopyWithImpl;
@override @useResult
$Res call({
 String logDate, int targetKcal, int consumedKcal, int deltaKcal
});




}
/// @nodoc
class __$DayClosureCopyWithImpl<$Res>
    implements _$DayClosureCopyWith<$Res> {
  __$DayClosureCopyWithImpl(this._self, this._then);

  final _DayClosure _self;
  final $Res Function(_DayClosure) _then;

/// Create a copy of DayClosure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? logDate = null,Object? targetKcal = null,Object? consumedKcal = null,Object? deltaKcal = null,}) {
  return _then(_DayClosure(
logDate: null == logDate ? _self.logDate : logDate // ignore: cast_nullable_to_non_nullable
as String,targetKcal: null == targetKcal ? _self.targetKcal : targetKcal // ignore: cast_nullable_to_non_nullable
as int,consumedKcal: null == consumedKcal ? _self.consumedKcal : consumedKcal // ignore: cast_nullable_to_non_nullable
as int,deltaKcal: null == deltaKcal ? _self.deltaKcal : deltaKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$CloseResult {

 DayClosure get closure; Adjustment? get proposal; int get forgivenKcal;
/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CloseResultCopyWith<CloseResult> get copyWith => _$CloseResultCopyWithImpl<CloseResult>(this as CloseResult, _$identity);

  /// Serializes this CloseResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CloseResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CloseResult&&(identical(other.closure, _this.closure) || other.closure == _this.closure)&&(identical(other.proposal, _this.proposal) || other.proposal == _this.proposal)&&(identical(other.forgivenKcal, _this.forgivenKcal) || other.forgivenKcal == _this.forgivenKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CloseResult;
  return Object.hash(runtimeType,_this.closure,_this.proposal,_this.forgivenKcal);
}

@override
String toString() {
  final _this = this as CloseResult;
  return 'CloseResult(closure: ${_this.closure}, proposal: ${_this.proposal}, forgivenKcal: ${_this.forgivenKcal})';
}


}

/// @nodoc
abstract mixin class $CloseResultCopyWith<$Res>  {
  factory $CloseResultCopyWith(CloseResult value, $Res Function(CloseResult) _then) = _$CloseResultCopyWithImpl;
@useResult
$Res call({
 DayClosure closure, Adjustment? proposal, int forgivenKcal
});


$DayClosureCopyWith<$Res> get closure;$AdjustmentCopyWith<$Res>? get proposal;

}
/// @nodoc
class _$CloseResultCopyWithImpl<$Res>
    implements $CloseResultCopyWith<$Res> {
  _$CloseResultCopyWithImpl(this._self, this._then);

  final CloseResult _self;
  final $Res Function(CloseResult) _then;

/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? closure = null,Object? proposal = freezed,Object? forgivenKcal = null,}) {
  return _then(CloseResult(
closure: null == closure ? _self.closure : closure // ignore: cast_nullable_to_non_nullable
as DayClosure,proposal: freezed == proposal ? _self.proposal : proposal // ignore: cast_nullable_to_non_nullable
as Adjustment?,forgivenKcal: null == forgivenKcal ? _self.forgivenKcal : forgivenKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DayClosureCopyWith<$Res> get closure {
  
  return $DayClosureCopyWith<$Res>(_self.closure, (value) {
    return _then(_self.copyWith(closure: value));
  });
}/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdjustmentCopyWith<$Res>? get proposal {
    if (_self.proposal == null) {
    return null;
  }

  return $AdjustmentCopyWith<$Res>(_self.proposal!, (value) {
    return _then(_self.copyWith(proposal: value));
  });
}
}


/// Adds pattern-matching-related methods to [CloseResult].
extension CloseResultPatterns on CloseResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CloseResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CloseResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CloseResult value)  $default,){
final _that = this;
switch (_that) {
case _CloseResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CloseResult value)?  $default,){
final _that = this;
switch (_that) {
case _CloseResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DayClosure closure,  Adjustment? proposal,  int forgivenKcal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CloseResult() when $default != null:
return $default(_that.closure,_that.proposal,_that.forgivenKcal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DayClosure closure,  Adjustment? proposal,  int forgivenKcal)  $default,) {final _that = this;
switch (_that) {
case _CloseResult():
return $default(_that.closure,_that.proposal,_that.forgivenKcal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DayClosure closure,  Adjustment? proposal,  int forgivenKcal)?  $default,) {final _that = this;
switch (_that) {
case _CloseResult() when $default != null:
return $default(_that.closure,_that.proposal,_that.forgivenKcal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CloseResult implements CloseResult {
  const _CloseResult({required this.closure, this.proposal, required this.forgivenKcal});
  factory _CloseResult.fromJson(Map<String, dynamic> json) => _$CloseResultFromJson(json);

@override final  DayClosure closure;
@override final  Adjustment? proposal;
@override final  int forgivenKcal;

/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CloseResultCopyWith<_CloseResult> get copyWith => __$CloseResultCopyWithImpl<_CloseResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CloseResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CloseResult&&(identical(other.closure, closure) || other.closure == closure)&&(identical(other.proposal, proposal) || other.proposal == proposal)&&(identical(other.forgivenKcal, forgivenKcal) || other.forgivenKcal == forgivenKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,closure,proposal,forgivenKcal);
}

@override
String toString() {
    return 'CloseResult(closure: $closure, proposal: $proposal, forgivenKcal: $forgivenKcal)';
}


}

/// @nodoc
abstract mixin class _$CloseResultCopyWith<$Res> implements $CloseResultCopyWith<$Res> {
  factory _$CloseResultCopyWith(_CloseResult value, $Res Function(_CloseResult) _then) = __$CloseResultCopyWithImpl;
@override @useResult
$Res call({
 DayClosure closure, Adjustment? proposal, int forgivenKcal
});


@override $DayClosureCopyWith<$Res> get closure;@override $AdjustmentCopyWith<$Res>? get proposal;

}
/// @nodoc
class __$CloseResultCopyWithImpl<$Res>
    implements _$CloseResultCopyWith<$Res> {
  __$CloseResultCopyWithImpl(this._self, this._then);

  final _CloseResult _self;
  final $Res Function(_CloseResult) _then;

/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? closure = null,Object? proposal = freezed,Object? forgivenKcal = null,}) {
  return _then(_CloseResult(
closure: null == closure ? _self.closure : closure // ignore: cast_nullable_to_non_nullable
as DayClosure,proposal: freezed == proposal ? _self.proposal : proposal // ignore: cast_nullable_to_non_nullable
as Adjustment?,forgivenKcal: null == forgivenKcal ? _self.forgivenKcal : forgivenKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DayClosureCopyWith<$Res> get closure {
  
  return $DayClosureCopyWith<$Res>(_self.closure, (value) {
    return _then(_self.copyWith(closure: value));
  });
}/// Create a copy of CloseResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdjustmentCopyWith<$Res>? get proposal {
    if (_self.proposal == null) {
    return null;
  }

  return $AdjustmentCopyWith<$Res>(_self.proposal!, (value) {
    return _then(_self.copyWith(proposal: value));
  });
}
}

// dart format on
