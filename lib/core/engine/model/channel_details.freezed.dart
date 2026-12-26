// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_details.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QcMetrics {

 QcReason? get issue; int get sampleCount; int get finiteCount; double get sampleRate; double get durationS; double? get min; double? get max; double? get mean; double? get rms; double? get peakToPeak; bool get allInteger; double get sameConsecutivePct; double get clippedPct; double? get localAc2s; double? get baselineIqr2s; double? get baselineP95Over2s; double? get baselineP95Over10s; double? get driftIqrRatio; double? get driftP95Ratio; double? get drift10sRatio; double? get lpHfDb; double? get ulpLpDb; int? get blockMedianCrossings; double? get blockMedianTrendR2;
/// Create a copy of QcMetrics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QcMetricsCopyWith<QcMetrics> get copyWith => _$QcMetricsCopyWithImpl<QcMetrics>(this as QcMetrics, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QcMetrics;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QcMetrics&&(identical(other.issue, _this.issue) || other.issue == _this.issue)&&(identical(other.sampleCount, _this.sampleCount) || other.sampleCount == _this.sampleCount)&&(identical(other.finiteCount, _this.finiteCount) || other.finiteCount == _this.finiteCount)&&(identical(other.sampleRate, _this.sampleRate) || other.sampleRate == _this.sampleRate)&&(identical(other.durationS, _this.durationS) || other.durationS == _this.durationS)&&(identical(other.min, _this.min) || other.min == _this.min)&&(identical(other.max, _this.max) || other.max == _this.max)&&(identical(other.mean, _this.mean) || other.mean == _this.mean)&&(identical(other.rms, _this.rms) || other.rms == _this.rms)&&(identical(other.peakToPeak, _this.peakToPeak) || other.peakToPeak == _this.peakToPeak)&&(identical(other.allInteger, _this.allInteger) || other.allInteger == _this.allInteger)&&(identical(other.sameConsecutivePct, _this.sameConsecutivePct) || other.sameConsecutivePct == _this.sameConsecutivePct)&&(identical(other.clippedPct, _this.clippedPct) || other.clippedPct == _this.clippedPct)&&(identical(other.localAc2s, _this.localAc2s) || other.localAc2s == _this.localAc2s)&&(identical(other.baselineIqr2s, _this.baselineIqr2s) || other.baselineIqr2s == _this.baselineIqr2s)&&(identical(other.baselineP95Over2s, _this.baselineP95Over2s) || other.baselineP95Over2s == _this.baselineP95Over2s)&&(identical(other.baselineP95Over10s, _this.baselineP95Over10s) || other.baselineP95Over10s == _this.baselineP95Over10s)&&(identical(other.driftIqrRatio, _this.driftIqrRatio) || other.driftIqrRatio == _this.driftIqrRatio)&&(identical(other.driftP95Ratio, _this.driftP95Ratio) || other.driftP95Ratio == _this.driftP95Ratio)&&(identical(other.drift10sRatio, _this.drift10sRatio) || other.drift10sRatio == _this.drift10sRatio)&&(identical(other.lpHfDb, _this.lpHfDb) || other.lpHfDb == _this.lpHfDb)&&(identical(other.ulpLpDb, _this.ulpLpDb) || other.ulpLpDb == _this.ulpLpDb)&&(identical(other.blockMedianCrossings, _this.blockMedianCrossings) || other.blockMedianCrossings == _this.blockMedianCrossings)&&(identical(other.blockMedianTrendR2, _this.blockMedianTrendR2) || other.blockMedianTrendR2 == _this.blockMedianTrendR2));
}


@override
int get hashCode {
  final _this = this as QcMetrics;
  return Object.hashAll([runtimeType,_this.issue,_this.sampleCount,_this.finiteCount,_this.sampleRate,_this.durationS,_this.min,_this.max,_this.mean,_this.rms,_this.peakToPeak,_this.allInteger,_this.sameConsecutivePct,_this.clippedPct,_this.localAc2s,_this.baselineIqr2s,_this.baselineP95Over2s,_this.baselineP95Over10s,_this.driftIqrRatio,_this.driftP95Ratio,_this.drift10sRatio,_this.lpHfDb,_this.ulpLpDb,_this.blockMedianCrossings,_this.blockMedianTrendR2]);
}

@override
String toString() {
  final _this = this as QcMetrics;
  return 'QcMetrics(issue: ${_this.issue}, sampleCount: ${_this.sampleCount}, finiteCount: ${_this.finiteCount}, sampleRate: ${_this.sampleRate}, durationS: ${_this.durationS}, min: ${_this.min}, max: ${_this.max}, mean: ${_this.mean}, rms: ${_this.rms}, peakToPeak: ${_this.peakToPeak}, allInteger: ${_this.allInteger}, sameConsecutivePct: ${_this.sameConsecutivePct}, clippedPct: ${_this.clippedPct}, localAc2s: ${_this.localAc2s}, baselineIqr2s: ${_this.baselineIqr2s}, baselineP95Over2s: ${_this.baselineP95Over2s}, baselineP95Over10s: ${_this.baselineP95Over10s}, driftIqrRatio: ${_this.driftIqrRatio}, driftP95Ratio: ${_this.driftP95Ratio}, drift10sRatio: ${_this.drift10sRatio}, lpHfDb: ${_this.lpHfDb}, ulpLpDb: ${_this.ulpLpDb}, blockMedianCrossings: ${_this.blockMedianCrossings}, blockMedianTrendR2: ${_this.blockMedianTrendR2})';
}


}

/// @nodoc
abstract mixin class $QcMetricsCopyWith<$Res>  {
  factory $QcMetricsCopyWith(QcMetrics value, $Res Function(QcMetrics) _then) = _$QcMetricsCopyWithImpl;
@useResult
$Res call({
 QcReason? issue, int sampleCount, int finiteCount, double sampleRate, double durationS, double? min, double? max, double? mean, double? rms, double? peakToPeak, bool allInteger, double sameConsecutivePct, double clippedPct, double? localAc2s, double? baselineIqr2s, double? baselineP95Over2s, double? baselineP95Over10s, double? driftIqrRatio, double? driftP95Ratio, double? drift10sRatio, double? lpHfDb, double? ulpLpDb, int? blockMedianCrossings, double? blockMedianTrendR2
});




}
/// @nodoc
class _$QcMetricsCopyWithImpl<$Res>
    implements $QcMetricsCopyWith<$Res> {
  _$QcMetricsCopyWithImpl(this._self, this._then);

  final QcMetrics _self;
  final $Res Function(QcMetrics) _then;

/// Create a copy of QcMetrics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? issue = freezed,Object? sampleCount = null,Object? finiteCount = null,Object? sampleRate = null,Object? durationS = null,Object? min = freezed,Object? max = freezed,Object? mean = freezed,Object? rms = freezed,Object? peakToPeak = freezed,Object? allInteger = null,Object? sameConsecutivePct = null,Object? clippedPct = null,Object? localAc2s = freezed,Object? baselineIqr2s = freezed,Object? baselineP95Over2s = freezed,Object? baselineP95Over10s = freezed,Object? driftIqrRatio = freezed,Object? driftP95Ratio = freezed,Object? drift10sRatio = freezed,Object? lpHfDb = freezed,Object? ulpLpDb = freezed,Object? blockMedianCrossings = freezed,Object? blockMedianTrendR2 = freezed,}) {
  return _then(QcMetrics(
issue: freezed == issue ? _self.issue : issue // ignore: cast_nullable_to_non_nullable
as QcReason?,sampleCount: null == sampleCount ? _self.sampleCount : sampleCount // ignore: cast_nullable_to_non_nullable
as int,finiteCount: null == finiteCount ? _self.finiteCount : finiteCount // ignore: cast_nullable_to_non_nullable
as int,sampleRate: null == sampleRate ? _self.sampleRate : sampleRate // ignore: cast_nullable_to_non_nullable
as double,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,min: freezed == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double?,mean: freezed == mean ? _self.mean : mean // ignore: cast_nullable_to_non_nullable
as double?,rms: freezed == rms ? _self.rms : rms // ignore: cast_nullable_to_non_nullable
as double?,peakToPeak: freezed == peakToPeak ? _self.peakToPeak : peakToPeak // ignore: cast_nullable_to_non_nullable
as double?,allInteger: null == allInteger ? _self.allInteger : allInteger // ignore: cast_nullable_to_non_nullable
as bool,sameConsecutivePct: null == sameConsecutivePct ? _self.sameConsecutivePct : sameConsecutivePct // ignore: cast_nullable_to_non_nullable
as double,clippedPct: null == clippedPct ? _self.clippedPct : clippedPct // ignore: cast_nullable_to_non_nullable
as double,localAc2s: freezed == localAc2s ? _self.localAc2s : localAc2s // ignore: cast_nullable_to_non_nullable
as double?,baselineIqr2s: freezed == baselineIqr2s ? _self.baselineIqr2s : baselineIqr2s // ignore: cast_nullable_to_non_nullable
as double?,baselineP95Over2s: freezed == baselineP95Over2s ? _self.baselineP95Over2s : baselineP95Over2s // ignore: cast_nullable_to_non_nullable
as double?,baselineP95Over10s: freezed == baselineP95Over10s ? _self.baselineP95Over10s : baselineP95Over10s // ignore: cast_nullable_to_non_nullable
as double?,driftIqrRatio: freezed == driftIqrRatio ? _self.driftIqrRatio : driftIqrRatio // ignore: cast_nullable_to_non_nullable
as double?,driftP95Ratio: freezed == driftP95Ratio ? _self.driftP95Ratio : driftP95Ratio // ignore: cast_nullable_to_non_nullable
as double?,drift10sRatio: freezed == drift10sRatio ? _self.drift10sRatio : drift10sRatio // ignore: cast_nullable_to_non_nullable
as double?,lpHfDb: freezed == lpHfDb ? _self.lpHfDb : lpHfDb // ignore: cast_nullable_to_non_nullable
as double?,ulpLpDb: freezed == ulpLpDb ? _self.ulpLpDb : ulpLpDb // ignore: cast_nullable_to_non_nullable
as double?,blockMedianCrossings: freezed == blockMedianCrossings ? _self.blockMedianCrossings : blockMedianCrossings // ignore: cast_nullable_to_non_nullable
as int?,blockMedianTrendR2: freezed == blockMedianTrendR2 ? _self.blockMedianTrendR2 : blockMedianTrendR2 // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [QcMetrics].
extension QcMetricsPatterns on QcMetrics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QcMetrics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QcMetrics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QcMetrics value)  $default,){
final _that = this;
switch (_that) {
case _QcMetrics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QcMetrics value)?  $default,){
final _that = this;
switch (_that) {
case _QcMetrics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( QcReason? issue,  int sampleCount,  int finiteCount,  double sampleRate,  double durationS,  double? min,  double? max,  double? mean,  double? rms,  double? peakToPeak,  bool allInteger,  double sameConsecutivePct,  double clippedPct,  double? localAc2s,  double? baselineIqr2s,  double? baselineP95Over2s,  double? baselineP95Over10s,  double? driftIqrRatio,  double? driftP95Ratio,  double? drift10sRatio,  double? lpHfDb,  double? ulpLpDb,  int? blockMedianCrossings,  double? blockMedianTrendR2)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QcMetrics() when $default != null:
return $default(_that.issue,_that.sampleCount,_that.finiteCount,_that.sampleRate,_that.durationS,_that.min,_that.max,_that.mean,_that.rms,_that.peakToPeak,_that.allInteger,_that.sameConsecutivePct,_that.clippedPct,_that.localAc2s,_that.baselineIqr2s,_that.baselineP95Over2s,_that.baselineP95Over10s,_that.driftIqrRatio,_that.driftP95Ratio,_that.drift10sRatio,_that.lpHfDb,_that.ulpLpDb,_that.blockMedianCrossings,_that.blockMedianTrendR2);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( QcReason? issue,  int sampleCount,  int finiteCount,  double sampleRate,  double durationS,  double? min,  double? max,  double? mean,  double? rms,  double? peakToPeak,  bool allInteger,  double sameConsecutivePct,  double clippedPct,  double? localAc2s,  double? baselineIqr2s,  double? baselineP95Over2s,  double? baselineP95Over10s,  double? driftIqrRatio,  double? driftP95Ratio,  double? drift10sRatio,  double? lpHfDb,  double? ulpLpDb,  int? blockMedianCrossings,  double? blockMedianTrendR2)  $default,) {final _that = this;
switch (_that) {
case _QcMetrics():
return $default(_that.issue,_that.sampleCount,_that.finiteCount,_that.sampleRate,_that.durationS,_that.min,_that.max,_that.mean,_that.rms,_that.peakToPeak,_that.allInteger,_that.sameConsecutivePct,_that.clippedPct,_that.localAc2s,_that.baselineIqr2s,_that.baselineP95Over2s,_that.baselineP95Over10s,_that.driftIqrRatio,_that.driftP95Ratio,_that.drift10sRatio,_that.lpHfDb,_that.ulpLpDb,_that.blockMedianCrossings,_that.blockMedianTrendR2);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( QcReason? issue,  int sampleCount,  int finiteCount,  double sampleRate,  double durationS,  double? min,  double? max,  double? mean,  double? rms,  double? peakToPeak,  bool allInteger,  double sameConsecutivePct,  double clippedPct,  double? localAc2s,  double? baselineIqr2s,  double? baselineP95Over2s,  double? baselineP95Over10s,  double? driftIqrRatio,  double? driftP95Ratio,  double? drift10sRatio,  double? lpHfDb,  double? ulpLpDb,  int? blockMedianCrossings,  double? blockMedianTrendR2)?  $default,) {final _that = this;
switch (_that) {
case _QcMetrics() when $default != null:
return $default(_that.issue,_that.sampleCount,_that.finiteCount,_that.sampleRate,_that.durationS,_that.min,_that.max,_that.mean,_that.rms,_that.peakToPeak,_that.allInteger,_that.sameConsecutivePct,_that.clippedPct,_that.localAc2s,_that.baselineIqr2s,_that.baselineP95Over2s,_that.baselineP95Over10s,_that.driftIqrRatio,_that.driftP95Ratio,_that.drift10sRatio,_that.lpHfDb,_that.ulpLpDb,_that.blockMedianCrossings,_that.blockMedianTrendR2);case _:
  return null;

}
}

}

/// @nodoc


class _QcMetrics implements QcMetrics {
  const _QcMetrics({required this.issue, required this.sampleCount, required this.finiteCount, required this.sampleRate, required this.durationS, required this.min, required this.max, required this.mean, required this.rms, required this.peakToPeak, required this.allInteger, required this.sameConsecutivePct, required this.clippedPct, required this.localAc2s, required this.baselineIqr2s, required this.baselineP95Over2s, required this.baselineP95Over10s, required this.driftIqrRatio, required this.driftP95Ratio, required this.drift10sRatio, required this.lpHfDb, required this.ulpLpDb, required this.blockMedianCrossings, required this.blockMedianTrendR2});
  

@override final  QcReason? issue;
@override final  int sampleCount;
@override final  int finiteCount;
@override final  double sampleRate;
@override final  double durationS;
@override final  double? min;
@override final  double? max;
@override final  double? mean;
@override final  double? rms;
@override final  double? peakToPeak;
@override final  bool allInteger;
@override final  double sameConsecutivePct;
@override final  double clippedPct;
@override final  double? localAc2s;
@override final  double? baselineIqr2s;
@override final  double? baselineP95Over2s;
@override final  double? baselineP95Over10s;
@override final  double? driftIqrRatio;
@override final  double? driftP95Ratio;
@override final  double? drift10sRatio;
@override final  double? lpHfDb;
@override final  double? ulpLpDb;
@override final  int? blockMedianCrossings;
@override final  double? blockMedianTrendR2;

/// Create a copy of QcMetrics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QcMetricsCopyWith<_QcMetrics> get copyWith => __$QcMetricsCopyWithImpl<_QcMetrics>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QcMetrics&&(identical(other.issue, issue) || other.issue == issue)&&(identical(other.sampleCount, sampleCount) || other.sampleCount == sampleCount)&&(identical(other.finiteCount, finiteCount) || other.finiteCount == finiteCount)&&(identical(other.sampleRate, sampleRate) || other.sampleRate == sampleRate)&&(identical(other.durationS, durationS) || other.durationS == durationS)&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max)&&(identical(other.mean, mean) || other.mean == mean)&&(identical(other.rms, rms) || other.rms == rms)&&(identical(other.peakToPeak, peakToPeak) || other.peakToPeak == peakToPeak)&&(identical(other.allInteger, allInteger) || other.allInteger == allInteger)&&(identical(other.sameConsecutivePct, sameConsecutivePct) || other.sameConsecutivePct == sameConsecutivePct)&&(identical(other.clippedPct, clippedPct) || other.clippedPct == clippedPct)&&(identical(other.localAc2s, localAc2s) || other.localAc2s == localAc2s)&&(identical(other.baselineIqr2s, baselineIqr2s) || other.baselineIqr2s == baselineIqr2s)&&(identical(other.baselineP95Over2s, baselineP95Over2s) || other.baselineP95Over2s == baselineP95Over2s)&&(identical(other.baselineP95Over10s, baselineP95Over10s) || other.baselineP95Over10s == baselineP95Over10s)&&(identical(other.driftIqrRatio, driftIqrRatio) || other.driftIqrRatio == driftIqrRatio)&&(identical(other.driftP95Ratio, driftP95Ratio) || other.driftP95Ratio == driftP95Ratio)&&(identical(other.drift10sRatio, drift10sRatio) || other.drift10sRatio == drift10sRatio)&&(identical(other.lpHfDb, lpHfDb) || other.lpHfDb == lpHfDb)&&(identical(other.ulpLpDb, ulpLpDb) || other.ulpLpDb == ulpLpDb)&&(identical(other.blockMedianCrossings, blockMedianCrossings) || other.blockMedianCrossings == blockMedianCrossings)&&(identical(other.blockMedianTrendR2, blockMedianTrendR2) || other.blockMedianTrendR2 == blockMedianTrendR2));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,issue,sampleCount,finiteCount,sampleRate,durationS,min,max,mean,rms,peakToPeak,allInteger,sameConsecutivePct,clippedPct,localAc2s,baselineIqr2s,baselineP95Over2s,baselineP95Over10s,driftIqrRatio,driftP95Ratio,drift10sRatio,lpHfDb,ulpLpDb,blockMedianCrossings,blockMedianTrendR2]);
}

@override
String toString() {
    return 'QcMetrics(issue: $issue, sampleCount: $sampleCount, finiteCount: $finiteCount, sampleRate: $sampleRate, durationS: $durationS, min: $min, max: $max, mean: $mean, rms: $rms, peakToPeak: $peakToPeak, allInteger: $allInteger, sameConsecutivePct: $sameConsecutivePct, clippedPct: $clippedPct, localAc2s: $localAc2s, baselineIqr2s: $baselineIqr2s, baselineP95Over2s: $baselineP95Over2s, baselineP95Over10s: $baselineP95Over10s, driftIqrRatio: $driftIqrRatio, driftP95Ratio: $driftP95Ratio, drift10sRatio: $drift10sRatio, lpHfDb: $lpHfDb, ulpLpDb: $ulpLpDb, blockMedianCrossings: $blockMedianCrossings, blockMedianTrendR2: $blockMedianTrendR2)';
}


}

/// @nodoc
abstract mixin class _$QcMetricsCopyWith<$Res> implements $QcMetricsCopyWith<$Res> {
  factory _$QcMetricsCopyWith(_QcMetrics value, $Res Function(_QcMetrics) _then) = __$QcMetricsCopyWithImpl;
@override @useResult
$Res call({
 QcReason? issue, int sampleCount, int finiteCount, double sampleRate, double durationS, double? min, double? max, double? mean, double? rms, double? peakToPeak, bool allInteger, double sameConsecutivePct, double clippedPct, double? localAc2s, double? baselineIqr2s, double? baselineP95Over2s, double? baselineP95Over10s, double? driftIqrRatio, double? driftP95Ratio, double? drift10sRatio, double? lpHfDb, double? ulpLpDb, int? blockMedianCrossings, double? blockMedianTrendR2
});




}
/// @nodoc
class __$QcMetricsCopyWithImpl<$Res>
    implements _$QcMetricsCopyWith<$Res> {
  __$QcMetricsCopyWithImpl(this._self, this._then);

  final _QcMetrics _self;
  final $Res Function(_QcMetrics) _then;

/// Create a copy of QcMetrics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? issue = freezed,Object? sampleCount = null,Object? finiteCount = null,Object? sampleRate = null,Object? durationS = null,Object? min = freezed,Object? max = freezed,Object? mean = freezed,Object? rms = freezed,Object? peakToPeak = freezed,Object? allInteger = null,Object? sameConsecutivePct = null,Object? clippedPct = null,Object? localAc2s = freezed,Object? baselineIqr2s = freezed,Object? baselineP95Over2s = freezed,Object? baselineP95Over10s = freezed,Object? driftIqrRatio = freezed,Object? driftP95Ratio = freezed,Object? drift10sRatio = freezed,Object? lpHfDb = freezed,Object? ulpLpDb = freezed,Object? blockMedianCrossings = freezed,Object? blockMedianTrendR2 = freezed,}) {
  return _then(_QcMetrics(
issue: freezed == issue ? _self.issue : issue // ignore: cast_nullable_to_non_nullable
as QcReason?,sampleCount: null == sampleCount ? _self.sampleCount : sampleCount // ignore: cast_nullable_to_non_nullable
as int,finiteCount: null == finiteCount ? _self.finiteCount : finiteCount // ignore: cast_nullable_to_non_nullable
as int,sampleRate: null == sampleRate ? _self.sampleRate : sampleRate // ignore: cast_nullable_to_non_nullable
as double,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,min: freezed == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double?,max: freezed == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double?,mean: freezed == mean ? _self.mean : mean // ignore: cast_nullable_to_non_nullable
as double?,rms: freezed == rms ? _self.rms : rms // ignore: cast_nullable_to_non_nullable
as double?,peakToPeak: freezed == peakToPeak ? _self.peakToPeak : peakToPeak // ignore: cast_nullable_to_non_nullable
as double?,allInteger: null == allInteger ? _self.allInteger : allInteger // ignore: cast_nullable_to_non_nullable
as bool,sameConsecutivePct: null == sameConsecutivePct ? _self.sameConsecutivePct : sameConsecutivePct // ignore: cast_nullable_to_non_nullable
as double,clippedPct: null == clippedPct ? _self.clippedPct : clippedPct // ignore: cast_nullable_to_non_nullable
as double,localAc2s: freezed == localAc2s ? _self.localAc2s : localAc2s // ignore: cast_nullable_to_non_nullable
as double?,baselineIqr2s: freezed == baselineIqr2s ? _self.baselineIqr2s : baselineIqr2s // ignore: cast_nullable_to_non_nullable
as double?,baselineP95Over2s: freezed == baselineP95Over2s ? _self.baselineP95Over2s : baselineP95Over2s // ignore: cast_nullable_to_non_nullable
as double?,baselineP95Over10s: freezed == baselineP95Over10s ? _self.baselineP95Over10s : baselineP95Over10s // ignore: cast_nullable_to_non_nullable
as double?,driftIqrRatio: freezed == driftIqrRatio ? _self.driftIqrRatio : driftIqrRatio // ignore: cast_nullable_to_non_nullable
as double?,driftP95Ratio: freezed == driftP95Ratio ? _self.driftP95Ratio : driftP95Ratio // ignore: cast_nullable_to_non_nullable
as double?,drift10sRatio: freezed == drift10sRatio ? _self.drift10sRatio : drift10sRatio // ignore: cast_nullable_to_non_nullable
as double?,lpHfDb: freezed == lpHfDb ? _self.lpHfDb : lpHfDb // ignore: cast_nullable_to_non_nullable
as double?,ulpLpDb: freezed == ulpLpDb ? _self.ulpLpDb : ulpLpDb // ignore: cast_nullable_to_non_nullable
as double?,blockMedianCrossings: freezed == blockMedianCrossings ? _self.blockMedianCrossings : blockMedianCrossings // ignore: cast_nullable_to_non_nullable
as int?,blockMedianTrendR2: freezed == blockMedianTrendR2 ? _self.blockMedianTrendR2 : blockMedianTrendR2 // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$ChannelSourceInfo {

 ChannelSourceMode get mode; String get name; String get protocol; String get endpoint; List<String> get files; double? get latencyS;
/// Create a copy of ChannelSourceInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelSourceInfoCopyWith<ChannelSourceInfo> get copyWith => _$ChannelSourceInfoCopyWithImpl<ChannelSourceInfo>(this as ChannelSourceInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelSourceInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelSourceInfo&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.protocol, _this.protocol) || other.protocol == _this.protocol)&&(identical(other.endpoint, _this.endpoint) || other.endpoint == _this.endpoint)&&const DeepCollectionEquality().equals(other.files, _this.files)&&(identical(other.latencyS, _this.latencyS) || other.latencyS == _this.latencyS));
}


@override
int get hashCode {
  final _this = this as ChannelSourceInfo;
  return Object.hash(runtimeType,_this.mode,_this.name,_this.protocol,_this.endpoint,const DeepCollectionEquality().hash(_this.files),_this.latencyS);
}

@override
String toString() {
  final _this = this as ChannelSourceInfo;
  return 'ChannelSourceInfo(mode: ${_this.mode}, name: ${_this.name}, protocol: ${_this.protocol}, endpoint: ${_this.endpoint}, files: ${_this.files}, latencyS: ${_this.latencyS})';
}


}

/// @nodoc
abstract mixin class $ChannelSourceInfoCopyWith<$Res>  {
  factory $ChannelSourceInfoCopyWith(ChannelSourceInfo value, $Res Function(ChannelSourceInfo) _then) = _$ChannelSourceInfoCopyWithImpl;
@useResult
$Res call({
 ChannelSourceMode mode, String name, String protocol, String endpoint, List<String> files, double? latencyS
});




}
/// @nodoc
class _$ChannelSourceInfoCopyWithImpl<$Res>
    implements $ChannelSourceInfoCopyWith<$Res> {
  _$ChannelSourceInfoCopyWithImpl(this._self, this._then);

  final ChannelSourceInfo _self;
  final $Res Function(ChannelSourceInfo) _then;

/// Create a copy of ChannelSourceInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? name = null,Object? protocol = null,Object? endpoint = null,Object? files = null,Object? latencyS = freezed,}) {
  return _then(ChannelSourceInfo(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ChannelSourceMode,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as String,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<String>,latencyS: freezed == latencyS ? _self.latencyS : latencyS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelSourceInfo].
extension ChannelSourceInfoPatterns on ChannelSourceInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelSourceInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelSourceInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelSourceInfo value)  $default,){
final _that = this;
switch (_that) {
case _ChannelSourceInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelSourceInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelSourceInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ChannelSourceMode mode,  String name,  String protocol,  String endpoint,  List<String> files,  double? latencyS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelSourceInfo() when $default != null:
return $default(_that.mode,_that.name,_that.protocol,_that.endpoint,_that.files,_that.latencyS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ChannelSourceMode mode,  String name,  String protocol,  String endpoint,  List<String> files,  double? latencyS)  $default,) {final _that = this;
switch (_that) {
case _ChannelSourceInfo():
return $default(_that.mode,_that.name,_that.protocol,_that.endpoint,_that.files,_that.latencyS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ChannelSourceMode mode,  String name,  String protocol,  String endpoint,  List<String> files,  double? latencyS)?  $default,) {final _that = this;
switch (_that) {
case _ChannelSourceInfo() when $default != null:
return $default(_that.mode,_that.name,_that.protocol,_that.endpoint,_that.files,_that.latencyS);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelSourceInfo implements ChannelSourceInfo {
  const _ChannelSourceInfo({required this.mode, required this.name, required this.protocol, required this.endpoint, required this.files, required this.latencyS});
  

@override final  ChannelSourceMode mode;
@override final  String name;
@override final  String protocol;
@override final  String endpoint;
@override final  List<String> files;
@override final  double? latencyS;

/// Create a copy of ChannelSourceInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelSourceInfoCopyWith<_ChannelSourceInfo> get copyWith => __$ChannelSourceInfoCopyWithImpl<_ChannelSourceInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelSourceInfo&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.name, name) || other.name == name)&&(identical(other.protocol, protocol) || other.protocol == protocol)&&(identical(other.endpoint, endpoint) || other.endpoint == endpoint)&&const DeepCollectionEquality().equals(other.files, files)&&(identical(other.latencyS, latencyS) || other.latencyS == latencyS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,name,protocol,endpoint,const DeepCollectionEquality().hash(files),latencyS);
}

@override
String toString() {
    return 'ChannelSourceInfo(mode: $mode, name: $name, protocol: $protocol, endpoint: $endpoint, files: $files, latencyS: $latencyS)';
}


}

/// @nodoc
abstract mixin class _$ChannelSourceInfoCopyWith<$Res> implements $ChannelSourceInfoCopyWith<$Res> {
  factory _$ChannelSourceInfoCopyWith(_ChannelSourceInfo value, $Res Function(_ChannelSourceInfo) _then) = __$ChannelSourceInfoCopyWithImpl;
@override @useResult
$Res call({
 ChannelSourceMode mode, String name, String protocol, String endpoint, List<String> files, double? latencyS
});




}
/// @nodoc
class __$ChannelSourceInfoCopyWithImpl<$Res>
    implements _$ChannelSourceInfoCopyWith<$Res> {
  __$ChannelSourceInfoCopyWithImpl(this._self, this._then);

  final _ChannelSourceInfo _self;
  final $Res Function(_ChannelSourceInfo) _then;

/// Create a copy of ChannelSourceInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? name = null,Object? protocol = null,Object? endpoint = null,Object? files = null,Object? latencyS = freezed,}) {
  return _then(_ChannelSourceInfo(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ChannelSourceMode,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as String,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<String>,latencyS: freezed == latencyS ? _self.latencyS : latencyS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$ChannelBufferInfo {

 double? get start; double? get end; double get durationS; int get segments; int get gaps; int get samples; double? get inspectT0; double? get inspectT1;
/// Create a copy of ChannelBufferInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelBufferInfoCopyWith<ChannelBufferInfo> get copyWith => _$ChannelBufferInfoCopyWithImpl<ChannelBufferInfo>(this as ChannelBufferInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelBufferInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelBufferInfo&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.durationS, _this.durationS) || other.durationS == _this.durationS)&&(identical(other.segments, _this.segments) || other.segments == _this.segments)&&(identical(other.gaps, _this.gaps) || other.gaps == _this.gaps)&&(identical(other.samples, _this.samples) || other.samples == _this.samples)&&(identical(other.inspectT0, _this.inspectT0) || other.inspectT0 == _this.inspectT0)&&(identical(other.inspectT1, _this.inspectT1) || other.inspectT1 == _this.inspectT1));
}


@override
int get hashCode {
  final _this = this as ChannelBufferInfo;
  return Object.hash(runtimeType,_this.start,_this.end,_this.durationS,_this.segments,_this.gaps,_this.samples,_this.inspectT0,_this.inspectT1);
}

@override
String toString() {
  final _this = this as ChannelBufferInfo;
  return 'ChannelBufferInfo(start: ${_this.start}, end: ${_this.end}, durationS: ${_this.durationS}, segments: ${_this.segments}, gaps: ${_this.gaps}, samples: ${_this.samples}, inspectT0: ${_this.inspectT0}, inspectT1: ${_this.inspectT1})';
}


}

/// @nodoc
abstract mixin class $ChannelBufferInfoCopyWith<$Res>  {
  factory $ChannelBufferInfoCopyWith(ChannelBufferInfo value, $Res Function(ChannelBufferInfo) _then) = _$ChannelBufferInfoCopyWithImpl;
@useResult
$Res call({
 double? start, double? end, double durationS, int segments, int gaps, int samples, double? inspectT0, double? inspectT1
});




}
/// @nodoc
class _$ChannelBufferInfoCopyWithImpl<$Res>
    implements $ChannelBufferInfoCopyWith<$Res> {
  _$ChannelBufferInfoCopyWithImpl(this._self, this._then);

  final ChannelBufferInfo _self;
  final $Res Function(ChannelBufferInfo) _then;

/// Create a copy of ChannelBufferInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = freezed,Object? end = freezed,Object? durationS = null,Object? segments = null,Object? gaps = null,Object? samples = null,Object? inspectT0 = freezed,Object? inspectT1 = freezed,}) {
  return _then(ChannelBufferInfo(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,segments: null == segments ? _self.segments : segments // ignore: cast_nullable_to_non_nullable
as int,gaps: null == gaps ? _self.gaps : gaps // ignore: cast_nullable_to_non_nullable
as int,samples: null == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as int,inspectT0: freezed == inspectT0 ? _self.inspectT0 : inspectT0 // ignore: cast_nullable_to_non_nullable
as double?,inspectT1: freezed == inspectT1 ? _self.inspectT1 : inspectT1 // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelBufferInfo].
extension ChannelBufferInfoPatterns on ChannelBufferInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelBufferInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelBufferInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelBufferInfo value)  $default,){
final _that = this;
switch (_that) {
case _ChannelBufferInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelBufferInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelBufferInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? start,  double? end,  double durationS,  int segments,  int gaps,  int samples,  double? inspectT0,  double? inspectT1)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelBufferInfo() when $default != null:
return $default(_that.start,_that.end,_that.durationS,_that.segments,_that.gaps,_that.samples,_that.inspectT0,_that.inspectT1);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? start,  double? end,  double durationS,  int segments,  int gaps,  int samples,  double? inspectT0,  double? inspectT1)  $default,) {final _that = this;
switch (_that) {
case _ChannelBufferInfo():
return $default(_that.start,_that.end,_that.durationS,_that.segments,_that.gaps,_that.samples,_that.inspectT0,_that.inspectT1);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? start,  double? end,  double durationS,  int segments,  int gaps,  int samples,  double? inspectT0,  double? inspectT1)?  $default,) {final _that = this;
switch (_that) {
case _ChannelBufferInfo() when $default != null:
return $default(_that.start,_that.end,_that.durationS,_that.segments,_that.gaps,_that.samples,_that.inspectT0,_that.inspectT1);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelBufferInfo implements ChannelBufferInfo {
  const _ChannelBufferInfo({required this.start, required this.end, required this.durationS, required this.segments, required this.gaps, required this.samples, required this.inspectT0, required this.inspectT1});
  

@override final  double? start;
@override final  double? end;
@override final  double durationS;
@override final  int segments;
@override final  int gaps;
@override final  int samples;
@override final  double? inspectT0;
@override final  double? inspectT1;

/// Create a copy of ChannelBufferInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelBufferInfoCopyWith<_ChannelBufferInfo> get copyWith => __$ChannelBufferInfoCopyWithImpl<_ChannelBufferInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelBufferInfo&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.durationS, durationS) || other.durationS == durationS)&&(identical(other.segments, segments) || other.segments == segments)&&(identical(other.gaps, gaps) || other.gaps == gaps)&&(identical(other.samples, samples) || other.samples == samples)&&(identical(other.inspectT0, inspectT0) || other.inspectT0 == inspectT0)&&(identical(other.inspectT1, inspectT1) || other.inspectT1 == inspectT1));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,end,durationS,segments,gaps,samples,inspectT0,inspectT1);
}

@override
String toString() {
    return 'ChannelBufferInfo(start: $start, end: $end, durationS: $durationS, segments: $segments, gaps: $gaps, samples: $samples, inspectT0: $inspectT0, inspectT1: $inspectT1)';
}


}

/// @nodoc
abstract mixin class _$ChannelBufferInfoCopyWith<$Res> implements $ChannelBufferInfoCopyWith<$Res> {
  factory _$ChannelBufferInfoCopyWith(_ChannelBufferInfo value, $Res Function(_ChannelBufferInfo) _then) = __$ChannelBufferInfoCopyWithImpl;
@override @useResult
$Res call({
 double? start, double? end, double durationS, int segments, int gaps, int samples, double? inspectT0, double? inspectT1
});




}
/// @nodoc
class __$ChannelBufferInfoCopyWithImpl<$Res>
    implements _$ChannelBufferInfoCopyWith<$Res> {
  __$ChannelBufferInfoCopyWithImpl(this._self, this._then);

  final _ChannelBufferInfo _self;
  final $Res Function(_ChannelBufferInfo) _then;

/// Create a copy of ChannelBufferInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = freezed,Object? end = freezed,Object? durationS = null,Object? segments = null,Object? gaps = null,Object? samples = null,Object? inspectT0 = freezed,Object? inspectT1 = freezed,}) {
  return _then(_ChannelBufferInfo(
start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,segments: null == segments ? _self.segments : segments // ignore: cast_nullable_to_non_nullable
as int,gaps: null == gaps ? _self.gaps : gaps // ignore: cast_nullable_to_non_nullable
as int,samples: null == samples ? _self.samples : samples // ignore: cast_nullable_to_non_nullable
as int,inspectT0: freezed == inspectT0 ? _self.inspectT0 : inspectT0 // ignore: cast_nullable_to_non_nullable
as double?,inspectT1: freezed == inspectT1 ? _self.inspectT1 : inspectT1 // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$ChannelResponseDetails {

 ResponseMatchStatus get status; String get format; String get sourceFile; double? get sensitivity; double? get sensitivityFreq; String get inputUnits; double? get epochStart; double? get epochEnd; int get stageCount; bool get hasPaz; int get zerosCount; int get polesCount; double? get normalizationA0; List<ResponseEpochSpan> get availableEpochs; bool get temporary;
/// Create a copy of ChannelResponseDetails
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelResponseDetailsCopyWith<ChannelResponseDetails> get copyWith => _$ChannelResponseDetailsCopyWithImpl<ChannelResponseDetails>(this as ChannelResponseDetails, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelResponseDetails;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelResponseDetails&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.sourceFile, _this.sourceFile) || other.sourceFile == _this.sourceFile)&&(identical(other.sensitivity, _this.sensitivity) || other.sensitivity == _this.sensitivity)&&(identical(other.sensitivityFreq, _this.sensitivityFreq) || other.sensitivityFreq == _this.sensitivityFreq)&&(identical(other.inputUnits, _this.inputUnits) || other.inputUnits == _this.inputUnits)&&(identical(other.epochStart, _this.epochStart) || other.epochStart == _this.epochStart)&&(identical(other.epochEnd, _this.epochEnd) || other.epochEnd == _this.epochEnd)&&(identical(other.stageCount, _this.stageCount) || other.stageCount == _this.stageCount)&&(identical(other.hasPaz, _this.hasPaz) || other.hasPaz == _this.hasPaz)&&(identical(other.zerosCount, _this.zerosCount) || other.zerosCount == _this.zerosCount)&&(identical(other.polesCount, _this.polesCount) || other.polesCount == _this.polesCount)&&(identical(other.normalizationA0, _this.normalizationA0) || other.normalizationA0 == _this.normalizationA0)&&const DeepCollectionEquality().equals(other.availableEpochs, _this.availableEpochs)&&(identical(other.temporary, _this.temporary) || other.temporary == _this.temporary));
}


@override
int get hashCode {
  final _this = this as ChannelResponseDetails;
  return Object.hash(runtimeType,_this.status,_this.format,_this.sourceFile,_this.sensitivity,_this.sensitivityFreq,_this.inputUnits,_this.epochStart,_this.epochEnd,_this.stageCount,_this.hasPaz,_this.zerosCount,_this.polesCount,_this.normalizationA0,const DeepCollectionEquality().hash(_this.availableEpochs),_this.temporary);
}

@override
String toString() {
  final _this = this as ChannelResponseDetails;
  return 'ChannelResponseDetails(status: ${_this.status}, format: ${_this.format}, sourceFile: ${_this.sourceFile}, sensitivity: ${_this.sensitivity}, sensitivityFreq: ${_this.sensitivityFreq}, inputUnits: ${_this.inputUnits}, epochStart: ${_this.epochStart}, epochEnd: ${_this.epochEnd}, stageCount: ${_this.stageCount}, hasPaz: ${_this.hasPaz}, zerosCount: ${_this.zerosCount}, polesCount: ${_this.polesCount}, normalizationA0: ${_this.normalizationA0}, availableEpochs: ${_this.availableEpochs}, temporary: ${_this.temporary})';
}


}

/// @nodoc
abstract mixin class $ChannelResponseDetailsCopyWith<$Res>  {
  factory $ChannelResponseDetailsCopyWith(ChannelResponseDetails value, $Res Function(ChannelResponseDetails) _then) = _$ChannelResponseDetailsCopyWithImpl;
@useResult
$Res call({
 ResponseMatchStatus status, String format, String sourceFile, double? sensitivity, double? sensitivityFreq, String inputUnits, double? epochStart, double? epochEnd, int stageCount, bool hasPaz, int zerosCount, int polesCount, double? normalizationA0, List<ResponseEpochSpan> availableEpochs, bool temporary
});




}
/// @nodoc
class _$ChannelResponseDetailsCopyWithImpl<$Res>
    implements $ChannelResponseDetailsCopyWith<$Res> {
  _$ChannelResponseDetailsCopyWithImpl(this._self, this._then);

  final ChannelResponseDetails _self;
  final $Res Function(ChannelResponseDetails) _then;

/// Create a copy of ChannelResponseDetails
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? format = null,Object? sourceFile = null,Object? sensitivity = freezed,Object? sensitivityFreq = freezed,Object? inputUnits = null,Object? epochStart = freezed,Object? epochEnd = freezed,Object? stageCount = null,Object? hasPaz = null,Object? zerosCount = null,Object? polesCount = null,Object? normalizationA0 = freezed,Object? availableEpochs = null,Object? temporary = null,}) {
  return _then(ChannelResponseDetails(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ResponseMatchStatus,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,sensitivityFreq: freezed == sensitivityFreq ? _self.sensitivityFreq : sensitivityFreq // ignore: cast_nullable_to_non_nullable
as double?,inputUnits: null == inputUnits ? _self.inputUnits : inputUnits // ignore: cast_nullable_to_non_nullable
as String,epochStart: freezed == epochStart ? _self.epochStart : epochStart // ignore: cast_nullable_to_non_nullable
as double?,epochEnd: freezed == epochEnd ? _self.epochEnd : epochEnd // ignore: cast_nullable_to_non_nullable
as double?,stageCount: null == stageCount ? _self.stageCount : stageCount // ignore: cast_nullable_to_non_nullable
as int,hasPaz: null == hasPaz ? _self.hasPaz : hasPaz // ignore: cast_nullable_to_non_nullable
as bool,zerosCount: null == zerosCount ? _self.zerosCount : zerosCount // ignore: cast_nullable_to_non_nullable
as int,polesCount: null == polesCount ? _self.polesCount : polesCount // ignore: cast_nullable_to_non_nullable
as int,normalizationA0: freezed == normalizationA0 ? _self.normalizationA0 : normalizationA0 // ignore: cast_nullable_to_non_nullable
as double?,availableEpochs: null == availableEpochs ? _self.availableEpochs : availableEpochs // ignore: cast_nullable_to_non_nullable
as List<ResponseEpochSpan>,temporary: null == temporary ? _self.temporary : temporary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelResponseDetails].
extension ChannelResponseDetailsPatterns on ChannelResponseDetails {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelResponseDetails value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelResponseDetails() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelResponseDetails value)  $default,){
final _that = this;
switch (_that) {
case _ChannelResponseDetails():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelResponseDetails value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelResponseDetails() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ResponseMatchStatus status,  String format,  String sourceFile,  double? sensitivity,  double? sensitivityFreq,  String inputUnits,  double? epochStart,  double? epochEnd,  int stageCount,  bool hasPaz,  int zerosCount,  int polesCount,  double? normalizationA0,  List<ResponseEpochSpan> availableEpochs,  bool temporary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelResponseDetails() when $default != null:
return $default(_that.status,_that.format,_that.sourceFile,_that.sensitivity,_that.sensitivityFreq,_that.inputUnits,_that.epochStart,_that.epochEnd,_that.stageCount,_that.hasPaz,_that.zerosCount,_that.polesCount,_that.normalizationA0,_that.availableEpochs,_that.temporary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ResponseMatchStatus status,  String format,  String sourceFile,  double? sensitivity,  double? sensitivityFreq,  String inputUnits,  double? epochStart,  double? epochEnd,  int stageCount,  bool hasPaz,  int zerosCount,  int polesCount,  double? normalizationA0,  List<ResponseEpochSpan> availableEpochs,  bool temporary)  $default,) {final _that = this;
switch (_that) {
case _ChannelResponseDetails():
return $default(_that.status,_that.format,_that.sourceFile,_that.sensitivity,_that.sensitivityFreq,_that.inputUnits,_that.epochStart,_that.epochEnd,_that.stageCount,_that.hasPaz,_that.zerosCount,_that.polesCount,_that.normalizationA0,_that.availableEpochs,_that.temporary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ResponseMatchStatus status,  String format,  String sourceFile,  double? sensitivity,  double? sensitivityFreq,  String inputUnits,  double? epochStart,  double? epochEnd,  int stageCount,  bool hasPaz,  int zerosCount,  int polesCount,  double? normalizationA0,  List<ResponseEpochSpan> availableEpochs,  bool temporary)?  $default,) {final _that = this;
switch (_that) {
case _ChannelResponseDetails() when $default != null:
return $default(_that.status,_that.format,_that.sourceFile,_that.sensitivity,_that.sensitivityFreq,_that.inputUnits,_that.epochStart,_that.epochEnd,_that.stageCount,_that.hasPaz,_that.zerosCount,_that.polesCount,_that.normalizationA0,_that.availableEpochs,_that.temporary);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelResponseDetails implements ChannelResponseDetails {
  const _ChannelResponseDetails({required this.status, required this.format, required this.sourceFile, required this.sensitivity, required this.sensitivityFreq, required this.inputUnits, required this.epochStart, required this.epochEnd, required this.stageCount, required this.hasPaz, required this.zerosCount, required this.polesCount, required this.normalizationA0, required this.availableEpochs, required this.temporary});
  

@override final  ResponseMatchStatus status;
@override final  String format;
@override final  String sourceFile;
@override final  double? sensitivity;
@override final  double? sensitivityFreq;
@override final  String inputUnits;
@override final  double? epochStart;
@override final  double? epochEnd;
@override final  int stageCount;
@override final  bool hasPaz;
@override final  int zerosCount;
@override final  int polesCount;
@override final  double? normalizationA0;
@override final  List<ResponseEpochSpan> availableEpochs;
@override final  bool temporary;

/// Create a copy of ChannelResponseDetails
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelResponseDetailsCopyWith<_ChannelResponseDetails> get copyWith => __$ChannelResponseDetailsCopyWithImpl<_ChannelResponseDetails>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelResponseDetails&&(identical(other.status, status) || other.status == status)&&(identical(other.format, format) || other.format == format)&&(identical(other.sourceFile, sourceFile) || other.sourceFile == sourceFile)&&(identical(other.sensitivity, sensitivity) || other.sensitivity == sensitivity)&&(identical(other.sensitivityFreq, sensitivityFreq) || other.sensitivityFreq == sensitivityFreq)&&(identical(other.inputUnits, inputUnits) || other.inputUnits == inputUnits)&&(identical(other.epochStart, epochStart) || other.epochStart == epochStart)&&(identical(other.epochEnd, epochEnd) || other.epochEnd == epochEnd)&&(identical(other.stageCount, stageCount) || other.stageCount == stageCount)&&(identical(other.hasPaz, hasPaz) || other.hasPaz == hasPaz)&&(identical(other.zerosCount, zerosCount) || other.zerosCount == zerosCount)&&(identical(other.polesCount, polesCount) || other.polesCount == polesCount)&&(identical(other.normalizationA0, normalizationA0) || other.normalizationA0 == normalizationA0)&&const DeepCollectionEquality().equals(other.availableEpochs, availableEpochs)&&(identical(other.temporary, temporary) || other.temporary == temporary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,format,sourceFile,sensitivity,sensitivityFreq,inputUnits,epochStart,epochEnd,stageCount,hasPaz,zerosCount,polesCount,normalizationA0,const DeepCollectionEquality().hash(availableEpochs),temporary);
}

@override
String toString() {
    return 'ChannelResponseDetails(status: $status, format: $format, sourceFile: $sourceFile, sensitivity: $sensitivity, sensitivityFreq: $sensitivityFreq, inputUnits: $inputUnits, epochStart: $epochStart, epochEnd: $epochEnd, stageCount: $stageCount, hasPaz: $hasPaz, zerosCount: $zerosCount, polesCount: $polesCount, normalizationA0: $normalizationA0, availableEpochs: $availableEpochs, temporary: $temporary)';
}


}

/// @nodoc
abstract mixin class _$ChannelResponseDetailsCopyWith<$Res> implements $ChannelResponseDetailsCopyWith<$Res> {
  factory _$ChannelResponseDetailsCopyWith(_ChannelResponseDetails value, $Res Function(_ChannelResponseDetails) _then) = __$ChannelResponseDetailsCopyWithImpl;
@override @useResult
$Res call({
 ResponseMatchStatus status, String format, String sourceFile, double? sensitivity, double? sensitivityFreq, String inputUnits, double? epochStart, double? epochEnd, int stageCount, bool hasPaz, int zerosCount, int polesCount, double? normalizationA0, List<ResponseEpochSpan> availableEpochs, bool temporary
});




}
/// @nodoc
class __$ChannelResponseDetailsCopyWithImpl<$Res>
    implements _$ChannelResponseDetailsCopyWith<$Res> {
  __$ChannelResponseDetailsCopyWithImpl(this._self, this._then);

  final _ChannelResponseDetails _self;
  final $Res Function(_ChannelResponseDetails) _then;

/// Create a copy of ChannelResponseDetails
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? format = null,Object? sourceFile = null,Object? sensitivity = freezed,Object? sensitivityFreq = freezed,Object? inputUnits = null,Object? epochStart = freezed,Object? epochEnd = freezed,Object? stageCount = null,Object? hasPaz = null,Object? zerosCount = null,Object? polesCount = null,Object? normalizationA0 = freezed,Object? availableEpochs = null,Object? temporary = null,}) {
  return _then(_ChannelResponseDetails(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ResponseMatchStatus,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,sensitivityFreq: freezed == sensitivityFreq ? _self.sensitivityFreq : sensitivityFreq // ignore: cast_nullable_to_non_nullable
as double?,inputUnits: null == inputUnits ? _self.inputUnits : inputUnits // ignore: cast_nullable_to_non_nullable
as String,epochStart: freezed == epochStart ? _self.epochStart : epochStart // ignore: cast_nullable_to_non_nullable
as double?,epochEnd: freezed == epochEnd ? _self.epochEnd : epochEnd // ignore: cast_nullable_to_non_nullable
as double?,stageCount: null == stageCount ? _self.stageCount : stageCount // ignore: cast_nullable_to_non_nullable
as int,hasPaz: null == hasPaz ? _self.hasPaz : hasPaz // ignore: cast_nullable_to_non_nullable
as bool,zerosCount: null == zerosCount ? _self.zerosCount : zerosCount // ignore: cast_nullable_to_non_nullable
as int,polesCount: null == polesCount ? _self.polesCount : polesCount // ignore: cast_nullable_to_non_nullable
as int,normalizationA0: freezed == normalizationA0 ? _self.normalizationA0 : normalizationA0 // ignore: cast_nullable_to_non_nullable
as double?,availableEpochs: null == availableEpochs ? _self.availableEpochs : availableEpochs // ignore: cast_nullable_to_non_nullable
as List<ResponseEpochSpan>,temporary: null == temporary ? _self.temporary : temporary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ChannelEventPickInfo {

 String get phase; double get time; String get nslc; String get method; int get weight; double? get residual; bool get used;
/// Create a copy of ChannelEventPickInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelEventPickInfoCopyWith<ChannelEventPickInfo> get copyWith => _$ChannelEventPickInfoCopyWithImpl<ChannelEventPickInfo>(this as ChannelEventPickInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelEventPickInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelEventPickInfo&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.residual, _this.residual) || other.residual == _this.residual)&&(identical(other.used, _this.used) || other.used == _this.used));
}


@override
int get hashCode {
  final _this = this as ChannelEventPickInfo;
  return Object.hash(runtimeType,_this.phase,_this.time,_this.nslc,_this.method,_this.weight,_this.residual,_this.used);
}

@override
String toString() {
  final _this = this as ChannelEventPickInfo;
  return 'ChannelEventPickInfo(phase: ${_this.phase}, time: ${_this.time}, nslc: ${_this.nslc}, method: ${_this.method}, weight: ${_this.weight}, residual: ${_this.residual}, used: ${_this.used})';
}


}

/// @nodoc
abstract mixin class $ChannelEventPickInfoCopyWith<$Res>  {
  factory $ChannelEventPickInfoCopyWith(ChannelEventPickInfo value, $Res Function(ChannelEventPickInfo) _then) = _$ChannelEventPickInfoCopyWithImpl;
@useResult
$Res call({
 String phase, double time, String nslc, String method, int weight, double? residual, bool used
});




}
/// @nodoc
class _$ChannelEventPickInfoCopyWithImpl<$Res>
    implements $ChannelEventPickInfoCopyWith<$Res> {
  _$ChannelEventPickInfoCopyWithImpl(this._self, this._then);

  final ChannelEventPickInfo _self;
  final $Res Function(ChannelEventPickInfo) _then;

/// Create a copy of ChannelEventPickInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? phase = null,Object? time = null,Object? nslc = null,Object? method = null,Object? weight = null,Object? residual = freezed,Object? used = null,}) {
  return _then(ChannelEventPickInfo(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,residual: freezed == residual ? _self.residual : residual // ignore: cast_nullable_to_non_nullable
as double?,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelEventPickInfo].
extension ChannelEventPickInfoPatterns on ChannelEventPickInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelEventPickInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelEventPickInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelEventPickInfo value)  $default,){
final _that = this;
switch (_that) {
case _ChannelEventPickInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelEventPickInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelEventPickInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String phase,  double time,  String nslc,  String method,  int weight,  double? residual,  bool used)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelEventPickInfo() when $default != null:
return $default(_that.phase,_that.time,_that.nslc,_that.method,_that.weight,_that.residual,_that.used);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String phase,  double time,  String nslc,  String method,  int weight,  double? residual,  bool used)  $default,) {final _that = this;
switch (_that) {
case _ChannelEventPickInfo():
return $default(_that.phase,_that.time,_that.nslc,_that.method,_that.weight,_that.residual,_that.used);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String phase,  double time,  String nslc,  String method,  int weight,  double? residual,  bool used)?  $default,) {final _that = this;
switch (_that) {
case _ChannelEventPickInfo() when $default != null:
return $default(_that.phase,_that.time,_that.nslc,_that.method,_that.weight,_that.residual,_that.used);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelEventPickInfo implements ChannelEventPickInfo {
  const _ChannelEventPickInfo({required this.phase, required this.time, required this.nslc, required this.method, required this.weight, required this.residual, required this.used});
  

@override final  String phase;
@override final  double time;
@override final  String nslc;
@override final  String method;
@override final  int weight;
@override final  double? residual;
@override final  bool used;

/// Create a copy of ChannelEventPickInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelEventPickInfoCopyWith<_ChannelEventPickInfo> get copyWith => __$ChannelEventPickInfoCopyWithImpl<_ChannelEventPickInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelEventPickInfo&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.time, time) || other.time == time)&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.method, method) || other.method == method)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.residual, residual) || other.residual == residual)&&(identical(other.used, used) || other.used == used));
}


@override
int get hashCode {
    return Object.hash(runtimeType,phase,time,nslc,method,weight,residual,used);
}

@override
String toString() {
    return 'ChannelEventPickInfo(phase: $phase, time: $time, nslc: $nslc, method: $method, weight: $weight, residual: $residual, used: $used)';
}


}

/// @nodoc
abstract mixin class _$ChannelEventPickInfoCopyWith<$Res> implements $ChannelEventPickInfoCopyWith<$Res> {
  factory _$ChannelEventPickInfoCopyWith(_ChannelEventPickInfo value, $Res Function(_ChannelEventPickInfo) _then) = __$ChannelEventPickInfoCopyWithImpl;
@override @useResult
$Res call({
 String phase, double time, String nslc, String method, int weight, double? residual, bool used
});




}
/// @nodoc
class __$ChannelEventPickInfoCopyWithImpl<$Res>
    implements _$ChannelEventPickInfoCopyWith<$Res> {
  __$ChannelEventPickInfoCopyWithImpl(this._self, this._then);

  final _ChannelEventPickInfo _self;
  final $Res Function(_ChannelEventPickInfo) _then;

/// Create a copy of ChannelEventPickInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? phase = null,Object? time = null,Object? nslc = null,Object? method = null,Object? weight = null,Object? residual = freezed,Object? used = null,}) {
  return _then(_ChannelEventPickInfo(
phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,residual: freezed == residual ? _self.residual : residual // ignore: cast_nullable_to_non_nullable
as double?,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ChannelEventInfo {

 bool get hasOrigin; double? get distKm; double? get azimuthDeg; bool get usedInLocate; List<String> get usedInMagnitudes; List<ChannelEventPickInfo> get picks;
/// Create a copy of ChannelEventInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelEventInfoCopyWith<ChannelEventInfo> get copyWith => _$ChannelEventInfoCopyWithImpl<ChannelEventInfo>(this as ChannelEventInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelEventInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelEventInfo&&(identical(other.hasOrigin, _this.hasOrigin) || other.hasOrigin == _this.hasOrigin)&&(identical(other.distKm, _this.distKm) || other.distKm == _this.distKm)&&(identical(other.azimuthDeg, _this.azimuthDeg) || other.azimuthDeg == _this.azimuthDeg)&&(identical(other.usedInLocate, _this.usedInLocate) || other.usedInLocate == _this.usedInLocate)&&const DeepCollectionEquality().equals(other.usedInMagnitudes, _this.usedInMagnitudes)&&const DeepCollectionEquality().equals(other.picks, _this.picks));
}


@override
int get hashCode {
  final _this = this as ChannelEventInfo;
  return Object.hash(runtimeType,_this.hasOrigin,_this.distKm,_this.azimuthDeg,_this.usedInLocate,const DeepCollectionEquality().hash(_this.usedInMagnitudes),const DeepCollectionEquality().hash(_this.picks));
}

@override
String toString() {
  final _this = this as ChannelEventInfo;
  return 'ChannelEventInfo(hasOrigin: ${_this.hasOrigin}, distKm: ${_this.distKm}, azimuthDeg: ${_this.azimuthDeg}, usedInLocate: ${_this.usedInLocate}, usedInMagnitudes: ${_this.usedInMagnitudes}, picks: ${_this.picks})';
}


}

/// @nodoc
abstract mixin class $ChannelEventInfoCopyWith<$Res>  {
  factory $ChannelEventInfoCopyWith(ChannelEventInfo value, $Res Function(ChannelEventInfo) _then) = _$ChannelEventInfoCopyWithImpl;
@useResult
$Res call({
 bool hasOrigin, double? distKm, double? azimuthDeg, bool usedInLocate, List<String> usedInMagnitudes, List<ChannelEventPickInfo> picks
});




}
/// @nodoc
class _$ChannelEventInfoCopyWithImpl<$Res>
    implements $ChannelEventInfoCopyWith<$Res> {
  _$ChannelEventInfoCopyWithImpl(this._self, this._then);

  final ChannelEventInfo _self;
  final $Res Function(ChannelEventInfo) _then;

/// Create a copy of ChannelEventInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? hasOrigin = null,Object? distKm = freezed,Object? azimuthDeg = freezed,Object? usedInLocate = null,Object? usedInMagnitudes = null,Object? picks = null,}) {
  return _then(ChannelEventInfo(
hasOrigin: null == hasOrigin ? _self.hasOrigin : hasOrigin // ignore: cast_nullable_to_non_nullable
as bool,distKm: freezed == distKm ? _self.distKm : distKm // ignore: cast_nullable_to_non_nullable
as double?,azimuthDeg: freezed == azimuthDeg ? _self.azimuthDeg : azimuthDeg // ignore: cast_nullable_to_non_nullable
as double?,usedInLocate: null == usedInLocate ? _self.usedInLocate : usedInLocate // ignore: cast_nullable_to_non_nullable
as bool,usedInMagnitudes: null == usedInMagnitudes ? _self.usedInMagnitudes : usedInMagnitudes // ignore: cast_nullable_to_non_nullable
as List<String>,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as List<ChannelEventPickInfo>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelEventInfo].
extension ChannelEventInfoPatterns on ChannelEventInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelEventInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelEventInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelEventInfo value)  $default,){
final _that = this;
switch (_that) {
case _ChannelEventInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelEventInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelEventInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool hasOrigin,  double? distKm,  double? azimuthDeg,  bool usedInLocate,  List<String> usedInMagnitudes,  List<ChannelEventPickInfo> picks)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelEventInfo() when $default != null:
return $default(_that.hasOrigin,_that.distKm,_that.azimuthDeg,_that.usedInLocate,_that.usedInMagnitudes,_that.picks);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool hasOrigin,  double? distKm,  double? azimuthDeg,  bool usedInLocate,  List<String> usedInMagnitudes,  List<ChannelEventPickInfo> picks)  $default,) {final _that = this;
switch (_that) {
case _ChannelEventInfo():
return $default(_that.hasOrigin,_that.distKm,_that.azimuthDeg,_that.usedInLocate,_that.usedInMagnitudes,_that.picks);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool hasOrigin,  double? distKm,  double? azimuthDeg,  bool usedInLocate,  List<String> usedInMagnitudes,  List<ChannelEventPickInfo> picks)?  $default,) {final _that = this;
switch (_that) {
case _ChannelEventInfo() when $default != null:
return $default(_that.hasOrigin,_that.distKm,_that.azimuthDeg,_that.usedInLocate,_that.usedInMagnitudes,_that.picks);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelEventInfo implements ChannelEventInfo {
  const _ChannelEventInfo({required this.hasOrigin, required this.distKm, required this.azimuthDeg, required this.usedInLocate, required this.usedInMagnitudes, required this.picks});
  

@override final  bool hasOrigin;
@override final  double? distKm;
@override final  double? azimuthDeg;
@override final  bool usedInLocate;
@override final  List<String> usedInMagnitudes;
@override final  List<ChannelEventPickInfo> picks;

/// Create a copy of ChannelEventInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelEventInfoCopyWith<_ChannelEventInfo> get copyWith => __$ChannelEventInfoCopyWithImpl<_ChannelEventInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelEventInfo&&(identical(other.hasOrigin, hasOrigin) || other.hasOrigin == hasOrigin)&&(identical(other.distKm, distKm) || other.distKm == distKm)&&(identical(other.azimuthDeg, azimuthDeg) || other.azimuthDeg == azimuthDeg)&&(identical(other.usedInLocate, usedInLocate) || other.usedInLocate == usedInLocate)&&const DeepCollectionEquality().equals(other.usedInMagnitudes, usedInMagnitudes)&&const DeepCollectionEquality().equals(other.picks, picks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,hasOrigin,distKm,azimuthDeg,usedInLocate,const DeepCollectionEquality().hash(usedInMagnitudes),const DeepCollectionEquality().hash(picks));
}

@override
String toString() {
    return 'ChannelEventInfo(hasOrigin: $hasOrigin, distKm: $distKm, azimuthDeg: $azimuthDeg, usedInLocate: $usedInLocate, usedInMagnitudes: $usedInMagnitudes, picks: $picks)';
}


}

/// @nodoc
abstract mixin class _$ChannelEventInfoCopyWith<$Res> implements $ChannelEventInfoCopyWith<$Res> {
  factory _$ChannelEventInfoCopyWith(_ChannelEventInfo value, $Res Function(_ChannelEventInfo) _then) = __$ChannelEventInfoCopyWithImpl;
@override @useResult
$Res call({
 bool hasOrigin, double? distKm, double? azimuthDeg, bool usedInLocate, List<String> usedInMagnitudes, List<ChannelEventPickInfo> picks
});




}
/// @nodoc
class __$ChannelEventInfoCopyWithImpl<$Res>
    implements _$ChannelEventInfoCopyWith<$Res> {
  __$ChannelEventInfoCopyWithImpl(this._self, this._then);

  final _ChannelEventInfo _self;
  final $Res Function(_ChannelEventInfo) _then;

/// Create a copy of ChannelEventInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? hasOrigin = null,Object? distKm = freezed,Object? azimuthDeg = freezed,Object? usedInLocate = null,Object? usedInMagnitudes = null,Object? picks = null,}) {
  return _then(_ChannelEventInfo(
hasOrigin: null == hasOrigin ? _self.hasOrigin : hasOrigin // ignore: cast_nullable_to_non_nullable
as bool,distKm: freezed == distKm ? _self.distKm : distKm // ignore: cast_nullable_to_non_nullable
as double?,azimuthDeg: freezed == azimuthDeg ? _self.azimuthDeg : azimuthDeg // ignore: cast_nullable_to_non_nullable
as double?,usedInLocate: null == usedInLocate ? _self.usedInLocate : usedInLocate // ignore: cast_nullable_to_non_nullable
as bool,usedInMagnitudes: null == usedInMagnitudes ? _self.usedInMagnitudes : usedInMagnitudes // ignore: cast_nullable_to_non_nullable
as List<String>,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as List<ChannelEventPickInfo>,
  ));
}


}

/// @nodoc
mixin _$ChannelDetailsReport {

 String get nslc; String get net; String get sta; String get loc; String get cha; String get stationName; double? get lat; double? get lon; double? get elevM; double? get sampleRate; double? get azimuth; double? get dip; List<String> get siblingChannels; ChannelSourceInfo get source; ChannelBufferInfo get buffer; String get qcStatus; String? get stationQcIssue; QcMetrics? get qc; ChannelResponseDetails get response; ChannelEventInfo get event;
/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelDetailsReportCopyWith<ChannelDetailsReport> get copyWith => _$ChannelDetailsReportCopyWithImpl<ChannelDetailsReport>(this as ChannelDetailsReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelDetailsReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelDetailsReport&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.sta, _this.sta) || other.sta == _this.sta)&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&(identical(other.cha, _this.cha) || other.cha == _this.cha)&&(identical(other.stationName, _this.stationName) || other.stationName == _this.stationName)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.elevM, _this.elevM) || other.elevM == _this.elevM)&&(identical(other.sampleRate, _this.sampleRate) || other.sampleRate == _this.sampleRate)&&(identical(other.azimuth, _this.azimuth) || other.azimuth == _this.azimuth)&&(identical(other.dip, _this.dip) || other.dip == _this.dip)&&const DeepCollectionEquality().equals(other.siblingChannels, _this.siblingChannels)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.buffer, _this.buffer) || other.buffer == _this.buffer)&&(identical(other.qcStatus, _this.qcStatus) || other.qcStatus == _this.qcStatus)&&(identical(other.stationQcIssue, _this.stationQcIssue) || other.stationQcIssue == _this.stationQcIssue)&&(identical(other.qc, _this.qc) || other.qc == _this.qc)&&(identical(other.response, _this.response) || other.response == _this.response)&&(identical(other.event, _this.event) || other.event == _this.event));
}


@override
int get hashCode {
  final _this = this as ChannelDetailsReport;
  return Object.hashAll([runtimeType,_this.nslc,_this.net,_this.sta,_this.loc,_this.cha,_this.stationName,_this.lat,_this.lon,_this.elevM,_this.sampleRate,_this.azimuth,_this.dip,const DeepCollectionEquality().hash(_this.siblingChannels),_this.source,_this.buffer,_this.qcStatus,_this.stationQcIssue,_this.qc,_this.response,_this.event]);
}

@override
String toString() {
  final _this = this as ChannelDetailsReport;
  return 'ChannelDetailsReport(nslc: ${_this.nslc}, net: ${_this.net}, sta: ${_this.sta}, loc: ${_this.loc}, cha: ${_this.cha}, stationName: ${_this.stationName}, lat: ${_this.lat}, lon: ${_this.lon}, elevM: ${_this.elevM}, sampleRate: ${_this.sampleRate}, azimuth: ${_this.azimuth}, dip: ${_this.dip}, siblingChannels: ${_this.siblingChannels}, source: ${_this.source}, buffer: ${_this.buffer}, qcStatus: ${_this.qcStatus}, stationQcIssue: ${_this.stationQcIssue}, qc: ${_this.qc}, response: ${_this.response}, event: ${_this.event})';
}


}

/// @nodoc
abstract mixin class $ChannelDetailsReportCopyWith<$Res>  {
  factory $ChannelDetailsReportCopyWith(ChannelDetailsReport value, $Res Function(ChannelDetailsReport) _then) = _$ChannelDetailsReportCopyWithImpl;
@useResult
$Res call({
 String nslc, String net, String sta, String loc, String cha, String stationName, double? lat, double? lon, double? elevM, double? sampleRate, double? azimuth, double? dip, List<String> siblingChannels, ChannelSourceInfo source, ChannelBufferInfo buffer, String qcStatus, String? stationQcIssue, QcMetrics? qc, ChannelResponseDetails response, ChannelEventInfo event
});


$ChannelSourceInfoCopyWith<$Res> get source;$ChannelBufferInfoCopyWith<$Res> get buffer;$QcMetricsCopyWith<$Res>? get qc;$ChannelResponseDetailsCopyWith<$Res> get response;$ChannelEventInfoCopyWith<$Res> get event;

}
/// @nodoc
class _$ChannelDetailsReportCopyWithImpl<$Res>
    implements $ChannelDetailsReportCopyWith<$Res> {
  _$ChannelDetailsReportCopyWithImpl(this._self, this._then);

  final ChannelDetailsReport _self;
  final $Res Function(ChannelDetailsReport) _then;

/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nslc = null,Object? net = null,Object? sta = null,Object? loc = null,Object? cha = null,Object? stationName = null,Object? lat = freezed,Object? lon = freezed,Object? elevM = freezed,Object? sampleRate = freezed,Object? azimuth = freezed,Object? dip = freezed,Object? siblingChannels = null,Object? source = null,Object? buffer = null,Object? qcStatus = null,Object? stationQcIssue = freezed,Object? qc = freezed,Object? response = null,Object? event = null,}) {
  return _then(ChannelDetailsReport(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,stationName: null == stationName ? _self.stationName : stationName // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,elevM: freezed == elevM ? _self.elevM : elevM // ignore: cast_nullable_to_non_nullable
as double?,sampleRate: freezed == sampleRate ? _self.sampleRate : sampleRate // ignore: cast_nullable_to_non_nullable
as double?,azimuth: freezed == azimuth ? _self.azimuth : azimuth // ignore: cast_nullable_to_non_nullable
as double?,dip: freezed == dip ? _self.dip : dip // ignore: cast_nullable_to_non_nullable
as double?,siblingChannels: null == siblingChannels ? _self.siblingChannels : siblingChannels // ignore: cast_nullable_to_non_nullable
as List<String>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ChannelSourceInfo,buffer: null == buffer ? _self.buffer : buffer // ignore: cast_nullable_to_non_nullable
as ChannelBufferInfo,qcStatus: null == qcStatus ? _self.qcStatus : qcStatus // ignore: cast_nullable_to_non_nullable
as String,stationQcIssue: freezed == stationQcIssue ? _self.stationQcIssue : stationQcIssue // ignore: cast_nullable_to_non_nullable
as String?,qc: freezed == qc ? _self.qc : qc // ignore: cast_nullable_to_non_nullable
as QcMetrics?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as ChannelResponseDetails,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as ChannelEventInfo,
  ));
}
/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSourceInfoCopyWith<$Res> get source {
  
  return $ChannelSourceInfoCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelBufferInfoCopyWith<$Res> get buffer {
  
  return $ChannelBufferInfoCopyWith<$Res>(_self.buffer, (value) {
    return _then(_self.copyWith(buffer: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QcMetricsCopyWith<$Res>? get qc {
    if (_self.qc == null) {
    return null;
  }

  return $QcMetricsCopyWith<$Res>(_self.qc!, (value) {
    return _then(_self.copyWith(qc: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelResponseDetailsCopyWith<$Res> get response {
  
  return $ChannelResponseDetailsCopyWith<$Res>(_self.response, (value) {
    return _then(_self.copyWith(response: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelEventInfoCopyWith<$Res> get event {
  
  return $ChannelEventInfoCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChannelDetailsReport].
extension ChannelDetailsReportPatterns on ChannelDetailsReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelDetailsReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelDetailsReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelDetailsReport value)  $default,){
final _that = this;
switch (_that) {
case _ChannelDetailsReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelDetailsReport value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelDetailsReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nslc,  String net,  String sta,  String loc,  String cha,  String stationName,  double? lat,  double? lon,  double? elevM,  double? sampleRate,  double? azimuth,  double? dip,  List<String> siblingChannels,  ChannelSourceInfo source,  ChannelBufferInfo buffer,  String qcStatus,  String? stationQcIssue,  QcMetrics? qc,  ChannelResponseDetails response,  ChannelEventInfo event)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelDetailsReport() when $default != null:
return $default(_that.nslc,_that.net,_that.sta,_that.loc,_that.cha,_that.stationName,_that.lat,_that.lon,_that.elevM,_that.sampleRate,_that.azimuth,_that.dip,_that.siblingChannels,_that.source,_that.buffer,_that.qcStatus,_that.stationQcIssue,_that.qc,_that.response,_that.event);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nslc,  String net,  String sta,  String loc,  String cha,  String stationName,  double? lat,  double? lon,  double? elevM,  double? sampleRate,  double? azimuth,  double? dip,  List<String> siblingChannels,  ChannelSourceInfo source,  ChannelBufferInfo buffer,  String qcStatus,  String? stationQcIssue,  QcMetrics? qc,  ChannelResponseDetails response,  ChannelEventInfo event)  $default,) {final _that = this;
switch (_that) {
case _ChannelDetailsReport():
return $default(_that.nslc,_that.net,_that.sta,_that.loc,_that.cha,_that.stationName,_that.lat,_that.lon,_that.elevM,_that.sampleRate,_that.azimuth,_that.dip,_that.siblingChannels,_that.source,_that.buffer,_that.qcStatus,_that.stationQcIssue,_that.qc,_that.response,_that.event);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nslc,  String net,  String sta,  String loc,  String cha,  String stationName,  double? lat,  double? lon,  double? elevM,  double? sampleRate,  double? azimuth,  double? dip,  List<String> siblingChannels,  ChannelSourceInfo source,  ChannelBufferInfo buffer,  String qcStatus,  String? stationQcIssue,  QcMetrics? qc,  ChannelResponseDetails response,  ChannelEventInfo event)?  $default,) {final _that = this;
switch (_that) {
case _ChannelDetailsReport() when $default != null:
return $default(_that.nslc,_that.net,_that.sta,_that.loc,_that.cha,_that.stationName,_that.lat,_that.lon,_that.elevM,_that.sampleRate,_that.azimuth,_that.dip,_that.siblingChannels,_that.source,_that.buffer,_that.qcStatus,_that.stationQcIssue,_that.qc,_that.response,_that.event);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelDetailsReport implements ChannelDetailsReport {
  const _ChannelDetailsReport({required this.nslc, required this.net, required this.sta, required this.loc, required this.cha, required this.stationName, required this.lat, required this.lon, required this.elevM, required this.sampleRate, required this.azimuth, required this.dip, required this.siblingChannels, required this.source, required this.buffer, required this.qcStatus, required this.stationQcIssue, required this.qc, required this.response, required this.event});
  

@override final  String nslc;
@override final  String net;
@override final  String sta;
@override final  String loc;
@override final  String cha;
@override final  String stationName;
@override final  double? lat;
@override final  double? lon;
@override final  double? elevM;
@override final  double? sampleRate;
@override final  double? azimuth;
@override final  double? dip;
@override final  List<String> siblingChannels;
@override final  ChannelSourceInfo source;
@override final  ChannelBufferInfo buffer;
@override final  String qcStatus;
@override final  String? stationQcIssue;
@override final  QcMetrics? qc;
@override final  ChannelResponseDetails response;
@override final  ChannelEventInfo event;

/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelDetailsReportCopyWith<_ChannelDetailsReport> get copyWith => __$ChannelDetailsReportCopyWithImpl<_ChannelDetailsReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelDetailsReport&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.net, net) || other.net == net)&&(identical(other.sta, sta) || other.sta == sta)&&(identical(other.loc, loc) || other.loc == loc)&&(identical(other.cha, cha) || other.cha == cha)&&(identical(other.stationName, stationName) || other.stationName == stationName)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.elevM, elevM) || other.elevM == elevM)&&(identical(other.sampleRate, sampleRate) || other.sampleRate == sampleRate)&&(identical(other.azimuth, azimuth) || other.azimuth == azimuth)&&(identical(other.dip, dip) || other.dip == dip)&&const DeepCollectionEquality().equals(other.siblingChannels, siblingChannels)&&(identical(other.source, source) || other.source == source)&&(identical(other.buffer, buffer) || other.buffer == buffer)&&(identical(other.qcStatus, qcStatus) || other.qcStatus == qcStatus)&&(identical(other.stationQcIssue, stationQcIssue) || other.stationQcIssue == stationQcIssue)&&(identical(other.qc, qc) || other.qc == qc)&&(identical(other.response, response) || other.response == response)&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,nslc,net,sta,loc,cha,stationName,lat,lon,elevM,sampleRate,azimuth,dip,const DeepCollectionEquality().hash(siblingChannels),source,buffer,qcStatus,stationQcIssue,qc,response,event]);
}

@override
String toString() {
    return 'ChannelDetailsReport(nslc: $nslc, net: $net, sta: $sta, loc: $loc, cha: $cha, stationName: $stationName, lat: $lat, lon: $lon, elevM: $elevM, sampleRate: $sampleRate, azimuth: $azimuth, dip: $dip, siblingChannels: $siblingChannels, source: $source, buffer: $buffer, qcStatus: $qcStatus, stationQcIssue: $stationQcIssue, qc: $qc, response: $response, event: $event)';
}


}

/// @nodoc
abstract mixin class _$ChannelDetailsReportCopyWith<$Res> implements $ChannelDetailsReportCopyWith<$Res> {
  factory _$ChannelDetailsReportCopyWith(_ChannelDetailsReport value, $Res Function(_ChannelDetailsReport) _then) = __$ChannelDetailsReportCopyWithImpl;
@override @useResult
$Res call({
 String nslc, String net, String sta, String loc, String cha, String stationName, double? lat, double? lon, double? elevM, double? sampleRate, double? azimuth, double? dip, List<String> siblingChannels, ChannelSourceInfo source, ChannelBufferInfo buffer, String qcStatus, String? stationQcIssue, QcMetrics? qc, ChannelResponseDetails response, ChannelEventInfo event
});


@override $ChannelSourceInfoCopyWith<$Res> get source;@override $ChannelBufferInfoCopyWith<$Res> get buffer;@override $QcMetricsCopyWith<$Res>? get qc;@override $ChannelResponseDetailsCopyWith<$Res> get response;@override $ChannelEventInfoCopyWith<$Res> get event;

}
/// @nodoc
class __$ChannelDetailsReportCopyWithImpl<$Res>
    implements _$ChannelDetailsReportCopyWith<$Res> {
  __$ChannelDetailsReportCopyWithImpl(this._self, this._then);

  final _ChannelDetailsReport _self;
  final $Res Function(_ChannelDetailsReport) _then;

/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nslc = null,Object? net = null,Object? sta = null,Object? loc = null,Object? cha = null,Object? stationName = null,Object? lat = freezed,Object? lon = freezed,Object? elevM = freezed,Object? sampleRate = freezed,Object? azimuth = freezed,Object? dip = freezed,Object? siblingChannels = null,Object? source = null,Object? buffer = null,Object? qcStatus = null,Object? stationQcIssue = freezed,Object? qc = freezed,Object? response = null,Object? event = null,}) {
  return _then(_ChannelDetailsReport(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,stationName: null == stationName ? _self.stationName : stationName // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,elevM: freezed == elevM ? _self.elevM : elevM // ignore: cast_nullable_to_non_nullable
as double?,sampleRate: freezed == sampleRate ? _self.sampleRate : sampleRate // ignore: cast_nullable_to_non_nullable
as double?,azimuth: freezed == azimuth ? _self.azimuth : azimuth // ignore: cast_nullable_to_non_nullable
as double?,dip: freezed == dip ? _self.dip : dip // ignore: cast_nullable_to_non_nullable
as double?,siblingChannels: null == siblingChannels ? _self.siblingChannels : siblingChannels // ignore: cast_nullable_to_non_nullable
as List<String>,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as ChannelSourceInfo,buffer: null == buffer ? _self.buffer : buffer // ignore: cast_nullable_to_non_nullable
as ChannelBufferInfo,qcStatus: null == qcStatus ? _self.qcStatus : qcStatus // ignore: cast_nullable_to_non_nullable
as String,stationQcIssue: freezed == stationQcIssue ? _self.stationQcIssue : stationQcIssue // ignore: cast_nullable_to_non_nullable
as String?,qc: freezed == qc ? _self.qc : qc // ignore: cast_nullable_to_non_nullable
as QcMetrics?,response: null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as ChannelResponseDetails,event: null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as ChannelEventInfo,
  ));
}

/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelSourceInfoCopyWith<$Res> get source {
  
  return $ChannelSourceInfoCopyWith<$Res>(_self.source, (value) {
    return _then(_self.copyWith(source: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelBufferInfoCopyWith<$Res> get buffer {
  
  return $ChannelBufferInfoCopyWith<$Res>(_self.buffer, (value) {
    return _then(_self.copyWith(buffer: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QcMetricsCopyWith<$Res>? get qc {
    if (_self.qc == null) {
    return null;
  }

  return $QcMetricsCopyWith<$Res>(_self.qc!, (value) {
    return _then(_self.copyWith(qc: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelResponseDetailsCopyWith<$Res> get response {
  
  return $ChannelResponseDetailsCopyWith<$Res>(_self.response, (value) {
    return _then(_self.copyWith(response: value));
  });
}/// Create a copy of ChannelDetailsReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelEventInfoCopyWith<$Res> get event {
  
  return $ChannelEventInfoCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}

// dart format on
