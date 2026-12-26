// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spectro.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SpectroDbRange {

 SpectroDbMode get mode; double get min; double get max;
/// Create a copy of SpectroDbRange
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SpectroDbRangeCopyWith<SpectroDbRange> get copyWith => _$SpectroDbRangeCopyWithImpl<SpectroDbRange>(this as SpectroDbRange, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SpectroDbRange;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SpectroDbRange&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.min, _this.min) || other.min == _this.min)&&(identical(other.max, _this.max) || other.max == _this.max));
}


@override
int get hashCode {
  final _this = this as SpectroDbRange;
  return Object.hash(runtimeType,_this.mode,_this.min,_this.max);
}

@override
String toString() {
  final _this = this as SpectroDbRange;
  return 'SpectroDbRange(mode: ${_this.mode}, min: ${_this.min}, max: ${_this.max})';
}


}

/// @nodoc
abstract mixin class $SpectroDbRangeCopyWith<$Res>  {
  factory $SpectroDbRangeCopyWith(SpectroDbRange value, $Res Function(SpectroDbRange) _then) = _$SpectroDbRangeCopyWithImpl;
@useResult
$Res call({
 SpectroDbMode mode, double min, double max
});




}
/// @nodoc
class _$SpectroDbRangeCopyWithImpl<$Res>
    implements $SpectroDbRangeCopyWith<$Res> {
  _$SpectroDbRangeCopyWithImpl(this._self, this._then);

  final SpectroDbRange _self;
  final $Res Function(SpectroDbRange) _then;

/// Create a copy of SpectroDbRange
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? min = null,Object? max = null,}) {
  return _then(SpectroDbRange(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SpectroDbMode,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [SpectroDbRange].
extension SpectroDbRangePatterns on SpectroDbRange {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SpectroDbRange value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SpectroDbRange() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SpectroDbRange value)  $default,){
final _that = this;
switch (_that) {
case _SpectroDbRange():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SpectroDbRange value)?  $default,){
final _that = this;
switch (_that) {
case _SpectroDbRange() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SpectroDbMode mode,  double min,  double max)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SpectroDbRange() when $default != null:
return $default(_that.mode,_that.min,_that.max);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SpectroDbMode mode,  double min,  double max)  $default,) {final _that = this;
switch (_that) {
case _SpectroDbRange():
return $default(_that.mode,_that.min,_that.max);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SpectroDbMode mode,  double min,  double max)?  $default,) {final _that = this;
switch (_that) {
case _SpectroDbRange() when $default != null:
return $default(_that.mode,_that.min,_that.max);case _:
  return null;

}
}

}

/// @nodoc


class _SpectroDbRange extends SpectroDbRange {
  const _SpectroDbRange({this.mode = SpectroDbMode.auto, this.min = 0, this.max = 100}): super._();
  

@override@JsonKey() final  SpectroDbMode mode;
@override@JsonKey() final  double min;
@override@JsonKey() final  double max;

/// Create a copy of SpectroDbRange
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SpectroDbRangeCopyWith<_SpectroDbRange> get copyWith => __$SpectroDbRangeCopyWithImpl<_SpectroDbRange>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SpectroDbRange&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.min, min) || other.min == min)&&(identical(other.max, max) || other.max == max));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,min,max);
}

@override
String toString() {
    return 'SpectroDbRange(mode: $mode, min: $min, max: $max)';
}


}

/// @nodoc
abstract mixin class _$SpectroDbRangeCopyWith<$Res> implements $SpectroDbRangeCopyWith<$Res> {
  factory _$SpectroDbRangeCopyWith(_SpectroDbRange value, $Res Function(_SpectroDbRange) _then) = __$SpectroDbRangeCopyWithImpl;
@override @useResult
$Res call({
 SpectroDbMode mode, double min, double max
});




}
/// @nodoc
class __$SpectroDbRangeCopyWithImpl<$Res>
    implements _$SpectroDbRangeCopyWith<$Res> {
  __$SpectroDbRangeCopyWithImpl(this._self, this._then);

  final _SpectroDbRange _self;
  final $Res Function(_SpectroDbRange) _then;

/// Create a copy of SpectroDbRange
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? min = null,Object? max = null,}) {
  return _then(_SpectroDbRange(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as SpectroDbMode,min: null == min ? _self.min : min // ignore: cast_nullable_to_non_nullable
as double,max: null == max ? _self.max : max // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
