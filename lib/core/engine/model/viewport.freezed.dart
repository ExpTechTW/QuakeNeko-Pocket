// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'viewport.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RowSpec {

 Nslc get nslc; RowKind get kind; double? get spectroWindowS;
/// Create a copy of RowSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RowSpecCopyWith<RowSpec> get copyWith => _$RowSpecCopyWithImpl<RowSpec>(this as RowSpec, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RowSpec;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RowSpec&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.spectroWindowS, _this.spectroWindowS) || other.spectroWindowS == _this.spectroWindowS));
}


@override
int get hashCode {
  final _this = this as RowSpec;
  return Object.hash(runtimeType,_this.nslc,_this.kind,_this.spectroWindowS);
}

@override
String toString() {
  final _this = this as RowSpec;
  return 'RowSpec(nslc: ${_this.nslc}, kind: ${_this.kind}, spectroWindowS: ${_this.spectroWindowS})';
}


}

/// @nodoc
abstract mixin class $RowSpecCopyWith<$Res>  {
  factory $RowSpecCopyWith(RowSpec value, $Res Function(RowSpec) _then) = _$RowSpecCopyWithImpl;
@useResult
$Res call({
 Nslc nslc, RowKind kind, double? spectroWindowS
});


$NslcCopyWith<$Res> get nslc;

}
/// @nodoc
class _$RowSpecCopyWithImpl<$Res>
    implements $RowSpecCopyWith<$Res> {
  _$RowSpecCopyWithImpl(this._self, this._then);

  final RowSpec _self;
  final $Res Function(RowSpec) _then;

/// Create a copy of RowSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nslc = null,Object? kind = null,Object? spectroWindowS = freezed,}) {
  return _then(RowSpec(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as Nslc,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,spectroWindowS: freezed == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of RowSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NslcCopyWith<$Res> get nslc {
  
  return $NslcCopyWith<$Res>(_self.nslc, (value) {
    return _then(_self.copyWith(nslc: value));
  });
}
}


/// Adds pattern-matching-related methods to [RowSpec].
extension RowSpecPatterns on RowSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RowSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RowSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RowSpec value)  $default,){
final _that = this;
switch (_that) {
case _RowSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RowSpec value)?  $default,){
final _that = this;
switch (_that) {
case _RowSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Nslc nslc,  RowKind kind,  double? spectroWindowS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RowSpec() when $default != null:
return $default(_that.nslc,_that.kind,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Nslc nslc,  RowKind kind,  double? spectroWindowS)  $default,) {final _that = this;
switch (_that) {
case _RowSpec():
return $default(_that.nslc,_that.kind,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Nslc nslc,  RowKind kind,  double? spectroWindowS)?  $default,) {final _that = this;
switch (_that) {
case _RowSpec() when $default != null:
return $default(_that.nslc,_that.kind,_that.spectroWindowS);case _:
  return null;

}
}

}

/// @nodoc


class _RowSpec extends RowSpec {
  const _RowSpec({required this.nslc, this.kind = RowKind.wave, this.spectroWindowS}): super._();
  

@override final  Nslc nslc;
@override@JsonKey() final  RowKind kind;
@override final  double? spectroWindowS;

/// Create a copy of RowSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RowSpecCopyWith<_RowSpec> get copyWith => __$RowSpecCopyWithImpl<_RowSpec>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RowSpec&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.spectroWindowS, spectroWindowS) || other.spectroWindowS == spectroWindowS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nslc,kind,spectroWindowS);
}

@override
String toString() {
    return 'RowSpec(nslc: $nslc, kind: $kind, spectroWindowS: $spectroWindowS)';
}


}

/// @nodoc
abstract mixin class _$RowSpecCopyWith<$Res> implements $RowSpecCopyWith<$Res> {
  factory _$RowSpecCopyWith(_RowSpec value, $Res Function(_RowSpec) _then) = __$RowSpecCopyWithImpl;
@override @useResult
$Res call({
 Nslc nslc, RowKind kind, double? spectroWindowS
});


@override $NslcCopyWith<$Res> get nslc;

}
/// @nodoc
class __$RowSpecCopyWithImpl<$Res>
    implements _$RowSpecCopyWith<$Res> {
  __$RowSpecCopyWithImpl(this._self, this._then);

  final _RowSpec _self;
  final $Res Function(_RowSpec) _then;

/// Create a copy of RowSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nslc = null,Object? kind = null,Object? spectroWindowS = freezed,}) {
  return _then(_RowSpec(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as Nslc,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,spectroWindowS: freezed == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of RowSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NslcCopyWith<$Res> get nslc {
  
  return $NslcCopyWith<$Res>(_self.nslc, (value) {
    return _then(_self.copyWith(nslc: value));
  });
}
}

/// @nodoc
mixin _$TimeWindow {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TimeWindow);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TimeWindow()';
}


}

/// @nodoc
class $TimeWindowCopyWith<$Res>  {
$TimeWindowCopyWith(TimeWindow _, $Res Function(TimeWindow) __);
}


/// Adds pattern-matching-related methods to [TimeWindow].
extension TimeWindowPatterns on TimeWindow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LiveWindow value)?  live,TResult Function( FixedWindow value)?  fixed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LiveWindow() when live != null:
return live(_that);case FixedWindow() when fixed != null:
return fixed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LiveWindow value)  live,required TResult Function( FixedWindow value)  fixed,}){
final _that = this;
switch (_that) {
case LiveWindow():
return live(_that);case FixedWindow():
return fixed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LiveWindow value)?  live,TResult? Function( FixedWindow value)?  fixed,}){
final _that = this;
switch (_that) {
case LiveWindow() when live != null:
return live(_that);case FixedWindow() when fixed != null:
return fixed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double spanS)?  live,TResult Function( double t0,  double t1)?  fixed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LiveWindow() when live != null:
return live(_that.spanS);case FixedWindow() when fixed != null:
return fixed(_that.t0,_that.t1);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double spanS)  live,required TResult Function( double t0,  double t1)  fixed,}) {final _that = this;
switch (_that) {
case LiveWindow():
return live(_that.spanS);case FixedWindow():
return fixed(_that.t0,_that.t1);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double spanS)?  live,TResult? Function( double t0,  double t1)?  fixed,}) {final _that = this;
switch (_that) {
case LiveWindow() when live != null:
return live(_that.spanS);case FixedWindow() when fixed != null:
return fixed(_that.t0,_that.t1);case _:
  return null;

}
}

}

/// @nodoc


class LiveWindow extends TimeWindow {
  const LiveWindow(this.spanS): super._();
  

 final  double spanS;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveWindowCopyWith<LiveWindow> get copyWith => _$LiveWindowCopyWithImpl<LiveWindow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveWindow&&(identical(other.spanS, spanS) || other.spanS == spanS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,spanS);
}

@override
String toString() {
    return 'TimeWindow.live(spanS: $spanS)';
}


}

/// @nodoc
abstract mixin class $LiveWindowCopyWith<$Res> implements $TimeWindowCopyWith<$Res> {
  factory $LiveWindowCopyWith(LiveWindow value, $Res Function(LiveWindow) _then) = _$LiveWindowCopyWithImpl;
@useResult
$Res call({
 double spanS
});




}
/// @nodoc
class _$LiveWindowCopyWithImpl<$Res>
    implements $LiveWindowCopyWith<$Res> {
  _$LiveWindowCopyWithImpl(this._self, this._then);

  final LiveWindow _self;
  final $Res Function(LiveWindow) _then;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? spanS = null,}) {
  return _then(LiveWindow(
null == spanS ? _self.spanS : spanS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class FixedWindow extends TimeWindow {
  const FixedWindow(this.t0, this.t1): super._();
  

 final  double t0;
 final  double t1;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FixedWindowCopyWith<FixedWindow> get copyWith => _$FixedWindowCopyWithImpl<FixedWindow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FixedWindow&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1));
}


@override
int get hashCode {
    return Object.hash(runtimeType,t0,t1);
}

@override
String toString() {
    return 'TimeWindow.fixed(t0: $t0, t1: $t1)';
}


}

/// @nodoc
abstract mixin class $FixedWindowCopyWith<$Res> implements $TimeWindowCopyWith<$Res> {
  factory $FixedWindowCopyWith(FixedWindow value, $Res Function(FixedWindow) _then) = _$FixedWindowCopyWithImpl;
@useResult
$Res call({
 double t0, double t1
});




}
/// @nodoc
class _$FixedWindowCopyWithImpl<$Res>
    implements $FixedWindowCopyWith<$Res> {
  _$FixedWindowCopyWithImpl(this._self, this._then);

  final FixedWindow _self;
  final $Res Function(FixedWindow) _then;

/// Create a copy of TimeWindow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? t0 = null,Object? t1 = null,}) {
  return _then(FixedWindow(
null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$WaveFilter {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WaveFilter);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WaveFilter()';
}


}

/// @nodoc
class $WaveFilterCopyWith<$Res>  {
$WaveFilterCopyWith(WaveFilter _, $Res Function(WaveFilter) __);
}


/// Adds pattern-matching-related methods to [WaveFilter].
extension WaveFilterPatterns on WaveFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NoFilter value)?  none,TResult Function( HighpassFilter value)?  highpass,TResult Function( LowpassFilter value)?  lowpass,TResult Function( BandpassFilter value)?  bandpass,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NoFilter() when none != null:
return none(_that);case HighpassFilter() when highpass != null:
return highpass(_that);case LowpassFilter() when lowpass != null:
return lowpass(_that);case BandpassFilter() when bandpass != null:
return bandpass(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NoFilter value)  none,required TResult Function( HighpassFilter value)  highpass,required TResult Function( LowpassFilter value)  lowpass,required TResult Function( BandpassFilter value)  bandpass,}){
final _that = this;
switch (_that) {
case NoFilter():
return none(_that);case HighpassFilter():
return highpass(_that);case LowpassFilter():
return lowpass(_that);case BandpassFilter():
return bandpass(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NoFilter value)?  none,TResult? Function( HighpassFilter value)?  highpass,TResult? Function( LowpassFilter value)?  lowpass,TResult? Function( BandpassFilter value)?  bandpass,}){
final _that = this;
switch (_that) {
case NoFilter() when none != null:
return none(_that);case HighpassFilter() when highpass != null:
return highpass(_that);case LowpassFilter() when lowpass != null:
return lowpass(_that);case BandpassFilter() when bandpass != null:
return bandpass(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  none,TResult Function( double lowHz,  int order,  bool zeroPhase)?  highpass,TResult Function( double highHz,  int order,  bool zeroPhase)?  lowpass,TResult Function( double lowHz,  double highHz,  int order,  bool zeroPhase)?  bandpass,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NoFilter() when none != null:
return none();case HighpassFilter() when highpass != null:
return highpass(_that.lowHz,_that.order,_that.zeroPhase);case LowpassFilter() when lowpass != null:
return lowpass(_that.highHz,_that.order,_that.zeroPhase);case BandpassFilter() when bandpass != null:
return bandpass(_that.lowHz,_that.highHz,_that.order,_that.zeroPhase);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  none,required TResult Function( double lowHz,  int order,  bool zeroPhase)  highpass,required TResult Function( double highHz,  int order,  bool zeroPhase)  lowpass,required TResult Function( double lowHz,  double highHz,  int order,  bool zeroPhase)  bandpass,}) {final _that = this;
switch (_that) {
case NoFilter():
return none();case HighpassFilter():
return highpass(_that.lowHz,_that.order,_that.zeroPhase);case LowpassFilter():
return lowpass(_that.highHz,_that.order,_that.zeroPhase);case BandpassFilter():
return bandpass(_that.lowHz,_that.highHz,_that.order,_that.zeroPhase);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  none,TResult? Function( double lowHz,  int order,  bool zeroPhase)?  highpass,TResult? Function( double highHz,  int order,  bool zeroPhase)?  lowpass,TResult? Function( double lowHz,  double highHz,  int order,  bool zeroPhase)?  bandpass,}) {final _that = this;
switch (_that) {
case NoFilter() when none != null:
return none();case HighpassFilter() when highpass != null:
return highpass(_that.lowHz,_that.order,_that.zeroPhase);case LowpassFilter() when lowpass != null:
return lowpass(_that.highHz,_that.order,_that.zeroPhase);case BandpassFilter() when bandpass != null:
return bandpass(_that.lowHz,_that.highHz,_that.order,_that.zeroPhase);case _:
  return null;

}
}

}

/// @nodoc


class NoFilter extends WaveFilter {
  const NoFilter(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NoFilter);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WaveFilter.none()';
}


}




/// @nodoc


class HighpassFilter extends WaveFilter {
  const HighpassFilter({required this.lowHz, this.order = defaultFilterOrder, this.zeroPhase = false}): super._();
  

 final  double lowHz;
@JsonKey() final  int order;
@JsonKey() final  bool zeroPhase;

/// Create a copy of WaveFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HighpassFilterCopyWith<HighpassFilter> get copyWith => _$HighpassFilterCopyWithImpl<HighpassFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HighpassFilter&&(identical(other.lowHz, lowHz) || other.lowHz == lowHz)&&(identical(other.order, order) || other.order == order)&&(identical(other.zeroPhase, zeroPhase) || other.zeroPhase == zeroPhase));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lowHz,order,zeroPhase);
}

@override
String toString() {
    return 'WaveFilter.highpass(lowHz: $lowHz, order: $order, zeroPhase: $zeroPhase)';
}


}

/// @nodoc
abstract mixin class $HighpassFilterCopyWith<$Res> implements $WaveFilterCopyWith<$Res> {
  factory $HighpassFilterCopyWith(HighpassFilter value, $Res Function(HighpassFilter) _then) = _$HighpassFilterCopyWithImpl;
@useResult
$Res call({
 double lowHz, int order, bool zeroPhase
});




}
/// @nodoc
class _$HighpassFilterCopyWithImpl<$Res>
    implements $HighpassFilterCopyWith<$Res> {
  _$HighpassFilterCopyWithImpl(this._self, this._then);

  final HighpassFilter _self;
  final $Res Function(HighpassFilter) _then;

/// Create a copy of WaveFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lowHz = null,Object? order = null,Object? zeroPhase = null,}) {
  return _then(HighpassFilter(
lowHz: null == lowHz ? _self.lowHz : lowHz // ignore: cast_nullable_to_non_nullable
as double,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,zeroPhase: null == zeroPhase ? _self.zeroPhase : zeroPhase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class LowpassFilter extends WaveFilter {
  const LowpassFilter({required this.highHz, this.order = defaultFilterOrder, this.zeroPhase = false}): super._();
  

 final  double highHz;
@JsonKey() final  int order;
@JsonKey() final  bool zeroPhase;

/// Create a copy of WaveFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LowpassFilterCopyWith<LowpassFilter> get copyWith => _$LowpassFilterCopyWithImpl<LowpassFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LowpassFilter&&(identical(other.highHz, highHz) || other.highHz == highHz)&&(identical(other.order, order) || other.order == order)&&(identical(other.zeroPhase, zeroPhase) || other.zeroPhase == zeroPhase));
}


@override
int get hashCode {
    return Object.hash(runtimeType,highHz,order,zeroPhase);
}

@override
String toString() {
    return 'WaveFilter.lowpass(highHz: $highHz, order: $order, zeroPhase: $zeroPhase)';
}


}

/// @nodoc
abstract mixin class $LowpassFilterCopyWith<$Res> implements $WaveFilterCopyWith<$Res> {
  factory $LowpassFilterCopyWith(LowpassFilter value, $Res Function(LowpassFilter) _then) = _$LowpassFilterCopyWithImpl;
@useResult
$Res call({
 double highHz, int order, bool zeroPhase
});




}
/// @nodoc
class _$LowpassFilterCopyWithImpl<$Res>
    implements $LowpassFilterCopyWith<$Res> {
  _$LowpassFilterCopyWithImpl(this._self, this._then);

  final LowpassFilter _self;
  final $Res Function(LowpassFilter) _then;

/// Create a copy of WaveFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? highHz = null,Object? order = null,Object? zeroPhase = null,}) {
  return _then(LowpassFilter(
highHz: null == highHz ? _self.highHz : highHz // ignore: cast_nullable_to_non_nullable
as double,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,zeroPhase: null == zeroPhase ? _self.zeroPhase : zeroPhase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BandpassFilter extends WaveFilter {
  const BandpassFilter({required this.lowHz, required this.highHz, this.order = defaultFilterOrder, this.zeroPhase = false}): super._();
  

 final  double lowHz;
 final  double highHz;
@JsonKey() final  int order;
@JsonKey() final  bool zeroPhase;

/// Create a copy of WaveFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BandpassFilterCopyWith<BandpassFilter> get copyWith => _$BandpassFilterCopyWithImpl<BandpassFilter>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BandpassFilter&&(identical(other.lowHz, lowHz) || other.lowHz == lowHz)&&(identical(other.highHz, highHz) || other.highHz == highHz)&&(identical(other.order, order) || other.order == order)&&(identical(other.zeroPhase, zeroPhase) || other.zeroPhase == zeroPhase));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lowHz,highHz,order,zeroPhase);
}

@override
String toString() {
    return 'WaveFilter.bandpass(lowHz: $lowHz, highHz: $highHz, order: $order, zeroPhase: $zeroPhase)';
}


}

/// @nodoc
abstract mixin class $BandpassFilterCopyWith<$Res> implements $WaveFilterCopyWith<$Res> {
  factory $BandpassFilterCopyWith(BandpassFilter value, $Res Function(BandpassFilter) _then) = _$BandpassFilterCopyWithImpl;
@useResult
$Res call({
 double lowHz, double highHz, int order, bool zeroPhase
});




}
/// @nodoc
class _$BandpassFilterCopyWithImpl<$Res>
    implements $BandpassFilterCopyWith<$Res> {
  _$BandpassFilterCopyWithImpl(this._self, this._then);

  final BandpassFilter _self;
  final $Res Function(BandpassFilter) _then;

/// Create a copy of WaveFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? lowHz = null,Object? highHz = null,Object? order = null,Object? zeroPhase = null,}) {
  return _then(BandpassFilter(
lowHz: null == lowHz ? _self.lowHz : lowHz // ignore: cast_nullable_to_non_nullable
as double,highHz: null == highHz ? _self.highHz : highHz // ignore: cast_nullable_to_non_nullable
as double,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,zeroPhase: null == zeroPhase ? _self.zeroPhase : zeroPhase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$DisplayOptions {

 int get utcOffsetSecs; WaveFilter get filter; double? get axisPxWidth;
/// Create a copy of DisplayOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayOptionsCopyWith<DisplayOptions> get copyWith => _$DisplayOptionsCopyWithImpl<DisplayOptions>(this as DisplayOptions, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DisplayOptions;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayOptions&&(identical(other.utcOffsetSecs, _this.utcOffsetSecs) || other.utcOffsetSecs == _this.utcOffsetSecs)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.axisPxWidth, _this.axisPxWidth) || other.axisPxWidth == _this.axisPxWidth));
}


@override
int get hashCode {
  final _this = this as DisplayOptions;
  return Object.hash(runtimeType,_this.utcOffsetSecs,_this.filter,_this.axisPxWidth);
}

@override
String toString() {
  final _this = this as DisplayOptions;
  return 'DisplayOptions(utcOffsetSecs: ${_this.utcOffsetSecs}, filter: ${_this.filter}, axisPxWidth: ${_this.axisPxWidth})';
}


}

/// @nodoc
abstract mixin class $DisplayOptionsCopyWith<$Res>  {
  factory $DisplayOptionsCopyWith(DisplayOptions value, $Res Function(DisplayOptions) _then) = _$DisplayOptionsCopyWithImpl;
@useResult
$Res call({
 int utcOffsetSecs, WaveFilter filter, double? axisPxWidth
});


$WaveFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$DisplayOptionsCopyWithImpl<$Res>
    implements $DisplayOptionsCopyWith<$Res> {
  _$DisplayOptionsCopyWithImpl(this._self, this._then);

  final DisplayOptions _self;
  final $Res Function(DisplayOptions) _then;

/// Create a copy of DisplayOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? utcOffsetSecs = null,Object? filter = null,Object? axisPxWidth = freezed,}) {
  return _then(DisplayOptions(
utcOffsetSecs: null == utcOffsetSecs ? _self.utcOffsetSecs : utcOffsetSecs // ignore: cast_nullable_to_non_nullable
as int,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WaveFilter,axisPxWidth: freezed == axisPxWidth ? _self.axisPxWidth : axisPxWidth // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of DisplayOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get filter {
  
  return $WaveFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [DisplayOptions].
extension DisplayOptionsPatterns on DisplayOptions {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplayOptions value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplayOptions() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplayOptions value)  $default,){
final _that = this;
switch (_that) {
case _DisplayOptions():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplayOptions value)?  $default,){
final _that = this;
switch (_that) {
case _DisplayOptions() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int utcOffsetSecs,  WaveFilter filter,  double? axisPxWidth)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplayOptions() when $default != null:
return $default(_that.utcOffsetSecs,_that.filter,_that.axisPxWidth);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int utcOffsetSecs,  WaveFilter filter,  double? axisPxWidth)  $default,) {final _that = this;
switch (_that) {
case _DisplayOptions():
return $default(_that.utcOffsetSecs,_that.filter,_that.axisPxWidth);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int utcOffsetSecs,  WaveFilter filter,  double? axisPxWidth)?  $default,) {final _that = this;
switch (_that) {
case _DisplayOptions() when $default != null:
return $default(_that.utcOffsetSecs,_that.filter,_that.axisPxWidth);case _:
  return null;

}
}

}

/// @nodoc


class _DisplayOptions extends DisplayOptions {
  const _DisplayOptions({required this.utcOffsetSecs, this.filter = const NoFilter(), this.axisPxWidth}): super._();
  

@override final  int utcOffsetSecs;
@override@JsonKey() final  WaveFilter filter;
@override final  double? axisPxWidth;

/// Create a copy of DisplayOptions
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplayOptionsCopyWith<_DisplayOptions> get copyWith => __$DisplayOptionsCopyWithImpl<_DisplayOptions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplayOptions&&(identical(other.utcOffsetSecs, utcOffsetSecs) || other.utcOffsetSecs == utcOffsetSecs)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.axisPxWidth, axisPxWidth) || other.axisPxWidth == axisPxWidth));
}


@override
int get hashCode {
    return Object.hash(runtimeType,utcOffsetSecs,filter,axisPxWidth);
}

@override
String toString() {
    return 'DisplayOptions(utcOffsetSecs: $utcOffsetSecs, filter: $filter, axisPxWidth: $axisPxWidth)';
}


}

/// @nodoc
abstract mixin class _$DisplayOptionsCopyWith<$Res> implements $DisplayOptionsCopyWith<$Res> {
  factory _$DisplayOptionsCopyWith(_DisplayOptions value, $Res Function(_DisplayOptions) _then) = __$DisplayOptionsCopyWithImpl;
@override @useResult
$Res call({
 int utcOffsetSecs, WaveFilter filter, double? axisPxWidth
});


@override $WaveFilterCopyWith<$Res> get filter;

}
/// @nodoc
class __$DisplayOptionsCopyWithImpl<$Res>
    implements _$DisplayOptionsCopyWith<$Res> {
  __$DisplayOptionsCopyWithImpl(this._self, this._then);

  final _DisplayOptions _self;
  final $Res Function(_DisplayOptions) _then;

/// Create a copy of DisplayOptions
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? utcOffsetSecs = null,Object? filter = null,Object? axisPxWidth = freezed,}) {
  return _then(_DisplayOptions(
utcOffsetSecs: null == utcOffsetSecs ? _self.utcOffsetSecs : utcOffsetSecs // ignore: cast_nullable_to_non_nullable
as int,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WaveFilter,axisPxWidth: freezed == axisPxWidth ? _self.axisPxWidth : axisPxWidth // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of DisplayOptions
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get filter {
  
  return $WaveFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc
mixin _$ViewportSpec {

 String get id; List<RowSpec> get rows; TimeWindow get window; double get pxWidth; DisplayOptions get display;
/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ViewportSpecCopyWith<ViewportSpec> get copyWith => _$ViewportSpecCopyWithImpl<ViewportSpec>(this as ViewportSpec, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ViewportSpec;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ViewportSpec&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.rows, _this.rows)&&(identical(other.window, _this.window) || other.window == _this.window)&&(identical(other.pxWidth, _this.pxWidth) || other.pxWidth == _this.pxWidth)&&(identical(other.display, _this.display) || other.display == _this.display));
}


@override
int get hashCode {
  final _this = this as ViewportSpec;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.rows),_this.window,_this.pxWidth,_this.display);
}

@override
String toString() {
  final _this = this as ViewportSpec;
  return 'ViewportSpec(id: ${_this.id}, rows: ${_this.rows}, window: ${_this.window}, pxWidth: ${_this.pxWidth}, display: ${_this.display})';
}


}

/// @nodoc
abstract mixin class $ViewportSpecCopyWith<$Res>  {
  factory $ViewportSpecCopyWith(ViewportSpec value, $Res Function(ViewportSpec) _then) = _$ViewportSpecCopyWithImpl;
@useResult
$Res call({
 String id, List<RowSpec> rows, TimeWindow window, double pxWidth, DisplayOptions display
});


$TimeWindowCopyWith<$Res> get window;$DisplayOptionsCopyWith<$Res> get display;

}
/// @nodoc
class _$ViewportSpecCopyWithImpl<$Res>
    implements $ViewportSpecCopyWith<$Res> {
  _$ViewportSpecCopyWithImpl(this._self, this._then);

  final ViewportSpec _self;
  final $Res Function(ViewportSpec) _then;

/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? rows = null,Object? window = null,Object? pxWidth = null,Object? display = null,}) {
  return _then(ViewportSpec(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<RowSpec>,window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as TimeWindow,pxWidth: null == pxWidth ? _self.pxWidth : pxWidth // ignore: cast_nullable_to_non_nullable
as double,display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as DisplayOptions,
  ));
}
/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get window {
  
  return $TimeWindowCopyWith<$Res>(_self.window, (value) {
    return _then(_self.copyWith(window: value));
  });
}/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayOptionsCopyWith<$Res> get display {
  
  return $DisplayOptionsCopyWith<$Res>(_self.display, (value) {
    return _then(_self.copyWith(display: value));
  });
}
}


/// Adds pattern-matching-related methods to [ViewportSpec].
extension ViewportSpecPatterns on ViewportSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ViewportSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ViewportSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ViewportSpec value)  $default,){
final _that = this;
switch (_that) {
case _ViewportSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ViewportSpec value)?  $default,){
final _that = this;
switch (_that) {
case _ViewportSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<RowSpec> rows,  TimeWindow window,  double pxWidth,  DisplayOptions display)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ViewportSpec() when $default != null:
return $default(_that.id,_that.rows,_that.window,_that.pxWidth,_that.display);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<RowSpec> rows,  TimeWindow window,  double pxWidth,  DisplayOptions display)  $default,) {final _that = this;
switch (_that) {
case _ViewportSpec():
return $default(_that.id,_that.rows,_that.window,_that.pxWidth,_that.display);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<RowSpec> rows,  TimeWindow window,  double pxWidth,  DisplayOptions display)?  $default,) {final _that = this;
switch (_that) {
case _ViewportSpec() when $default != null:
return $default(_that.id,_that.rows,_that.window,_that.pxWidth,_that.display);case _:
  return null;

}
}

}

/// @nodoc


class _ViewportSpec extends ViewportSpec {
  const _ViewportSpec({required this.id, required this.rows, required this.window, required this.pxWidth, required this.display}): super._();
  

@override final  String id;
@override final  List<RowSpec> rows;
@override final  TimeWindow window;
@override final  double pxWidth;
@override final  DisplayOptions display;

/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ViewportSpecCopyWith<_ViewportSpec> get copyWith => __$ViewportSpecCopyWithImpl<_ViewportSpec>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ViewportSpec&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.rows, rows)&&(identical(other.window, window) || other.window == window)&&(identical(other.pxWidth, pxWidth) || other.pxWidth == pxWidth)&&(identical(other.display, display) || other.display == display));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(rows),window,pxWidth,display);
}

@override
String toString() {
    return 'ViewportSpec(id: $id, rows: $rows, window: $window, pxWidth: $pxWidth, display: $display)';
}


}

/// @nodoc
abstract mixin class _$ViewportSpecCopyWith<$Res> implements $ViewportSpecCopyWith<$Res> {
  factory _$ViewportSpecCopyWith(_ViewportSpec value, $Res Function(_ViewportSpec) _then) = __$ViewportSpecCopyWithImpl;
@override @useResult
$Res call({
 String id, List<RowSpec> rows, TimeWindow window, double pxWidth, DisplayOptions display
});


@override $TimeWindowCopyWith<$Res> get window;@override $DisplayOptionsCopyWith<$Res> get display;

}
/// @nodoc
class __$ViewportSpecCopyWithImpl<$Res>
    implements _$ViewportSpecCopyWith<$Res> {
  __$ViewportSpecCopyWithImpl(this._self, this._then);

  final _ViewportSpec _self;
  final $Res Function(_ViewportSpec) _then;

/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? rows = null,Object? window = null,Object? pxWidth = null,Object? display = null,}) {
  return _then(_ViewportSpec(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<RowSpec>,window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as TimeWindow,pxWidth: null == pxWidth ? _self.pxWidth : pxWidth // ignore: cast_nullable_to_non_nullable
as double,display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as DisplayOptions,
  ));
}

/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get window {
  
  return $TimeWindowCopyWith<$Res>(_self.window, (value) {
    return _then(_self.copyWith(window: value));
  });
}/// Create a copy of ViewportSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayOptionsCopyWith<$Res> get display {
  
  return $DisplayOptionsCopyWith<$Res>(_self.display, (value) {
    return _then(_self.copyWith(display: value));
  });
}
}

/// @nodoc
mixin _$HelicorderSpec {

 String get id; Nslc get nslc; double get lineS; int get lines; double? get end; double get pxWidth; DisplayOptions get display; RowKind get kind; double? get spectroWindowS;
/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HelicorderSpecCopyWith<HelicorderSpec> get copyWith => _$HelicorderSpecCopyWithImpl<HelicorderSpec>(this as HelicorderSpec, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HelicorderSpec;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HelicorderSpec&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.lineS, _this.lineS) || other.lineS == _this.lineS)&&(identical(other.lines, _this.lines) || other.lines == _this.lines)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.pxWidth, _this.pxWidth) || other.pxWidth == _this.pxWidth)&&(identical(other.display, _this.display) || other.display == _this.display)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.spectroWindowS, _this.spectroWindowS) || other.spectroWindowS == _this.spectroWindowS));
}


@override
int get hashCode {
  final _this = this as HelicorderSpec;
  return Object.hash(runtimeType,_this.id,_this.nslc,_this.lineS,_this.lines,_this.end,_this.pxWidth,_this.display,_this.kind,_this.spectroWindowS);
}

@override
String toString() {
  final _this = this as HelicorderSpec;
  return 'HelicorderSpec(id: ${_this.id}, nslc: ${_this.nslc}, lineS: ${_this.lineS}, lines: ${_this.lines}, end: ${_this.end}, pxWidth: ${_this.pxWidth}, display: ${_this.display}, kind: ${_this.kind}, spectroWindowS: ${_this.spectroWindowS})';
}


}

/// @nodoc
abstract mixin class $HelicorderSpecCopyWith<$Res>  {
  factory $HelicorderSpecCopyWith(HelicorderSpec value, $Res Function(HelicorderSpec) _then) = _$HelicorderSpecCopyWithImpl;
@useResult
$Res call({
 String id, Nslc nslc, double lineS, int lines, double? end, double pxWidth, DisplayOptions display, RowKind kind, double? spectroWindowS
});


$NslcCopyWith<$Res> get nslc;$DisplayOptionsCopyWith<$Res> get display;

}
/// @nodoc
class _$HelicorderSpecCopyWithImpl<$Res>
    implements $HelicorderSpecCopyWith<$Res> {
  _$HelicorderSpecCopyWithImpl(this._self, this._then);

  final HelicorderSpec _self;
  final $Res Function(HelicorderSpec) _then;

/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nslc = null,Object? lineS = null,Object? lines = null,Object? end = freezed,Object? pxWidth = null,Object? display = null,Object? kind = null,Object? spectroWindowS = freezed,}) {
  return _then(HelicorderSpec(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as Nslc,lineS: null == lineS ? _self.lineS : lineS // ignore: cast_nullable_to_non_nullable
as double,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as int,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,pxWidth: null == pxWidth ? _self.pxWidth : pxWidth // ignore: cast_nullable_to_non_nullable
as double,display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as DisplayOptions,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,spectroWindowS: freezed == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NslcCopyWith<$Res> get nslc {
  
  return $NslcCopyWith<$Res>(_self.nslc, (value) {
    return _then(_self.copyWith(nslc: value));
  });
}/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayOptionsCopyWith<$Res> get display {
  
  return $DisplayOptionsCopyWith<$Res>(_self.display, (value) {
    return _then(_self.copyWith(display: value));
  });
}
}


/// Adds pattern-matching-related methods to [HelicorderSpec].
extension HelicorderSpecPatterns on HelicorderSpec {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HelicorderSpec value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HelicorderSpec() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HelicorderSpec value)  $default,){
final _that = this;
switch (_that) {
case _HelicorderSpec():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HelicorderSpec value)?  $default,){
final _that = this;
switch (_that) {
case _HelicorderSpec() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  Nslc nslc,  double lineS,  int lines,  double? end,  double pxWidth,  DisplayOptions display,  RowKind kind,  double? spectroWindowS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HelicorderSpec() when $default != null:
return $default(_that.id,_that.nslc,_that.lineS,_that.lines,_that.end,_that.pxWidth,_that.display,_that.kind,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  Nslc nslc,  double lineS,  int lines,  double? end,  double pxWidth,  DisplayOptions display,  RowKind kind,  double? spectroWindowS)  $default,) {final _that = this;
switch (_that) {
case _HelicorderSpec():
return $default(_that.id,_that.nslc,_that.lineS,_that.lines,_that.end,_that.pxWidth,_that.display,_that.kind,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  Nslc nslc,  double lineS,  int lines,  double? end,  double pxWidth,  DisplayOptions display,  RowKind kind,  double? spectroWindowS)?  $default,) {final _that = this;
switch (_that) {
case _HelicorderSpec() when $default != null:
return $default(_that.id,_that.nslc,_that.lineS,_that.lines,_that.end,_that.pxWidth,_that.display,_that.kind,_that.spectroWindowS);case _:
  return null;

}
}

}

/// @nodoc


class _HelicorderSpec extends HelicorderSpec {
  const _HelicorderSpec({this.id = helicorderId, required this.nslc, required this.lineS, required this.lines, required this.end, required this.pxWidth, required this.display, this.kind = RowKind.wave, this.spectroWindowS}): super._();
  

@override@JsonKey() final  String id;
@override final  Nslc nslc;
@override final  double lineS;
@override final  int lines;
@override final  double? end;
@override final  double pxWidth;
@override final  DisplayOptions display;
@override@JsonKey() final  RowKind kind;
@override final  double? spectroWindowS;

/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HelicorderSpecCopyWith<_HelicorderSpec> get copyWith => __$HelicorderSpecCopyWithImpl<_HelicorderSpec>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HelicorderSpec&&(identical(other.id, id) || other.id == id)&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.lineS, lineS) || other.lineS == lineS)&&(identical(other.lines, lines) || other.lines == lines)&&(identical(other.end, end) || other.end == end)&&(identical(other.pxWidth, pxWidth) || other.pxWidth == pxWidth)&&(identical(other.display, display) || other.display == display)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.spectroWindowS, spectroWindowS) || other.spectroWindowS == spectroWindowS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,nslc,lineS,lines,end,pxWidth,display,kind,spectroWindowS);
}

@override
String toString() {
    return 'HelicorderSpec(id: $id, nslc: $nslc, lineS: $lineS, lines: $lines, end: $end, pxWidth: $pxWidth, display: $display, kind: $kind, spectroWindowS: $spectroWindowS)';
}


}

/// @nodoc
abstract mixin class _$HelicorderSpecCopyWith<$Res> implements $HelicorderSpecCopyWith<$Res> {
  factory _$HelicorderSpecCopyWith(_HelicorderSpec value, $Res Function(_HelicorderSpec) _then) = __$HelicorderSpecCopyWithImpl;
@override @useResult
$Res call({
 String id, Nslc nslc, double lineS, int lines, double? end, double pxWidth, DisplayOptions display, RowKind kind, double? spectroWindowS
});


@override $NslcCopyWith<$Res> get nslc;@override $DisplayOptionsCopyWith<$Res> get display;

}
/// @nodoc
class __$HelicorderSpecCopyWithImpl<$Res>
    implements _$HelicorderSpecCopyWith<$Res> {
  __$HelicorderSpecCopyWithImpl(this._self, this._then);

  final _HelicorderSpec _self;
  final $Res Function(_HelicorderSpec) _then;

/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nslc = null,Object? lineS = null,Object? lines = null,Object? end = freezed,Object? pxWidth = null,Object? display = null,Object? kind = null,Object? spectroWindowS = freezed,}) {
  return _then(_HelicorderSpec(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as Nslc,lineS: null == lineS ? _self.lineS : lineS // ignore: cast_nullable_to_non_nullable
as double,lines: null == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as int,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,pxWidth: null == pxWidth ? _self.pxWidth : pxWidth // ignore: cast_nullable_to_non_nullable
as double,display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as DisplayOptions,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,spectroWindowS: freezed == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NslcCopyWith<$Res> get nslc {
  
  return $NslcCopyWith<$Res>(_self.nslc, (value) {
    return _then(_self.copyWith(nslc: value));
  });
}/// Create a copy of HelicorderSpec
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplayOptionsCopyWith<$Res> get display {
  
  return $DisplayOptionsCopyWith<$Res>(_self.display, (value) {
    return _then(_self.copyWith(display: value));
  });
}
}

// dart format on
