// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moment_tensor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FocalPlaneView {

 double get strike; double get dip; double get rake;
/// Create a copy of FocalPlaneView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FocalPlaneViewCopyWith<FocalPlaneView> get copyWith => _$FocalPlaneViewCopyWithImpl<FocalPlaneView>(this as FocalPlaneView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FocalPlaneView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FocalPlaneView&&(identical(other.strike, _this.strike) || other.strike == _this.strike)&&(identical(other.dip, _this.dip) || other.dip == _this.dip)&&(identical(other.rake, _this.rake) || other.rake == _this.rake));
}


@override
int get hashCode {
  final _this = this as FocalPlaneView;
  return Object.hash(runtimeType,_this.strike,_this.dip,_this.rake);
}

@override
String toString() {
  final _this = this as FocalPlaneView;
  return 'FocalPlaneView(strike: ${_this.strike}, dip: ${_this.dip}, rake: ${_this.rake})';
}


}

/// @nodoc
abstract mixin class $FocalPlaneViewCopyWith<$Res>  {
  factory $FocalPlaneViewCopyWith(FocalPlaneView value, $Res Function(FocalPlaneView) _then) = _$FocalPlaneViewCopyWithImpl;
@useResult
$Res call({
 double strike, double dip, double rake
});




}
/// @nodoc
class _$FocalPlaneViewCopyWithImpl<$Res>
    implements $FocalPlaneViewCopyWith<$Res> {
  _$FocalPlaneViewCopyWithImpl(this._self, this._then);

  final FocalPlaneView _self;
  final $Res Function(FocalPlaneView) _then;

/// Create a copy of FocalPlaneView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? strike = null,Object? dip = null,Object? rake = null,}) {
  return _then(FocalPlaneView(
strike: null == strike ? _self.strike : strike // ignore: cast_nullable_to_non_nullable
as double,dip: null == dip ? _self.dip : dip // ignore: cast_nullable_to_non_nullable
as double,rake: null == rake ? _self.rake : rake // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [FocalPlaneView].
extension FocalPlaneViewPatterns on FocalPlaneView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FocalPlaneView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FocalPlaneView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FocalPlaneView value)  $default,){
final _that = this;
switch (_that) {
case _FocalPlaneView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FocalPlaneView value)?  $default,){
final _that = this;
switch (_that) {
case _FocalPlaneView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double strike,  double dip,  double rake)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FocalPlaneView() when $default != null:
return $default(_that.strike,_that.dip,_that.rake);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double strike,  double dip,  double rake)  $default,) {final _that = this;
switch (_that) {
case _FocalPlaneView():
return $default(_that.strike,_that.dip,_that.rake);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double strike,  double dip,  double rake)?  $default,) {final _that = this;
switch (_that) {
case _FocalPlaneView() when $default != null:
return $default(_that.strike,_that.dip,_that.rake);case _:
  return null;

}
}

}

/// @nodoc


class _FocalPlaneView implements FocalPlaneView {
  const _FocalPlaneView({this.strike = 0, this.dip = 0, this.rake = 0});
  

@override@JsonKey() final  double strike;
@override@JsonKey() final  double dip;
@override@JsonKey() final  double rake;

/// Create a copy of FocalPlaneView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FocalPlaneViewCopyWith<_FocalPlaneView> get copyWith => __$FocalPlaneViewCopyWithImpl<_FocalPlaneView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FocalPlaneView&&(identical(other.strike, strike) || other.strike == strike)&&(identical(other.dip, dip) || other.dip == dip)&&(identical(other.rake, rake) || other.rake == rake));
}


@override
int get hashCode {
    return Object.hash(runtimeType,strike,dip,rake);
}

@override
String toString() {
    return 'FocalPlaneView(strike: $strike, dip: $dip, rake: $rake)';
}


}

/// @nodoc
abstract mixin class _$FocalPlaneViewCopyWith<$Res> implements $FocalPlaneViewCopyWith<$Res> {
  factory _$FocalPlaneViewCopyWith(_FocalPlaneView value, $Res Function(_FocalPlaneView) _then) = __$FocalPlaneViewCopyWithImpl;
@override @useResult
$Res call({
 double strike, double dip, double rake
});




}
/// @nodoc
class __$FocalPlaneViewCopyWithImpl<$Res>
    implements _$FocalPlaneViewCopyWith<$Res> {
  __$FocalPlaneViewCopyWithImpl(this._self, this._then);

  final _FocalPlaneView _self;
  final $Res Function(_FocalPlaneView) _then;

/// Create a copy of FocalPlaneView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? strike = null,Object? dip = null,Object? rake = null,}) {
  return _then(_FocalPlaneView(
strike: null == strike ? _self.strike : strike // ignore: cast_nullable_to_non_nullable
as double,dip: null == dip ? _self.dip : dip // ignore: cast_nullable_to_non_nullable
as double,rake: null == rake ? _self.rake : rake // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$CmtFitView {

 String get station; String get loc; double get distKm; double get azDeg; double get shiftS; double get windowFromS; double get windowLenS; List<double?> get cc; List<List<double>?> get obs; List<List<double>?> get syn;
/// Create a copy of CmtFitView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmtFitViewCopyWith<CmtFitView> get copyWith => _$CmtFitViewCopyWithImpl<CmtFitView>(this as CmtFitView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CmtFitView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmtFitView&&(identical(other.station, _this.station) || other.station == _this.station)&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&(identical(other.distKm, _this.distKm) || other.distKm == _this.distKm)&&(identical(other.azDeg, _this.azDeg) || other.azDeg == _this.azDeg)&&(identical(other.shiftS, _this.shiftS) || other.shiftS == _this.shiftS)&&(identical(other.windowFromS, _this.windowFromS) || other.windowFromS == _this.windowFromS)&&(identical(other.windowLenS, _this.windowLenS) || other.windowLenS == _this.windowLenS)&&const DeepCollectionEquality().equals(other.cc, _this.cc)&&const DeepCollectionEquality().equals(other.obs, _this.obs)&&const DeepCollectionEquality().equals(other.syn, _this.syn));
}


@override
int get hashCode {
  final _this = this as CmtFitView;
  return Object.hash(runtimeType,_this.station,_this.loc,_this.distKm,_this.azDeg,_this.shiftS,_this.windowFromS,_this.windowLenS,const DeepCollectionEquality().hash(_this.cc),const DeepCollectionEquality().hash(_this.obs),const DeepCollectionEquality().hash(_this.syn));
}

@override
String toString() {
  final _this = this as CmtFitView;
  return 'CmtFitView(station: ${_this.station}, loc: ${_this.loc}, distKm: ${_this.distKm}, azDeg: ${_this.azDeg}, shiftS: ${_this.shiftS}, windowFromS: ${_this.windowFromS}, windowLenS: ${_this.windowLenS}, cc: ${_this.cc}, obs: ${_this.obs}, syn: ${_this.syn})';
}


}

/// @nodoc
abstract mixin class $CmtFitViewCopyWith<$Res>  {
  factory $CmtFitViewCopyWith(CmtFitView value, $Res Function(CmtFitView) _then) = _$CmtFitViewCopyWithImpl;
@useResult
$Res call({
 String station, String loc, double distKm, double azDeg, double shiftS, double windowFromS, double windowLenS, List<double?> cc, List<List<double>?> obs, List<List<double>?> syn
});




}
/// @nodoc
class _$CmtFitViewCopyWithImpl<$Res>
    implements $CmtFitViewCopyWith<$Res> {
  _$CmtFitViewCopyWithImpl(this._self, this._then);

  final CmtFitView _self;
  final $Res Function(CmtFitView) _then;

/// Create a copy of CmtFitView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? station = null,Object? loc = null,Object? distKm = null,Object? azDeg = null,Object? shiftS = null,Object? windowFromS = null,Object? windowLenS = null,Object? cc = null,Object? obs = null,Object? syn = null,}) {
  return _then(CmtFitView(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,distKm: null == distKm ? _self.distKm : distKm // ignore: cast_nullable_to_non_nullable
as double,azDeg: null == azDeg ? _self.azDeg : azDeg // ignore: cast_nullable_to_non_nullable
as double,shiftS: null == shiftS ? _self.shiftS : shiftS // ignore: cast_nullable_to_non_nullable
as double,windowFromS: null == windowFromS ? _self.windowFromS : windowFromS // ignore: cast_nullable_to_non_nullable
as double,windowLenS: null == windowLenS ? _self.windowLenS : windowLenS // ignore: cast_nullable_to_non_nullable
as double,cc: null == cc ? _self.cc : cc // ignore: cast_nullable_to_non_nullable
as List<double?>,obs: null == obs ? _self.obs : obs // ignore: cast_nullable_to_non_nullable
as List<List<double>?>,syn: null == syn ? _self.syn : syn // ignore: cast_nullable_to_non_nullable
as List<List<double>?>,
  ));
}

}


/// Adds pattern-matching-related methods to [CmtFitView].
extension CmtFitViewPatterns on CmtFitView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmtFitView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmtFitView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmtFitView value)  $default,){
final _that = this;
switch (_that) {
case _CmtFitView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmtFitView value)?  $default,){
final _that = this;
switch (_that) {
case _CmtFitView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String station,  String loc,  double distKm,  double azDeg,  double shiftS,  double windowFromS,  double windowLenS,  List<double?> cc,  List<List<double>?> obs,  List<List<double>?> syn)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmtFitView() when $default != null:
return $default(_that.station,_that.loc,_that.distKm,_that.azDeg,_that.shiftS,_that.windowFromS,_that.windowLenS,_that.cc,_that.obs,_that.syn);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String station,  String loc,  double distKm,  double azDeg,  double shiftS,  double windowFromS,  double windowLenS,  List<double?> cc,  List<List<double>?> obs,  List<List<double>?> syn)  $default,) {final _that = this;
switch (_that) {
case _CmtFitView():
return $default(_that.station,_that.loc,_that.distKm,_that.azDeg,_that.shiftS,_that.windowFromS,_that.windowLenS,_that.cc,_that.obs,_that.syn);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String station,  String loc,  double distKm,  double azDeg,  double shiftS,  double windowFromS,  double windowLenS,  List<double?> cc,  List<List<double>?> obs,  List<List<double>?> syn)?  $default,) {final _that = this;
switch (_that) {
case _CmtFitView() when $default != null:
return $default(_that.station,_that.loc,_that.distKm,_that.azDeg,_that.shiftS,_that.windowFromS,_that.windowLenS,_that.cc,_that.obs,_that.syn);case _:
  return null;

}
}

}

/// @nodoc


class _CmtFitView implements CmtFitView {
  const _CmtFitView({required this.station, required this.loc, required this.distKm, required this.azDeg, required this.shiftS, required this.windowFromS, required this.windowLenS, required this.cc, required this.obs, required this.syn});
  

@override final  String station;
@override final  String loc;
@override final  double distKm;
@override final  double azDeg;
@override final  double shiftS;
@override final  double windowFromS;
@override final  double windowLenS;
@override final  List<double?> cc;
@override final  List<List<double>?> obs;
@override final  List<List<double>?> syn;

/// Create a copy of CmtFitView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmtFitViewCopyWith<_CmtFitView> get copyWith => __$CmtFitViewCopyWithImpl<_CmtFitView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmtFitView&&(identical(other.station, station) || other.station == station)&&(identical(other.loc, loc) || other.loc == loc)&&(identical(other.distKm, distKm) || other.distKm == distKm)&&(identical(other.azDeg, azDeg) || other.azDeg == azDeg)&&(identical(other.shiftS, shiftS) || other.shiftS == shiftS)&&(identical(other.windowFromS, windowFromS) || other.windowFromS == windowFromS)&&(identical(other.windowLenS, windowLenS) || other.windowLenS == windowLenS)&&const DeepCollectionEquality().equals(other.cc, cc)&&const DeepCollectionEquality().equals(other.obs, obs)&&const DeepCollectionEquality().equals(other.syn, syn));
}


@override
int get hashCode {
    return Object.hash(runtimeType,station,loc,distKm,azDeg,shiftS,windowFromS,windowLenS,const DeepCollectionEquality().hash(cc),const DeepCollectionEquality().hash(obs),const DeepCollectionEquality().hash(syn));
}

@override
String toString() {
    return 'CmtFitView(station: $station, loc: $loc, distKm: $distKm, azDeg: $azDeg, shiftS: $shiftS, windowFromS: $windowFromS, windowLenS: $windowLenS, cc: $cc, obs: $obs, syn: $syn)';
}


}

/// @nodoc
abstract mixin class _$CmtFitViewCopyWith<$Res> implements $CmtFitViewCopyWith<$Res> {
  factory _$CmtFitViewCopyWith(_CmtFitView value, $Res Function(_CmtFitView) _then) = __$CmtFitViewCopyWithImpl;
@override @useResult
$Res call({
 String station, String loc, double distKm, double azDeg, double shiftS, double windowFromS, double windowLenS, List<double?> cc, List<List<double>?> obs, List<List<double>?> syn
});




}
/// @nodoc
class __$CmtFitViewCopyWithImpl<$Res>
    implements _$CmtFitViewCopyWith<$Res> {
  __$CmtFitViewCopyWithImpl(this._self, this._then);

  final _CmtFitView _self;
  final $Res Function(_CmtFitView) _then;

/// Create a copy of CmtFitView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? station = null,Object? loc = null,Object? distKm = null,Object? azDeg = null,Object? shiftS = null,Object? windowFromS = null,Object? windowLenS = null,Object? cc = null,Object? obs = null,Object? syn = null,}) {
  return _then(_CmtFitView(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,distKm: null == distKm ? _self.distKm : distKm // ignore: cast_nullable_to_non_nullable
as double,azDeg: null == azDeg ? _self.azDeg : azDeg // ignore: cast_nullable_to_non_nullable
as double,shiftS: null == shiftS ? _self.shiftS : shiftS // ignore: cast_nullable_to_non_nullable
as double,windowFromS: null == windowFromS ? _self.windowFromS : windowFromS // ignore: cast_nullable_to_non_nullable
as double,windowLenS: null == windowLenS ? _self.windowLenS : windowLenS // ignore: cast_nullable_to_non_nullable
as double,cc: null == cc ? _self.cc : cc // ignore: cast_nullable_to_non_nullable
as List<double?>,obs: null == obs ? _self.obs : obs // ignore: cast_nullable_to_non_nullable
as List<List<double>?>,syn: null == syn ? _self.syn : syn // ignore: cast_nullable_to_non_nullable
as List<List<double>?>,
  ));
}


}

/// @nodoc
mixin _$CmtView {

 double get lat; double get lon; double get depthKm; double get shiftS; List<double> get mt; double get m0; double? get mw; double get dc; FocalPlaneView get plane1; FocalPlaneView get plane2; double? get vr; int get nSta; int get nComp; double? get gapDeg; double get bandLo; double get bandHi; String get quality; List<CmtFitView> get fits; double? get misfit;
/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CmtViewCopyWith<CmtView> get copyWith => _$CmtViewCopyWithImpl<CmtView>(this as CmtView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CmtView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CmtView&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.shiftS, _this.shiftS) || other.shiftS == _this.shiftS)&&const DeepCollectionEquality().equals(other.mt, _this.mt)&&(identical(other.m0, _this.m0) || other.m0 == _this.m0)&&(identical(other.mw, _this.mw) || other.mw == _this.mw)&&(identical(other.dc, _this.dc) || other.dc == _this.dc)&&(identical(other.plane1, _this.plane1) || other.plane1 == _this.plane1)&&(identical(other.plane2, _this.plane2) || other.plane2 == _this.plane2)&&(identical(other.vr, _this.vr) || other.vr == _this.vr)&&(identical(other.nSta, _this.nSta) || other.nSta == _this.nSta)&&(identical(other.nComp, _this.nComp) || other.nComp == _this.nComp)&&(identical(other.gapDeg, _this.gapDeg) || other.gapDeg == _this.gapDeg)&&(identical(other.bandLo, _this.bandLo) || other.bandLo == _this.bandLo)&&(identical(other.bandHi, _this.bandHi) || other.bandHi == _this.bandHi)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&const DeepCollectionEquality().equals(other.fits, _this.fits)&&(identical(other.misfit, _this.misfit) || other.misfit == _this.misfit));
}


@override
int get hashCode {
  final _this = this as CmtView;
  return Object.hashAll([runtimeType,_this.lat,_this.lon,_this.depthKm,_this.shiftS,const DeepCollectionEquality().hash(_this.mt),_this.m0,_this.mw,_this.dc,_this.plane1,_this.plane2,_this.vr,_this.nSta,_this.nComp,_this.gapDeg,_this.bandLo,_this.bandHi,_this.quality,const DeepCollectionEquality().hash(_this.fits),_this.misfit]);
}

@override
String toString() {
  final _this = this as CmtView;
  return 'CmtView(lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, shiftS: ${_this.shiftS}, mt: ${_this.mt}, m0: ${_this.m0}, mw: ${_this.mw}, dc: ${_this.dc}, plane1: ${_this.plane1}, plane2: ${_this.plane2}, vr: ${_this.vr}, nSta: ${_this.nSta}, nComp: ${_this.nComp}, gapDeg: ${_this.gapDeg}, bandLo: ${_this.bandLo}, bandHi: ${_this.bandHi}, quality: ${_this.quality}, fits: ${_this.fits}, misfit: ${_this.misfit})';
}


}

/// @nodoc
abstract mixin class $CmtViewCopyWith<$Res>  {
  factory $CmtViewCopyWith(CmtView value, $Res Function(CmtView) _then) = _$CmtViewCopyWithImpl;
@useResult
$Res call({
 double lat, double lon, double depthKm, double shiftS, List<double> mt, double m0, double? mw, double dc, FocalPlaneView plane1, FocalPlaneView plane2, double? vr, int nSta, int nComp, double? gapDeg, double bandLo, double bandHi, String quality, List<CmtFitView> fits, double? misfit
});


$FocalPlaneViewCopyWith<$Res> get plane1;$FocalPlaneViewCopyWith<$Res> get plane2;

}
/// @nodoc
class _$CmtViewCopyWithImpl<$Res>
    implements $CmtViewCopyWith<$Res> {
  _$CmtViewCopyWithImpl(this._self, this._then);

  final CmtView _self;
  final $Res Function(CmtView) _then;

/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? lat = null,Object? lon = null,Object? depthKm = null,Object? shiftS = null,Object? mt = null,Object? m0 = null,Object? mw = freezed,Object? dc = null,Object? plane1 = null,Object? plane2 = null,Object? vr = freezed,Object? nSta = null,Object? nComp = null,Object? gapDeg = freezed,Object? bandLo = null,Object? bandHi = null,Object? quality = null,Object? fits = null,Object? misfit = freezed,}) {
  return _then(CmtView(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,shiftS: null == shiftS ? _self.shiftS : shiftS // ignore: cast_nullable_to_non_nullable
as double,mt: null == mt ? _self.mt : mt // ignore: cast_nullable_to_non_nullable
as List<double>,m0: null == m0 ? _self.m0 : m0 // ignore: cast_nullable_to_non_nullable
as double,mw: freezed == mw ? _self.mw : mw // ignore: cast_nullable_to_non_nullable
as double?,dc: null == dc ? _self.dc : dc // ignore: cast_nullable_to_non_nullable
as double,plane1: null == plane1 ? _self.plane1 : plane1 // ignore: cast_nullable_to_non_nullable
as FocalPlaneView,plane2: null == plane2 ? _self.plane2 : plane2 // ignore: cast_nullable_to_non_nullable
as FocalPlaneView,vr: freezed == vr ? _self.vr : vr // ignore: cast_nullable_to_non_nullable
as double?,nSta: null == nSta ? _self.nSta : nSta // ignore: cast_nullable_to_non_nullable
as int,nComp: null == nComp ? _self.nComp : nComp // ignore: cast_nullable_to_non_nullable
as int,gapDeg: freezed == gapDeg ? _self.gapDeg : gapDeg // ignore: cast_nullable_to_non_nullable
as double?,bandLo: null == bandLo ? _self.bandLo : bandLo // ignore: cast_nullable_to_non_nullable
as double,bandHi: null == bandHi ? _self.bandHi : bandHi // ignore: cast_nullable_to_non_nullable
as double,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String,fits: null == fits ? _self.fits : fits // ignore: cast_nullable_to_non_nullable
as List<CmtFitView>,misfit: freezed == misfit ? _self.misfit : misfit // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocalPlaneViewCopyWith<$Res> get plane1 {
  
  return $FocalPlaneViewCopyWith<$Res>(_self.plane1, (value) {
    return _then(_self.copyWith(plane1: value));
  });
}/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocalPlaneViewCopyWith<$Res> get plane2 {
  
  return $FocalPlaneViewCopyWith<$Res>(_self.plane2, (value) {
    return _then(_self.copyWith(plane2: value));
  });
}
}


/// Adds pattern-matching-related methods to [CmtView].
extension CmtViewPatterns on CmtView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CmtView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CmtView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CmtView value)  $default,){
final _that = this;
switch (_that) {
case _CmtView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CmtView value)?  $default,){
final _that = this;
switch (_that) {
case _CmtView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double lat,  double lon,  double depthKm,  double shiftS,  List<double> mt,  double m0,  double? mw,  double dc,  FocalPlaneView plane1,  FocalPlaneView plane2,  double? vr,  int nSta,  int nComp,  double? gapDeg,  double bandLo,  double bandHi,  String quality,  List<CmtFitView> fits,  double? misfit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CmtView() when $default != null:
return $default(_that.lat,_that.lon,_that.depthKm,_that.shiftS,_that.mt,_that.m0,_that.mw,_that.dc,_that.plane1,_that.plane2,_that.vr,_that.nSta,_that.nComp,_that.gapDeg,_that.bandLo,_that.bandHi,_that.quality,_that.fits,_that.misfit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double lat,  double lon,  double depthKm,  double shiftS,  List<double> mt,  double m0,  double? mw,  double dc,  FocalPlaneView plane1,  FocalPlaneView plane2,  double? vr,  int nSta,  int nComp,  double? gapDeg,  double bandLo,  double bandHi,  String quality,  List<CmtFitView> fits,  double? misfit)  $default,) {final _that = this;
switch (_that) {
case _CmtView():
return $default(_that.lat,_that.lon,_that.depthKm,_that.shiftS,_that.mt,_that.m0,_that.mw,_that.dc,_that.plane1,_that.plane2,_that.vr,_that.nSta,_that.nComp,_that.gapDeg,_that.bandLo,_that.bandHi,_that.quality,_that.fits,_that.misfit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double lat,  double lon,  double depthKm,  double shiftS,  List<double> mt,  double m0,  double? mw,  double dc,  FocalPlaneView plane1,  FocalPlaneView plane2,  double? vr,  int nSta,  int nComp,  double? gapDeg,  double bandLo,  double bandHi,  String quality,  List<CmtFitView> fits,  double? misfit)?  $default,) {final _that = this;
switch (_that) {
case _CmtView() when $default != null:
return $default(_that.lat,_that.lon,_that.depthKm,_that.shiftS,_that.mt,_that.m0,_that.mw,_that.dc,_that.plane1,_that.plane2,_that.vr,_that.nSta,_that.nComp,_that.gapDeg,_that.bandLo,_that.bandHi,_that.quality,_that.fits,_that.misfit);case _:
  return null;

}
}

}

/// @nodoc


class _CmtView implements CmtView {
  const _CmtView({required this.lat, required this.lon, required this.depthKm, required this.shiftS, required this.mt, required this.m0, required this.mw, required this.dc, required this.plane1, required this.plane2, required this.vr, required this.nSta, required this.nComp, required this.gapDeg, required this.bandLo, required this.bandHi, required this.quality, this.fits = const <CmtFitView>[], this.misfit});
  

@override final  double lat;
@override final  double lon;
@override final  double depthKm;
@override final  double shiftS;
@override final  List<double> mt;
@override final  double m0;
@override final  double? mw;
@override final  double dc;
@override final  FocalPlaneView plane1;
@override final  FocalPlaneView plane2;
@override final  double? vr;
@override final  int nSta;
@override final  int nComp;
@override final  double? gapDeg;
@override final  double bandLo;
@override final  double bandHi;
@override final  String quality;
@override@JsonKey() final  List<CmtFitView> fits;
@override final  double? misfit;

/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CmtViewCopyWith<_CmtView> get copyWith => __$CmtViewCopyWithImpl<_CmtView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CmtView&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.shiftS, shiftS) || other.shiftS == shiftS)&&const DeepCollectionEquality().equals(other.mt, mt)&&(identical(other.m0, m0) || other.m0 == m0)&&(identical(other.mw, mw) || other.mw == mw)&&(identical(other.dc, dc) || other.dc == dc)&&(identical(other.plane1, plane1) || other.plane1 == plane1)&&(identical(other.plane2, plane2) || other.plane2 == plane2)&&(identical(other.vr, vr) || other.vr == vr)&&(identical(other.nSta, nSta) || other.nSta == nSta)&&(identical(other.nComp, nComp) || other.nComp == nComp)&&(identical(other.gapDeg, gapDeg) || other.gapDeg == gapDeg)&&(identical(other.bandLo, bandLo) || other.bandLo == bandLo)&&(identical(other.bandHi, bandHi) || other.bandHi == bandHi)&&(identical(other.quality, quality) || other.quality == quality)&&const DeepCollectionEquality().equals(other.fits, fits)&&(identical(other.misfit, misfit) || other.misfit == misfit));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,lat,lon,depthKm,shiftS,const DeepCollectionEquality().hash(mt),m0,mw,dc,plane1,plane2,vr,nSta,nComp,gapDeg,bandLo,bandHi,quality,const DeepCollectionEquality().hash(fits),misfit]);
}

@override
String toString() {
    return 'CmtView(lat: $lat, lon: $lon, depthKm: $depthKm, shiftS: $shiftS, mt: $mt, m0: $m0, mw: $mw, dc: $dc, plane1: $plane1, plane2: $plane2, vr: $vr, nSta: $nSta, nComp: $nComp, gapDeg: $gapDeg, bandLo: $bandLo, bandHi: $bandHi, quality: $quality, fits: $fits, misfit: $misfit)';
}


}

/// @nodoc
abstract mixin class _$CmtViewCopyWith<$Res> implements $CmtViewCopyWith<$Res> {
  factory _$CmtViewCopyWith(_CmtView value, $Res Function(_CmtView) _then) = __$CmtViewCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lon, double depthKm, double shiftS, List<double> mt, double m0, double? mw, double dc, FocalPlaneView plane1, FocalPlaneView plane2, double? vr, int nSta, int nComp, double? gapDeg, double bandLo, double bandHi, String quality, List<CmtFitView> fits, double? misfit
});


@override $FocalPlaneViewCopyWith<$Res> get plane1;@override $FocalPlaneViewCopyWith<$Res> get plane2;

}
/// @nodoc
class __$CmtViewCopyWithImpl<$Res>
    implements _$CmtViewCopyWith<$Res> {
  __$CmtViewCopyWithImpl(this._self, this._then);

  final _CmtView _self;
  final $Res Function(_CmtView) _then;

/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lon = null,Object? depthKm = null,Object? shiftS = null,Object? mt = null,Object? m0 = null,Object? mw = freezed,Object? dc = null,Object? plane1 = null,Object? plane2 = null,Object? vr = freezed,Object? nSta = null,Object? nComp = null,Object? gapDeg = freezed,Object? bandLo = null,Object? bandHi = null,Object? quality = null,Object? fits = null,Object? misfit = freezed,}) {
  return _then(_CmtView(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,shiftS: null == shiftS ? _self.shiftS : shiftS // ignore: cast_nullable_to_non_nullable
as double,mt: null == mt ? _self.mt : mt // ignore: cast_nullable_to_non_nullable
as List<double>,m0: null == m0 ? _self.m0 : m0 // ignore: cast_nullable_to_non_nullable
as double,mw: freezed == mw ? _self.mw : mw // ignore: cast_nullable_to_non_nullable
as double?,dc: null == dc ? _self.dc : dc // ignore: cast_nullable_to_non_nullable
as double,plane1: null == plane1 ? _self.plane1 : plane1 // ignore: cast_nullable_to_non_nullable
as FocalPlaneView,plane2: null == plane2 ? _self.plane2 : plane2 // ignore: cast_nullable_to_non_nullable
as FocalPlaneView,vr: freezed == vr ? _self.vr : vr // ignore: cast_nullable_to_non_nullable
as double?,nSta: null == nSta ? _self.nSta : nSta // ignore: cast_nullable_to_non_nullable
as int,nComp: null == nComp ? _self.nComp : nComp // ignore: cast_nullable_to_non_nullable
as int,gapDeg: freezed == gapDeg ? _self.gapDeg : gapDeg // ignore: cast_nullable_to_non_nullable
as double?,bandLo: null == bandLo ? _self.bandLo : bandLo // ignore: cast_nullable_to_non_nullable
as double,bandHi: null == bandHi ? _self.bandHi : bandHi // ignore: cast_nullable_to_non_nullable
as double,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String,fits: null == fits ? _self.fits : fits // ignore: cast_nullable_to_non_nullable
as List<CmtFitView>,misfit: freezed == misfit ? _self.misfit : misfit // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocalPlaneViewCopyWith<$Res> get plane1 {
  
  return $FocalPlaneViewCopyWith<$Res>(_self.plane1, (value) {
    return _then(_self.copyWith(plane1: value));
  });
}/// Create a copy of CmtView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FocalPlaneViewCopyWith<$Res> get plane2 {
  
  return $FocalPlaneViewCopyWith<$Res>(_self.plane2, (value) {
    return _then(_self.copyWith(plane2: value));
  });
}
}

// dart format on
