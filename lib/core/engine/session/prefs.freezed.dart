// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prefs.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ChannelOverrides {

 Map<String, SpectroDbRange> get spectroDb; Map<String, double> get spectroWindowS;
/// Create a copy of ChannelOverrides
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelOverridesCopyWith<ChannelOverrides> get copyWith => _$ChannelOverridesCopyWithImpl<ChannelOverrides>(this as ChannelOverrides, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelOverrides;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelOverrides&&const DeepCollectionEquality().equals(other.spectroDb, _this.spectroDb)&&const DeepCollectionEquality().equals(other.spectroWindowS, _this.spectroWindowS));
}


@override
int get hashCode {
  final _this = this as ChannelOverrides;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.spectroDb),const DeepCollectionEquality().hash(_this.spectroWindowS));
}

@override
String toString() {
  final _this = this as ChannelOverrides;
  return 'ChannelOverrides(spectroDb: ${_this.spectroDb}, spectroWindowS: ${_this.spectroWindowS})';
}


}

/// @nodoc
abstract mixin class $ChannelOverridesCopyWith<$Res>  {
  factory $ChannelOverridesCopyWith(ChannelOverrides value, $Res Function(ChannelOverrides) _then) = _$ChannelOverridesCopyWithImpl;
@useResult
$Res call({
 Map<String, SpectroDbRange> spectroDb, Map<String, double> spectroWindowS
});




}
/// @nodoc
class _$ChannelOverridesCopyWithImpl<$Res>
    implements $ChannelOverridesCopyWith<$Res> {
  _$ChannelOverridesCopyWithImpl(this._self, this._then);

  final ChannelOverrides _self;
  final $Res Function(ChannelOverrides) _then;

/// Create a copy of ChannelOverrides
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spectroDb = null,Object? spectroWindowS = null,}) {
  return _then(ChannelOverrides(
spectroDb: null == spectroDb ? _self.spectroDb : spectroDb // ignore: cast_nullable_to_non_nullable
as Map<String, SpectroDbRange>,spectroWindowS: null == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelOverrides].
extension ChannelOverridesPatterns on ChannelOverrides {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelOverrides value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelOverrides() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelOverrides value)  $default,){
final _that = this;
switch (_that) {
case _ChannelOverrides():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelOverrides value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelOverrides() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, SpectroDbRange> spectroDb,  Map<String, double> spectroWindowS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelOverrides() when $default != null:
return $default(_that.spectroDb,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, SpectroDbRange> spectroDb,  Map<String, double> spectroWindowS)  $default,) {final _that = this;
switch (_that) {
case _ChannelOverrides():
return $default(_that.spectroDb,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, SpectroDbRange> spectroDb,  Map<String, double> spectroWindowS)?  $default,) {final _that = this;
switch (_that) {
case _ChannelOverrides() when $default != null:
return $default(_that.spectroDb,_that.spectroWindowS);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelOverrides implements ChannelOverrides {
  const _ChannelOverrides({this.spectroDb = const <String, SpectroDbRange>{}, this.spectroWindowS = const <String, double>{}});
  

@override@JsonKey() final  Map<String, SpectroDbRange> spectroDb;
@override@JsonKey() final  Map<String, double> spectroWindowS;

/// Create a copy of ChannelOverrides
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelOverridesCopyWith<_ChannelOverrides> get copyWith => __$ChannelOverridesCopyWithImpl<_ChannelOverrides>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelOverrides&&const DeepCollectionEquality().equals(other.spectroDb, spectroDb)&&const DeepCollectionEquality().equals(other.spectroWindowS, spectroWindowS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(spectroDb),const DeepCollectionEquality().hash(spectroWindowS));
}

@override
String toString() {
    return 'ChannelOverrides(spectroDb: $spectroDb, spectroWindowS: $spectroWindowS)';
}


}

/// @nodoc
abstract mixin class _$ChannelOverridesCopyWith<$Res> implements $ChannelOverridesCopyWith<$Res> {
  factory _$ChannelOverridesCopyWith(_ChannelOverrides value, $Res Function(_ChannelOverrides) _then) = __$ChannelOverridesCopyWithImpl;
@override @useResult
$Res call({
 Map<String, SpectroDbRange> spectroDb, Map<String, double> spectroWindowS
});




}
/// @nodoc
class __$ChannelOverridesCopyWithImpl<$Res>
    implements _$ChannelOverridesCopyWith<$Res> {
  __$ChannelOverridesCopyWithImpl(this._self, this._then);

  final _ChannelOverrides _self;
  final $Res Function(_ChannelOverrides) _then;

/// Create a copy of ChannelOverrides
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spectroDb = null,Object? spectroWindowS = null,}) {
  return _then(_ChannelOverrides(
spectroDb: null == spectroDb ? _self.spectroDb : spectroDb // ignore: cast_nullable_to_non_nullable
as Map<String, SpectroDbRange>,spectroWindowS: null == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as Map<String, double>,
  ));
}


}

// dart format on
