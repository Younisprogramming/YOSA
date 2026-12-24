// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'day.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Target {

 int get kcal; int get baseKcal; int get kcalAdjustment; int get proteinG; int get carbsG; int get fatG; int get waterMl; int get tdee;
/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TargetCopyWith<Target> get copyWith => _$TargetCopyWithImpl<Target>(this as Target, _$identity);

  /// Serializes this Target to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Target;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Target&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.baseKcal, _this.baseKcal) || other.baseKcal == _this.baseKcal)&&(identical(other.kcalAdjustment, _this.kcalAdjustment) || other.kcalAdjustment == _this.kcalAdjustment)&&(identical(other.proteinG, _this.proteinG) || other.proteinG == _this.proteinG)&&(identical(other.carbsG, _this.carbsG) || other.carbsG == _this.carbsG)&&(identical(other.fatG, _this.fatG) || other.fatG == _this.fatG)&&(identical(other.waterMl, _this.waterMl) || other.waterMl == _this.waterMl)&&(identical(other.tdee, _this.tdee) || other.tdee == _this.tdee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Target;
  return Object.hash(runtimeType,_this.kcal,_this.baseKcal,_this.kcalAdjustment,_this.proteinG,_this.carbsG,_this.fatG,_this.waterMl,_this.tdee);
}

@override
String toString() {
  final _this = this as Target;
  return 'Target(kcal: ${_this.kcal}, baseKcal: ${_this.baseKcal}, kcalAdjustment: ${_this.kcalAdjustment}, proteinG: ${_this.proteinG}, carbsG: ${_this.carbsG}, fatG: ${_this.fatG}, waterMl: ${_this.waterMl}, tdee: ${_this.tdee})';
}


}

/// @nodoc
abstract mixin class $TargetCopyWith<$Res>  {
  factory $TargetCopyWith(Target value, $Res Function(Target) _then) = _$TargetCopyWithImpl;
@useResult
$Res call({
 int kcal, int baseKcal, int kcalAdjustment, int proteinG, int carbsG, int fatG, int waterMl, int tdee
});




}
/// @nodoc
class _$TargetCopyWithImpl<$Res>
    implements $TargetCopyWith<$Res> {
  _$TargetCopyWithImpl(this._self, this._then);

  final Target _self;
  final $Res Function(Target) _then;

/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kcal = null,Object? baseKcal = null,Object? kcalAdjustment = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? waterMl = null,Object? tdee = null,}) {
  return _then(Target(
kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as int,baseKcal: null == baseKcal ? _self.baseKcal : baseKcal // ignore: cast_nullable_to_non_nullable
as int,kcalAdjustment: null == kcalAdjustment ? _self.kcalAdjustment : kcalAdjustment // ignore: cast_nullable_to_non_nullable
as int,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as int,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as int,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as int,waterMl: null == waterMl ? _self.waterMl : waterMl // ignore: cast_nullable_to_non_nullable
as int,tdee: null == tdee ? _self.tdee : tdee // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Target].
extension TargetPatterns on Target {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Target value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Target() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Target value)  $default,){
final _that = this;
switch (_that) {
case _Target():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Target value)?  $default,){
final _that = this;
switch (_that) {
case _Target() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int kcal,  int baseKcal,  int kcalAdjustment,  int proteinG,  int carbsG,  int fatG,  int waterMl,  int tdee)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Target() when $default != null:
return $default(_that.kcal,_that.baseKcal,_that.kcalAdjustment,_that.proteinG,_that.carbsG,_that.fatG,_that.waterMl,_that.tdee);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int kcal,  int baseKcal,  int kcalAdjustment,  int proteinG,  int carbsG,  int fatG,  int waterMl,  int tdee)  $default,) {final _that = this;
switch (_that) {
case _Target():
return $default(_that.kcal,_that.baseKcal,_that.kcalAdjustment,_that.proteinG,_that.carbsG,_that.fatG,_that.waterMl,_that.tdee);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int kcal,  int baseKcal,  int kcalAdjustment,  int proteinG,  int carbsG,  int fatG,  int waterMl,  int tdee)?  $default,) {final _that = this;
switch (_that) {
case _Target() when $default != null:
return $default(_that.kcal,_that.baseKcal,_that.kcalAdjustment,_that.proteinG,_that.carbsG,_that.fatG,_that.waterMl,_that.tdee);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Target implements Target {
  const _Target({required this.kcal, required this.baseKcal, required this.kcalAdjustment, required this.proteinG, required this.carbsG, required this.fatG, required this.waterMl, required this.tdee});
  factory _Target.fromJson(Map<String, dynamic> json) => _$TargetFromJson(json);

@override final  int kcal;
@override final  int baseKcal;
@override final  int kcalAdjustment;
@override final  int proteinG;
@override final  int carbsG;
@override final  int fatG;
@override final  int waterMl;
@override final  int tdee;

/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TargetCopyWith<_Target> get copyWith => __$TargetCopyWithImpl<_Target>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TargetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Target&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.baseKcal, baseKcal) || other.baseKcal == baseKcal)&&(identical(other.kcalAdjustment, kcalAdjustment) || other.kcalAdjustment == kcalAdjustment)&&(identical(other.proteinG, proteinG) || other.proteinG == proteinG)&&(identical(other.carbsG, carbsG) || other.carbsG == carbsG)&&(identical(other.fatG, fatG) || other.fatG == fatG)&&(identical(other.waterMl, waterMl) || other.waterMl == waterMl)&&(identical(other.tdee, tdee) || other.tdee == tdee));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kcal,baseKcal,kcalAdjustment,proteinG,carbsG,fatG,waterMl,tdee);
}

@override
String toString() {
    return 'Target(kcal: $kcal, baseKcal: $baseKcal, kcalAdjustment: $kcalAdjustment, proteinG: $proteinG, carbsG: $carbsG, fatG: $fatG, waterMl: $waterMl, tdee: $tdee)';
}


}

/// @nodoc
abstract mixin class _$TargetCopyWith<$Res> implements $TargetCopyWith<$Res> {
  factory _$TargetCopyWith(_Target value, $Res Function(_Target) _then) = __$TargetCopyWithImpl;
@override @useResult
$Res call({
 int kcal, int baseKcal, int kcalAdjustment, int proteinG, int carbsG, int fatG, int waterMl, int tdee
});




}
/// @nodoc
class __$TargetCopyWithImpl<$Res>
    implements _$TargetCopyWith<$Res> {
  __$TargetCopyWithImpl(this._self, this._then);

  final _Target _self;
  final $Res Function(_Target) _then;

/// Create a copy of Target
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kcal = null,Object? baseKcal = null,Object? kcalAdjustment = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? waterMl = null,Object? tdee = null,}) {
  return _then(_Target(
kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as int,baseKcal: null == baseKcal ? _self.baseKcal : baseKcal // ignore: cast_nullable_to_non_nullable
as int,kcalAdjustment: null == kcalAdjustment ? _self.kcalAdjustment : kcalAdjustment // ignore: cast_nullable_to_non_nullable
as int,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as int,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as int,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as int,waterMl: null == waterMl ? _self.waterMl : waterMl // ignore: cast_nullable_to_non_nullable
as int,tdee: null == tdee ? _self.tdee : tdee // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$LogEntry {

 int? get id; int? get foodItemId; String? get nameEn; String? get nameAr; double get weightGrams; String get mealType; double get kcal; double get proteinG; double get carbsG; double get fatG; String get clientUuid; int? get planMealId;/// Saved on this device and not yet sent to the server.
 bool get pending;
/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogEntryCopyWith<LogEntry> get copyWith => _$LogEntryCopyWithImpl<LogEntry>(this as LogEntry, _$identity);

  /// Serializes this LogEntry to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LogEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogEntry&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.foodItemId, _this.foodItemId) || other.foodItemId == _this.foodItemId)&&(identical(other.nameEn, _this.nameEn) || other.nameEn == _this.nameEn)&&(identical(other.nameAr, _this.nameAr) || other.nameAr == _this.nameAr)&&(identical(other.weightGrams, _this.weightGrams) || other.weightGrams == _this.weightGrams)&&(identical(other.mealType, _this.mealType) || other.mealType == _this.mealType)&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal)&&(identical(other.proteinG, _this.proteinG) || other.proteinG == _this.proteinG)&&(identical(other.carbsG, _this.carbsG) || other.carbsG == _this.carbsG)&&(identical(other.fatG, _this.fatG) || other.fatG == _this.fatG)&&(identical(other.clientUuid, _this.clientUuid) || other.clientUuid == _this.clientUuid)&&(identical(other.planMealId, _this.planMealId) || other.planMealId == _this.planMealId)&&(identical(other.pending, _this.pending) || other.pending == _this.pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LogEntry;
  return Object.hash(runtimeType,_this.id,_this.foodItemId,_this.nameEn,_this.nameAr,_this.weightGrams,_this.mealType,_this.kcal,_this.proteinG,_this.carbsG,_this.fatG,_this.clientUuid,_this.planMealId,_this.pending);
}

@override
String toString() {
  final _this = this as LogEntry;
  return 'LogEntry(id: ${_this.id}, foodItemId: ${_this.foodItemId}, nameEn: ${_this.nameEn}, nameAr: ${_this.nameAr}, weightGrams: ${_this.weightGrams}, mealType: ${_this.mealType}, kcal: ${_this.kcal}, proteinG: ${_this.proteinG}, carbsG: ${_this.carbsG}, fatG: ${_this.fatG}, clientUuid: ${_this.clientUuid}, planMealId: ${_this.planMealId}, pending: ${_this.pending})';
}


}

/// @nodoc
abstract mixin class $LogEntryCopyWith<$Res>  {
  factory $LogEntryCopyWith(LogEntry value, $Res Function(LogEntry) _then) = _$LogEntryCopyWithImpl;
@useResult
$Res call({
 int? id, int? foodItemId, String? nameEn, String? nameAr, double weightGrams, String mealType, double kcal, double proteinG, double carbsG, double fatG, String clientUuid, int? planMealId, bool pending
});




}
/// @nodoc
class _$LogEntryCopyWithImpl<$Res>
    implements $LogEntryCopyWith<$Res> {
  _$LogEntryCopyWithImpl(this._self, this._then);

  final LogEntry _self;
  final $Res Function(LogEntry) _then;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? foodItemId = freezed,Object? nameEn = freezed,Object? nameAr = freezed,Object? weightGrams = null,Object? mealType = null,Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? clientUuid = null,Object? planMealId = freezed,Object? pending = null,}) {
  return _then(LogEntry(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as int?,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,nameAr: freezed == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String?,weightGrams: null == weightGrams ? _self.weightGrams : weightGrams // ignore: cast_nullable_to_non_nullable
as double,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,clientUuid: null == clientUuid ? _self.clientUuid : clientUuid // ignore: cast_nullable_to_non_nullable
as String,planMealId: freezed == planMealId ? _self.planMealId : planMealId // ignore: cast_nullable_to_non_nullable
as int?,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LogEntry].
extension LogEntryPatterns on LogEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogEntry value)  $default,){
final _that = this;
switch (_that) {
case _LogEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogEntry value)?  $default,){
final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  int? foodItemId,  String? nameEn,  String? nameAr,  double weightGrams,  String mealType,  double kcal,  double proteinG,  double carbsG,  double fatG,  String clientUuid,  int? planMealId,  bool pending)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
return $default(_that.id,_that.foodItemId,_that.nameEn,_that.nameAr,_that.weightGrams,_that.mealType,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG,_that.clientUuid,_that.planMealId,_that.pending);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  int? foodItemId,  String? nameEn,  String? nameAr,  double weightGrams,  String mealType,  double kcal,  double proteinG,  double carbsG,  double fatG,  String clientUuid,  int? planMealId,  bool pending)  $default,) {final _that = this;
switch (_that) {
case _LogEntry():
return $default(_that.id,_that.foodItemId,_that.nameEn,_that.nameAr,_that.weightGrams,_that.mealType,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG,_that.clientUuid,_that.planMealId,_that.pending);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  int? foodItemId,  String? nameEn,  String? nameAr,  double weightGrams,  String mealType,  double kcal,  double proteinG,  double carbsG,  double fatG,  String clientUuid,  int? planMealId,  bool pending)?  $default,) {final _that = this;
switch (_that) {
case _LogEntry() when $default != null:
return $default(_that.id,_that.foodItemId,_that.nameEn,_that.nameAr,_that.weightGrams,_that.mealType,_that.kcal,_that.proteinG,_that.carbsG,_that.fatG,_that.clientUuid,_that.planMealId,_that.pending);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LogEntry implements LogEntry {
  const _LogEntry({this.id, this.foodItemId, this.nameEn, this.nameAr, required this.weightGrams, required this.mealType, required this.kcal, required this.proteinG, required this.carbsG, required this.fatG, required this.clientUuid, this.planMealId, this.pending = false});
  factory _LogEntry.fromJson(Map<String, dynamic> json) => _$LogEntryFromJson(json);

@override final  int? id;
@override final  int? foodItemId;
@override final  String? nameEn;
@override final  String? nameAr;
@override final  double weightGrams;
@override final  String mealType;
@override final  double kcal;
@override final  double proteinG;
@override final  double carbsG;
@override final  double fatG;
@override final  String clientUuid;
@override final  int? planMealId;
/// Saved on this device and not yet sent to the server.
@override@JsonKey() final  bool pending;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogEntryCopyWith<_LogEntry> get copyWith => __$LogEntryCopyWithImpl<_LogEntry>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LogEntryToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogEntry&&(identical(other.id, id) || other.id == id)&&(identical(other.foodItemId, foodItemId) || other.foodItemId == foodItemId)&&(identical(other.nameEn, nameEn) || other.nameEn == nameEn)&&(identical(other.nameAr, nameAr) || other.nameAr == nameAr)&&(identical(other.weightGrams, weightGrams) || other.weightGrams == weightGrams)&&(identical(other.mealType, mealType) || other.mealType == mealType)&&(identical(other.kcal, kcal) || other.kcal == kcal)&&(identical(other.proteinG, proteinG) || other.proteinG == proteinG)&&(identical(other.carbsG, carbsG) || other.carbsG == carbsG)&&(identical(other.fatG, fatG) || other.fatG == fatG)&&(identical(other.clientUuid, clientUuid) || other.clientUuid == clientUuid)&&(identical(other.planMealId, planMealId) || other.planMealId == planMealId)&&(identical(other.pending, pending) || other.pending == pending));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,foodItemId,nameEn,nameAr,weightGrams,mealType,kcal,proteinG,carbsG,fatG,clientUuid,planMealId,pending);
}

@override
String toString() {
    return 'LogEntry(id: $id, foodItemId: $foodItemId, nameEn: $nameEn, nameAr: $nameAr, weightGrams: $weightGrams, mealType: $mealType, kcal: $kcal, proteinG: $proteinG, carbsG: $carbsG, fatG: $fatG, clientUuid: $clientUuid, planMealId: $planMealId, pending: $pending)';
}


}

/// @nodoc
abstract mixin class _$LogEntryCopyWith<$Res> implements $LogEntryCopyWith<$Res> {
  factory _$LogEntryCopyWith(_LogEntry value, $Res Function(_LogEntry) _then) = __$LogEntryCopyWithImpl;
@override @useResult
$Res call({
 int? id, int? foodItemId, String? nameEn, String? nameAr, double weightGrams, String mealType, double kcal, double proteinG, double carbsG, double fatG, String clientUuid, int? planMealId, bool pending
});




}
/// @nodoc
class __$LogEntryCopyWithImpl<$Res>
    implements _$LogEntryCopyWith<$Res> {
  __$LogEntryCopyWithImpl(this._self, this._then);

  final _LogEntry _self;
  final $Res Function(_LogEntry) _then;

/// Create a copy of LogEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? foodItemId = freezed,Object? nameEn = freezed,Object? nameAr = freezed,Object? weightGrams = null,Object? mealType = null,Object? kcal = null,Object? proteinG = null,Object? carbsG = null,Object? fatG = null,Object? clientUuid = null,Object? planMealId = freezed,Object? pending = null,}) {
  return _then(_LogEntry(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,foodItemId: freezed == foodItemId ? _self.foodItemId : foodItemId // ignore: cast_nullable_to_non_nullable
as int?,nameEn: freezed == nameEn ? _self.nameEn : nameEn // ignore: cast_nullable_to_non_nullable
as String?,nameAr: freezed == nameAr ? _self.nameAr : nameAr // ignore: cast_nullable_to_non_nullable
as String?,weightGrams: null == weightGrams ? _self.weightGrams : weightGrams // ignore: cast_nullable_to_non_nullable
as double,mealType: null == mealType ? _self.mealType : mealType // ignore: cast_nullable_to_non_nullable
as String,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,proteinG: null == proteinG ? _self.proteinG : proteinG // ignore: cast_nullable_to_non_nullable
as double,carbsG: null == carbsG ? _self.carbsG : carbsG // ignore: cast_nullable_to_non_nullable
as double,fatG: null == fatG ? _self.fatG : fatG // ignore: cast_nullable_to_non_nullable
as double,clientUuid: null == clientUuid ? _self.clientUuid : clientUuid // ignore: cast_nullable_to_non_nullable
as String,planMealId: freezed == planMealId ? _self.planMealId : planMealId // ignore: cast_nullable_to_non_nullable
as int?,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}


/// @nodoc
mixin _$DayDashboard {

 String get date; Target get target; Macros get consumed; List<LogEntry> get logs; int get waterMl; MealPlanView get plan; DayClosure? get closure; Adjustment? get pendingAdjustment; bool get stale;
/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayDashboardCopyWith<DayDashboard> get copyWith => _$DayDashboardCopyWithImpl<DayDashboard>(this as DayDashboard, _$identity);

  /// Serializes this DayDashboard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DayDashboard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DayDashboard&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.target, _this.target) || other.target == _this.target)&&(identical(other.consumed, _this.consumed) || other.consumed == _this.consumed)&&const DeepCollectionEquality().equals(other.logs, _this.logs)&&(identical(other.waterMl, _this.waterMl) || other.waterMl == _this.waterMl)&&(identical(other.plan, _this.plan) || other.plan == _this.plan)&&(identical(other.closure, _this.closure) || other.closure == _this.closure)&&(identical(other.pendingAdjustment, _this.pendingAdjustment) || other.pendingAdjustment == _this.pendingAdjustment)&&(identical(other.stale, _this.stale) || other.stale == _this.stale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DayDashboard;
  return Object.hash(runtimeType,_this.date,_this.target,_this.consumed,const DeepCollectionEquality().hash(_this.logs),_this.waterMl,_this.plan,_this.closure,_this.pendingAdjustment,_this.stale);
}

@override
String toString() {
  final _this = this as DayDashboard;
  return 'DayDashboard(date: ${_this.date}, target: ${_this.target}, consumed: ${_this.consumed}, logs: ${_this.logs}, waterMl: ${_this.waterMl}, plan: ${_this.plan}, closure: ${_this.closure}, pendingAdjustment: ${_this.pendingAdjustment}, stale: ${_this.stale})';
}


}

/// @nodoc
abstract mixin class $DayDashboardCopyWith<$Res>  {
  factory $DayDashboardCopyWith(DayDashboard value, $Res Function(DayDashboard) _then) = _$DayDashboardCopyWithImpl;
@useResult
$Res call({
 String date, Target target, Macros consumed, List<LogEntry> logs, int waterMl, MealPlanView plan, DayClosure? closure, Adjustment? pendingAdjustment, bool stale
});


$TargetCopyWith<$Res> get target;$MacrosCopyWith<$Res> get consumed;$MealPlanViewCopyWith<$Res> get plan;$DayClosureCopyWith<$Res>? get closure;$AdjustmentCopyWith<$Res>? get pendingAdjustment;

}
/// @nodoc
class _$DayDashboardCopyWithImpl<$Res>
    implements $DayDashboardCopyWith<$Res> {
  _$DayDashboardCopyWithImpl(this._self, this._then);

  final DayDashboard _self;
  final $Res Function(DayDashboard) _then;

/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? target = null,Object? consumed = null,Object? logs = null,Object? waterMl = null,Object? plan = null,Object? closure = freezed,Object? pendingAdjustment = freezed,Object? stale = null,}) {
  return _then(DayDashboard(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Target,consumed: null == consumed ? _self.consumed : consumed // ignore: cast_nullable_to_non_nullable
as Macros,logs: null == logs ? _self.logs : logs // ignore: cast_nullable_to_non_nullable
as List<LogEntry>,waterMl: null == waterMl ? _self.waterMl : waterMl // ignore: cast_nullable_to_non_nullable
as int,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as MealPlanView,closure: freezed == closure ? _self.closure : closure // ignore: cast_nullable_to_non_nullable
as DayClosure?,pendingAdjustment: freezed == pendingAdjustment ? _self.pendingAdjustment : pendingAdjustment // ignore: cast_nullable_to_non_nullable
as Adjustment?,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TargetCopyWith<$Res> get target {
  
  return $TargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get consumed {
  
  return $MacrosCopyWith<$Res>(_self.consumed, (value) {
    return _then(_self.copyWith(consumed: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealPlanViewCopyWith<$Res> get plan {
  
  return $MealPlanViewCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DayClosureCopyWith<$Res>? get closure {
    if (_self.closure == null) {
    return null;
  }

  return $DayClosureCopyWith<$Res>(_self.closure!, (value) {
    return _then(_self.copyWith(closure: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdjustmentCopyWith<$Res>? get pendingAdjustment {
    if (_self.pendingAdjustment == null) {
    return null;
  }

  return $AdjustmentCopyWith<$Res>(_self.pendingAdjustment!, (value) {
    return _then(_self.copyWith(pendingAdjustment: value));
  });
}
}


/// Adds pattern-matching-related methods to [DayDashboard].
extension DayDashboardPatterns on DayDashboard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DayDashboard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DayDashboard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DayDashboard value)  $default,){
final _that = this;
switch (_that) {
case _DayDashboard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DayDashboard value)?  $default,){
final _that = this;
switch (_that) {
case _DayDashboard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  Target target,  Macros consumed,  List<LogEntry> logs,  int waterMl,  MealPlanView plan,  DayClosure? closure,  Adjustment? pendingAdjustment,  bool stale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DayDashboard() when $default != null:
return $default(_that.date,_that.target,_that.consumed,_that.logs,_that.waterMl,_that.plan,_that.closure,_that.pendingAdjustment,_that.stale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  Target target,  Macros consumed,  List<LogEntry> logs,  int waterMl,  MealPlanView plan,  DayClosure? closure,  Adjustment? pendingAdjustment,  bool stale)  $default,) {final _that = this;
switch (_that) {
case _DayDashboard():
return $default(_that.date,_that.target,_that.consumed,_that.logs,_that.waterMl,_that.plan,_that.closure,_that.pendingAdjustment,_that.stale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  Target target,  Macros consumed,  List<LogEntry> logs,  int waterMl,  MealPlanView plan,  DayClosure? closure,  Adjustment? pendingAdjustment,  bool stale)?  $default,) {final _that = this;
switch (_that) {
case _DayDashboard() when $default != null:
return $default(_that.date,_that.target,_that.consumed,_that.logs,_that.waterMl,_that.plan,_that.closure,_that.pendingAdjustment,_that.stale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DayDashboard implements DayDashboard {
  const _DayDashboard({required this.date, required this.target, required this.consumed, required  List<LogEntry> logs, required this.waterMl, required this.plan, this.closure, this.pendingAdjustment, this.stale = false}): _logs = logs;
  factory _DayDashboard.fromJson(Map<String, dynamic> json) => _$DayDashboardFromJson(json);

@override final  String date;
@override final  Target target;
@override final  Macros consumed;
 final  List<LogEntry> _logs;
@override List<LogEntry> get logs {
  if (_logs is EqualUnmodifiableListView) return _logs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_logs);
}

@override final  int waterMl;
@override final  MealPlanView plan;
@override final  DayClosure? closure;
@override final  Adjustment? pendingAdjustment;
@override@JsonKey() final  bool stale;

/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DayDashboardCopyWith<_DayDashboard> get copyWith => __$DayDashboardCopyWithImpl<_DayDashboard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DayDashboardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DayDashboard&&(identical(other.date, date) || other.date == date)&&(identical(other.target, target) || other.target == target)&&(identical(other.consumed, consumed) || other.consumed == consumed)&&const DeepCollectionEquality().equals(other.logs, _logs)&&(identical(other.waterMl, waterMl) || other.waterMl == waterMl)&&(identical(other.plan, plan) || other.plan == plan)&&(identical(other.closure, closure) || other.closure == closure)&&(identical(other.pendingAdjustment, pendingAdjustment) || other.pendingAdjustment == pendingAdjustment)&&(identical(other.stale, stale) || other.stale == stale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,target,consumed,const DeepCollectionEquality().hash(_logs),waterMl,plan,closure,pendingAdjustment,stale);
}

@override
String toString() {
    return 'DayDashboard(date: $date, target: $target, consumed: $consumed, logs: $logs, waterMl: $waterMl, plan: $plan, closure: $closure, pendingAdjustment: $pendingAdjustment, stale: $stale)';
}


}

/// @nodoc
abstract mixin class _$DayDashboardCopyWith<$Res> implements $DayDashboardCopyWith<$Res> {
  factory _$DayDashboardCopyWith(_DayDashboard value, $Res Function(_DayDashboard) _then) = __$DayDashboardCopyWithImpl;
@override @useResult
$Res call({
 String date, Target target, Macros consumed, List<LogEntry> logs, int waterMl, MealPlanView plan, DayClosure? closure, Adjustment? pendingAdjustment, bool stale
});


@override $TargetCopyWith<$Res> get target;@override $MacrosCopyWith<$Res> get consumed;@override $MealPlanViewCopyWith<$Res> get plan;@override $DayClosureCopyWith<$Res>? get closure;@override $AdjustmentCopyWith<$Res>? get pendingAdjustment;

}
/// @nodoc
class __$DayDashboardCopyWithImpl<$Res>
    implements _$DayDashboardCopyWith<$Res> {
  __$DayDashboardCopyWithImpl(this._self, this._then);

  final _DayDashboard _self;
  final $Res Function(_DayDashboard) _then;

/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? target = null,Object? consumed = null,Object? logs = null,Object? waterMl = null,Object? plan = null,Object? closure = freezed,Object? pendingAdjustment = freezed,Object? stale = null,}) {
  return _then(_DayDashboard(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,target: null == target ? _self.target : target // ignore: cast_nullable_to_non_nullable
as Target,consumed: null == consumed ? _self.consumed : consumed // ignore: cast_nullable_to_non_nullable
as Macros,logs: null == logs ? _self._logs : logs // ignore: cast_nullable_to_non_nullable
as List<LogEntry>,waterMl: null == waterMl ? _self.waterMl : waterMl // ignore: cast_nullable_to_non_nullable
as int,plan: null == plan ? _self.plan : plan // ignore: cast_nullable_to_non_nullable
as MealPlanView,closure: freezed == closure ? _self.closure : closure // ignore: cast_nullable_to_non_nullable
as DayClosure?,pendingAdjustment: freezed == pendingAdjustment ? _self.pendingAdjustment : pendingAdjustment // ignore: cast_nullable_to_non_nullable
as Adjustment?,stale: null == stale ? _self.stale : stale // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TargetCopyWith<$Res> get target {
  
  return $TargetCopyWith<$Res>(_self.target, (value) {
    return _then(_self.copyWith(target: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get consumed {
  
  return $MacrosCopyWith<$Res>(_self.consumed, (value) {
    return _then(_self.copyWith(consumed: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MealPlanViewCopyWith<$Res> get plan {
  
  return $MealPlanViewCopyWith<$Res>(_self.plan, (value) {
    return _then(_self.copyWith(plan: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DayClosureCopyWith<$Res>? get closure {
    if (_self.closure == null) {
    return null;
  }

  return $DayClosureCopyWith<$Res>(_self.closure!, (value) {
    return _then(_self.copyWith(closure: value));
  });
}/// Create a copy of DayDashboard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AdjustmentCopyWith<$Res>? get pendingAdjustment {
    if (_self.pendingAdjustment == null) {
    return null;
  }

  return $AdjustmentCopyWith<$Res>(_self.pendingAdjustment!, (value) {
    return _then(_self.copyWith(pendingAdjustment: value));
  });
}
}

// dart format on
