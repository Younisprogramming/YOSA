// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'report.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReportDay {

 String get date; bool get logged; int get targetKcal; double get kcal;
/// Create a copy of ReportDay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportDayCopyWith<ReportDay> get copyWith => _$ReportDayCopyWithImpl<ReportDay>(this as ReportDay, _$identity);

  /// Serializes this ReportDay to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReportDay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportDay&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.logged, _this.logged) || other.logged == _this.logged)&&(identical(other.targetKcal, _this.targetKcal) || other.targetKcal == _this.targetKcal)&&(identical(other.kcal, _this.kcal) || other.kcal == _this.kcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReportDay;
  return Object.hash(runtimeType,_this.date,_this.logged,_this.targetKcal,_this.kcal);
}

@override
String toString() {
  final _this = this as ReportDay;
  return 'ReportDay(date: ${_this.date}, logged: ${_this.logged}, targetKcal: ${_this.targetKcal}, kcal: ${_this.kcal})';
}


}

/// @nodoc
abstract mixin class $ReportDayCopyWith<$Res>  {
  factory $ReportDayCopyWith(ReportDay value, $Res Function(ReportDay) _then) = _$ReportDayCopyWithImpl;
@useResult
$Res call({
 String date, bool logged, int targetKcal, double kcal
});




}
/// @nodoc
class _$ReportDayCopyWithImpl<$Res>
    implements $ReportDayCopyWith<$Res> {
  _$ReportDayCopyWithImpl(this._self, this._then);

  final ReportDay _self;
  final $Res Function(ReportDay) _then;

/// Create a copy of ReportDay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? date = null,Object? logged = null,Object? targetKcal = null,Object? kcal = null,}) {
  return _then(ReportDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,logged: null == logged ? _self.logged : logged // ignore: cast_nullable_to_non_nullable
as bool,targetKcal: null == targetKcal ? _self.targetKcal : targetKcal // ignore: cast_nullable_to_non_nullable
as int,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportDay].
extension ReportDayPatterns on ReportDay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportDay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportDay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportDay value)  $default,){
final _that = this;
switch (_that) {
case _ReportDay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportDay value)?  $default,){
final _that = this;
switch (_that) {
case _ReportDay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String date,  bool logged,  int targetKcal,  double kcal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportDay() when $default != null:
return $default(_that.date,_that.logged,_that.targetKcal,_that.kcal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String date,  bool logged,  int targetKcal,  double kcal)  $default,) {final _that = this;
switch (_that) {
case _ReportDay():
return $default(_that.date,_that.logged,_that.targetKcal,_that.kcal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String date,  bool logged,  int targetKcal,  double kcal)?  $default,) {final _that = this;
switch (_that) {
case _ReportDay() when $default != null:
return $default(_that.date,_that.logged,_that.targetKcal,_that.kcal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReportDay implements ReportDay {
  const _ReportDay({required this.date, required this.logged, required this.targetKcal, required this.kcal});
  factory _ReportDay.fromJson(Map<String, dynamic> json) => _$ReportDayFromJson(json);

@override final  String date;
@override final  bool logged;
@override final  int targetKcal;
@override final  double kcal;

/// Create a copy of ReportDay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportDayCopyWith<_ReportDay> get copyWith => __$ReportDayCopyWithImpl<_ReportDay>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReportDayToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportDay&&(identical(other.date, date) || other.date == date)&&(identical(other.logged, logged) || other.logged == logged)&&(identical(other.targetKcal, targetKcal) || other.targetKcal == targetKcal)&&(identical(other.kcal, kcal) || other.kcal == kcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,date,logged,targetKcal,kcal);
}

@override
String toString() {
    return 'ReportDay(date: $date, logged: $logged, targetKcal: $targetKcal, kcal: $kcal)';
}


}

/// @nodoc
abstract mixin class _$ReportDayCopyWith<$Res> implements $ReportDayCopyWith<$Res> {
  factory _$ReportDayCopyWith(_ReportDay value, $Res Function(_ReportDay) _then) = __$ReportDayCopyWithImpl;
@override @useResult
$Res call({
 String date, bool logged, int targetKcal, double kcal
});




}
/// @nodoc
class __$ReportDayCopyWithImpl<$Res>
    implements _$ReportDayCopyWith<$Res> {
  __$ReportDayCopyWithImpl(this._self, this._then);

  final _ReportDay _self;
  final $Res Function(_ReportDay) _then;

/// Create a copy of ReportDay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? date = null,Object? logged = null,Object? targetKcal = null,Object? kcal = null,}) {
  return _then(_ReportDay(
date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as String,logged: null == logged ? _self.logged : logged // ignore: cast_nullable_to_non_nullable
as bool,targetKcal: null == targetKcal ? _self.targetKcal : targetKcal // ignore: cast_nullable_to_non_nullable
as int,kcal: null == kcal ? _self.kcal : kcal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$WeeklyReport {

 String get weekStart; String get weekEnd; List<ReportDay> get days; int get loggedDays; Macros get totals; Macros get average; int get loggedTargetKcal;
/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeeklyReportCopyWith<WeeklyReport> get copyWith => _$WeeklyReportCopyWithImpl<WeeklyReport>(this as WeeklyReport, _$identity);

  /// Serializes this WeeklyReport to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WeeklyReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WeeklyReport&&(identical(other.weekStart, _this.weekStart) || other.weekStart == _this.weekStart)&&(identical(other.weekEnd, _this.weekEnd) || other.weekEnd == _this.weekEnd)&&const DeepCollectionEquality().equals(other.days, _this.days)&&(identical(other.loggedDays, _this.loggedDays) || other.loggedDays == _this.loggedDays)&&(identical(other.totals, _this.totals) || other.totals == _this.totals)&&(identical(other.average, _this.average) || other.average == _this.average)&&(identical(other.loggedTargetKcal, _this.loggedTargetKcal) || other.loggedTargetKcal == _this.loggedTargetKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WeeklyReport;
  return Object.hash(runtimeType,_this.weekStart,_this.weekEnd,const DeepCollectionEquality().hash(_this.days),_this.loggedDays,_this.totals,_this.average,_this.loggedTargetKcal);
}

@override
String toString() {
  final _this = this as WeeklyReport;
  return 'WeeklyReport(weekStart: ${_this.weekStart}, weekEnd: ${_this.weekEnd}, days: ${_this.days}, loggedDays: ${_this.loggedDays}, totals: ${_this.totals}, average: ${_this.average}, loggedTargetKcal: ${_this.loggedTargetKcal})';
}


}

/// @nodoc
abstract mixin class $WeeklyReportCopyWith<$Res>  {
  factory $WeeklyReportCopyWith(WeeklyReport value, $Res Function(WeeklyReport) _then) = _$WeeklyReportCopyWithImpl;
@useResult
$Res call({
 String weekStart, String weekEnd, List<ReportDay> days, int loggedDays, Macros totals, Macros average, int loggedTargetKcal
});


$MacrosCopyWith<$Res> get totals;$MacrosCopyWith<$Res> get average;

}
/// @nodoc
class _$WeeklyReportCopyWithImpl<$Res>
    implements $WeeklyReportCopyWith<$Res> {
  _$WeeklyReportCopyWithImpl(this._self, this._then);

  final WeeklyReport _self;
  final $Res Function(WeeklyReport) _then;

/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weekStart = null,Object? weekEnd = null,Object? days = null,Object? loggedDays = null,Object? totals = null,Object? average = null,Object? loggedTargetKcal = null,}) {
  return _then(WeeklyReport(
weekStart: null == weekStart ? _self.weekStart : weekStart // ignore: cast_nullable_to_non_nullable
as String,weekEnd: null == weekEnd ? _self.weekEnd : weekEnd // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<ReportDay>,loggedDays: null == loggedDays ? _self.loggedDays : loggedDays // ignore: cast_nullable_to_non_nullable
as int,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Macros,average: null == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as Macros,loggedTargetKcal: null == loggedTargetKcal ? _self.loggedTargetKcal : loggedTargetKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get totals {
  
  return $MacrosCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get average {
  
  return $MacrosCopyWith<$Res>(_self.average, (value) {
    return _then(_self.copyWith(average: value));
  });
}
}


/// Adds pattern-matching-related methods to [WeeklyReport].
extension WeeklyReportPatterns on WeeklyReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WeeklyReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WeeklyReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WeeklyReport value)  $default,){
final _that = this;
switch (_that) {
case _WeeklyReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WeeklyReport value)?  $default,){
final _that = this;
switch (_that) {
case _WeeklyReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String weekStart,  String weekEnd,  List<ReportDay> days,  int loggedDays,  Macros totals,  Macros average,  int loggedTargetKcal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WeeklyReport() when $default != null:
return $default(_that.weekStart,_that.weekEnd,_that.days,_that.loggedDays,_that.totals,_that.average,_that.loggedTargetKcal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String weekStart,  String weekEnd,  List<ReportDay> days,  int loggedDays,  Macros totals,  Macros average,  int loggedTargetKcal)  $default,) {final _that = this;
switch (_that) {
case _WeeklyReport():
return $default(_that.weekStart,_that.weekEnd,_that.days,_that.loggedDays,_that.totals,_that.average,_that.loggedTargetKcal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String weekStart,  String weekEnd,  List<ReportDay> days,  int loggedDays,  Macros totals,  Macros average,  int loggedTargetKcal)?  $default,) {final _that = this;
switch (_that) {
case _WeeklyReport() when $default != null:
return $default(_that.weekStart,_that.weekEnd,_that.days,_that.loggedDays,_that.totals,_that.average,_that.loggedTargetKcal);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WeeklyReport implements WeeklyReport {
  const _WeeklyReport({required this.weekStart, required this.weekEnd, required  List<ReportDay> days, required this.loggedDays, required this.totals, required this.average, required this.loggedTargetKcal}): _days = days;
  factory _WeeklyReport.fromJson(Map<String, dynamic> json) => _$WeeklyReportFromJson(json);

@override final  String weekStart;
@override final  String weekEnd;
 final  List<ReportDay> _days;
@override List<ReportDay> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

@override final  int loggedDays;
@override final  Macros totals;
@override final  Macros average;
@override final  int loggedTargetKcal;

/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WeeklyReportCopyWith<_WeeklyReport> get copyWith => __$WeeklyReportCopyWithImpl<_WeeklyReport>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeeklyReportToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WeeklyReport&&(identical(other.weekStart, weekStart) || other.weekStart == weekStart)&&(identical(other.weekEnd, weekEnd) || other.weekEnd == weekEnd)&&const DeepCollectionEquality().equals(other.days, _days)&&(identical(other.loggedDays, loggedDays) || other.loggedDays == loggedDays)&&(identical(other.totals, totals) || other.totals == totals)&&(identical(other.average, average) || other.average == average)&&(identical(other.loggedTargetKcal, loggedTargetKcal) || other.loggedTargetKcal == loggedTargetKcal));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,weekStart,weekEnd,const DeepCollectionEquality().hash(_days),loggedDays,totals,average,loggedTargetKcal);
}

@override
String toString() {
    return 'WeeklyReport(weekStart: $weekStart, weekEnd: $weekEnd, days: $days, loggedDays: $loggedDays, totals: $totals, average: $average, loggedTargetKcal: $loggedTargetKcal)';
}


}

/// @nodoc
abstract mixin class _$WeeklyReportCopyWith<$Res> implements $WeeklyReportCopyWith<$Res> {
  factory _$WeeklyReportCopyWith(_WeeklyReport value, $Res Function(_WeeklyReport) _then) = __$WeeklyReportCopyWithImpl;
@override @useResult
$Res call({
 String weekStart, String weekEnd, List<ReportDay> days, int loggedDays, Macros totals, Macros average, int loggedTargetKcal
});


@override $MacrosCopyWith<$Res> get totals;@override $MacrosCopyWith<$Res> get average;

}
/// @nodoc
class __$WeeklyReportCopyWithImpl<$Res>
    implements _$WeeklyReportCopyWith<$Res> {
  __$WeeklyReportCopyWithImpl(this._self, this._then);

  final _WeeklyReport _self;
  final $Res Function(_WeeklyReport) _then;

/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weekStart = null,Object? weekEnd = null,Object? days = null,Object? loggedDays = null,Object? totals = null,Object? average = null,Object? loggedTargetKcal = null,}) {
  return _then(_WeeklyReport(
weekStart: null == weekStart ? _self.weekStart : weekStart // ignore: cast_nullable_to_non_nullable
as String,weekEnd: null == weekEnd ? _self.weekEnd : weekEnd // ignore: cast_nullable_to_non_nullable
as String,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<ReportDay>,loggedDays: null == loggedDays ? _self.loggedDays : loggedDays // ignore: cast_nullable_to_non_nullable
as int,totals: null == totals ? _self.totals : totals // ignore: cast_nullable_to_non_nullable
as Macros,average: null == average ? _self.average : average // ignore: cast_nullable_to_non_nullable
as Macros,loggedTargetKcal: null == loggedTargetKcal ? _self.loggedTargetKcal : loggedTargetKcal // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get totals {
  
  return $MacrosCopyWith<$Res>(_self.totals, (value) {
    return _then(_self.copyWith(totals: value));
  });
}/// Create a copy of WeeklyReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MacrosCopyWith<$Res> get average {
  
  return $MacrosCopyWith<$Res>(_self.average, (value) {
    return _then(_self.copyWith(average: value));
  });
}
}

// dart format on
