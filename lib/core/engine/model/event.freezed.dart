// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DepthPhasesMeasured {

 int get nStations; double get depthKm; double get uncertaintyKm;
/// Create a copy of DepthPhasesMeasured
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DepthPhasesMeasuredCopyWith<DepthPhasesMeasured> get copyWith => _$DepthPhasesMeasuredCopyWithImpl<DepthPhasesMeasured>(this as DepthPhasesMeasured, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DepthPhasesMeasured;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DepthPhasesMeasured&&(identical(other.nStations, _this.nStations) || other.nStations == _this.nStations)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.uncertaintyKm, _this.uncertaintyKm) || other.uncertaintyKm == _this.uncertaintyKm));
}


@override
int get hashCode {
  final _this = this as DepthPhasesMeasured;
  return Object.hash(runtimeType,_this.nStations,_this.depthKm,_this.uncertaintyKm);
}

@override
String toString() {
  final _this = this as DepthPhasesMeasured;
  return 'DepthPhasesMeasured(nStations: ${_this.nStations}, depthKm: ${_this.depthKm}, uncertaintyKm: ${_this.uncertaintyKm})';
}


}

/// @nodoc
abstract mixin class $DepthPhasesMeasuredCopyWith<$Res>  {
  factory $DepthPhasesMeasuredCopyWith(DepthPhasesMeasured value, $Res Function(DepthPhasesMeasured) _then) = _$DepthPhasesMeasuredCopyWithImpl;
@useResult
$Res call({
 int nStations, double depthKm, double uncertaintyKm
});




}
/// @nodoc
class _$DepthPhasesMeasuredCopyWithImpl<$Res>
    implements $DepthPhasesMeasuredCopyWith<$Res> {
  _$DepthPhasesMeasuredCopyWithImpl(this._self, this._then);

  final DepthPhasesMeasured _self;
  final $Res Function(DepthPhasesMeasured) _then;

/// Create a copy of DepthPhasesMeasured
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nStations = null,Object? depthKm = null,Object? uncertaintyKm = null,}) {
  return _then(DepthPhasesMeasured(
nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,uncertaintyKm: null == uncertaintyKm ? _self.uncertaintyKm : uncertaintyKm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [DepthPhasesMeasured].
extension DepthPhasesMeasuredPatterns on DepthPhasesMeasured {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DepthPhasesMeasured value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DepthPhasesMeasured() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DepthPhasesMeasured value)  $default,){
final _that = this;
switch (_that) {
case _DepthPhasesMeasured():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DepthPhasesMeasured value)?  $default,){
final _that = this;
switch (_that) {
case _DepthPhasesMeasured() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int nStations,  double depthKm,  double uncertaintyKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DepthPhasesMeasured() when $default != null:
return $default(_that.nStations,_that.depthKm,_that.uncertaintyKm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int nStations,  double depthKm,  double uncertaintyKm)  $default,) {final _that = this;
switch (_that) {
case _DepthPhasesMeasured():
return $default(_that.nStations,_that.depthKm,_that.uncertaintyKm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int nStations,  double depthKm,  double uncertaintyKm)?  $default,) {final _that = this;
switch (_that) {
case _DepthPhasesMeasured() when $default != null:
return $default(_that.nStations,_that.depthKm,_that.uncertaintyKm);case _:
  return null;

}
}

}

/// @nodoc


class _DepthPhasesMeasured extends DepthPhasesMeasured {
  const _DepthPhasesMeasured({required this.nStations, required this.depthKm, required this.uncertaintyKm}): super._();
  

@override final  int nStations;
@override final  double depthKm;
@override final  double uncertaintyKm;

/// Create a copy of DepthPhasesMeasured
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DepthPhasesMeasuredCopyWith<_DepthPhasesMeasured> get copyWith => __$DepthPhasesMeasuredCopyWithImpl<_DepthPhasesMeasured>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DepthPhasesMeasured&&(identical(other.nStations, nStations) || other.nStations == nStations)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.uncertaintyKm, uncertaintyKm) || other.uncertaintyKm == uncertaintyKm));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nStations,depthKm,uncertaintyKm);
}

@override
String toString() {
    return 'DepthPhasesMeasured(nStations: $nStations, depthKm: $depthKm, uncertaintyKm: $uncertaintyKm)';
}


}

/// @nodoc
abstract mixin class _$DepthPhasesMeasuredCopyWith<$Res> implements $DepthPhasesMeasuredCopyWith<$Res> {
  factory _$DepthPhasesMeasuredCopyWith(_DepthPhasesMeasured value, $Res Function(_DepthPhasesMeasured) _then) = __$DepthPhasesMeasuredCopyWithImpl;
@override @useResult
$Res call({
 int nStations, double depthKm, double uncertaintyKm
});




}
/// @nodoc
class __$DepthPhasesMeasuredCopyWithImpl<$Res>
    implements _$DepthPhasesMeasuredCopyWith<$Res> {
  __$DepthPhasesMeasuredCopyWithImpl(this._self, this._then);

  final _DepthPhasesMeasured _self;
  final $Res Function(_DepthPhasesMeasured) _then;

/// Create a copy of DepthPhasesMeasured
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nStations = null,Object? depthKm = null,Object? uncertaintyKm = null,}) {
  return _then(_DepthPhasesMeasured(
nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,uncertaintyKm: null == uncertaintyKm ? _self.uncertaintyKm : uncertaintyKm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$DepthPhasesUndetermined {

 MessageView get reason;
/// Create a copy of DepthPhasesUndetermined
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DepthPhasesUndeterminedCopyWith<DepthPhasesUndetermined> get copyWith => _$DepthPhasesUndeterminedCopyWithImpl<DepthPhasesUndetermined>(this as DepthPhasesUndetermined, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DepthPhasesUndetermined;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DepthPhasesUndetermined&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as DepthPhasesUndetermined;
  return Object.hash(runtimeType,_this.reason);
}

@override
String toString() {
  final _this = this as DepthPhasesUndetermined;
  return 'DepthPhasesUndetermined(reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $DepthPhasesUndeterminedCopyWith<$Res>  {
  factory $DepthPhasesUndeterminedCopyWith(DepthPhasesUndetermined value, $Res Function(DepthPhasesUndetermined) _then) = _$DepthPhasesUndeterminedCopyWithImpl;
@useResult
$Res call({
 MessageView reason
});


$MessageViewCopyWith<$Res> get reason;

}
/// @nodoc
class _$DepthPhasesUndeterminedCopyWithImpl<$Res>
    implements $DepthPhasesUndeterminedCopyWith<$Res> {
  _$DepthPhasesUndeterminedCopyWithImpl(this._self, this._then);

  final DepthPhasesUndetermined _self;
  final $Res Function(DepthPhasesUndetermined) _then;

/// Create a copy of DepthPhasesUndetermined
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = null,}) {
  return _then(DepthPhasesUndetermined(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as MessageView,
  ));
}
/// Create a copy of DepthPhasesUndetermined
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res> get reason {
  
  return $MessageViewCopyWith<$Res>(_self.reason, (value) {
    return _then(_self.copyWith(reason: value));
  });
}
}


/// Adds pattern-matching-related methods to [DepthPhasesUndetermined].
extension DepthPhasesUndeterminedPatterns on DepthPhasesUndetermined {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DepthPhasesUndetermined value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DepthPhasesUndetermined() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DepthPhasesUndetermined value)  $default,){
final _that = this;
switch (_that) {
case _DepthPhasesUndetermined():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DepthPhasesUndetermined value)?  $default,){
final _that = this;
switch (_that) {
case _DepthPhasesUndetermined() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MessageView reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DepthPhasesUndetermined() when $default != null:
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MessageView reason)  $default,) {final _that = this;
switch (_that) {
case _DepthPhasesUndetermined():
return $default(_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MessageView reason)?  $default,) {final _that = this;
switch (_that) {
case _DepthPhasesUndetermined() when $default != null:
return $default(_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _DepthPhasesUndetermined extends DepthPhasesUndetermined {
  const _DepthPhasesUndetermined(this.reason): super._();
  

@override final  MessageView reason;

/// Create a copy of DepthPhasesUndetermined
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DepthPhasesUndeterminedCopyWith<_DepthPhasesUndetermined> get copyWith => __$DepthPhasesUndeterminedCopyWithImpl<_DepthPhasesUndetermined>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DepthPhasesUndetermined&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason);
}

@override
String toString() {
    return 'DepthPhasesUndetermined(reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$DepthPhasesUndeterminedCopyWith<$Res> implements $DepthPhasesUndeterminedCopyWith<$Res> {
  factory _$DepthPhasesUndeterminedCopyWith(_DepthPhasesUndetermined value, $Res Function(_DepthPhasesUndetermined) _then) = __$DepthPhasesUndeterminedCopyWithImpl;
@override @useResult
$Res call({
 MessageView reason
});


@override $MessageViewCopyWith<$Res> get reason;

}
/// @nodoc
class __$DepthPhasesUndeterminedCopyWithImpl<$Res>
    implements _$DepthPhasesUndeterminedCopyWith<$Res> {
  __$DepthPhasesUndeterminedCopyWithImpl(this._self, this._then);

  final _DepthPhasesUndetermined _self;
  final $Res Function(_DepthPhasesUndetermined) _then;

/// Create a copy of DepthPhasesUndetermined
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = null,}) {
  return _then(_DepthPhasesUndetermined(
null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as MessageView,
  ));
}

/// Create a copy of DepthPhasesUndetermined
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res> get reason {
  
  return $MessageViewCopyWith<$Res>(_self.reason, (value) {
    return _then(_self.copyWith(reason: value));
  });
}
}

/// @nodoc
mixin _$EventScope {

 double get t0; double get t1; List<String> get channels;
/// Create a copy of EventScope
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventScopeCopyWith<EventScope> get copyWith => _$EventScopeCopyWithImpl<EventScope>(this as EventScope, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventScope;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventScope&&(identical(other.t0, _this.t0) || other.t0 == _this.t0)&&(identical(other.t1, _this.t1) || other.t1 == _this.t1)&&const DeepCollectionEquality().equals(other.channels, _this.channels));
}


@override
int get hashCode {
  final _this = this as EventScope;
  return Object.hash(runtimeType,_this.t0,_this.t1,const DeepCollectionEquality().hash(_this.channels));
}

@override
String toString() {
  final _this = this as EventScope;
  return 'EventScope(t0: ${_this.t0}, t1: ${_this.t1}, channels: ${_this.channels})';
}


}

/// @nodoc
abstract mixin class $EventScopeCopyWith<$Res>  {
  factory $EventScopeCopyWith(EventScope value, $Res Function(EventScope) _then) = _$EventScopeCopyWithImpl;
@useResult
$Res call({
 double t0, double t1, List<String> channels
});




}
/// @nodoc
class _$EventScopeCopyWithImpl<$Res>
    implements $EventScopeCopyWith<$Res> {
  _$EventScopeCopyWithImpl(this._self, this._then);

  final EventScope _self;
  final $Res Function(EventScope) _then;

/// Create a copy of EventScope
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? t0 = null,Object? t1 = null,Object? channels = null,}) {
  return _then(EventScope(
t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [EventScope].
extension EventScopePatterns on EventScope {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventScope value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventScope() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventScope value)  $default,){
final _that = this;
switch (_that) {
case _EventScope():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventScope value)?  $default,){
final _that = this;
switch (_that) {
case _EventScope() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double t0,  double t1,  List<String> channels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventScope() when $default != null:
return $default(_that.t0,_that.t1,_that.channels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double t0,  double t1,  List<String> channels)  $default,) {final _that = this;
switch (_that) {
case _EventScope():
return $default(_that.t0,_that.t1,_that.channels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double t0,  double t1,  List<String> channels)?  $default,) {final _that = this;
switch (_that) {
case _EventScope() when $default != null:
return $default(_that.t0,_that.t1,_that.channels);case _:
  return null;

}
}

}

/// @nodoc


class _EventScope implements EventScope {
  const _EventScope({required this.t0, required this.t1, required this.channels});
  

@override final  double t0;
@override final  double t1;
@override final  List<String> channels;

/// Create a copy of EventScope
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventScopeCopyWith<_EventScope> get copyWith => __$EventScopeCopyWithImpl<_EventScope>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventScope&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1)&&const DeepCollectionEquality().equals(other.channels, channels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,t0,t1,const DeepCollectionEquality().hash(channels));
}

@override
String toString() {
    return 'EventScope(t0: $t0, t1: $t1, channels: $channels)';
}


}

/// @nodoc
abstract mixin class _$EventScopeCopyWith<$Res> implements $EventScopeCopyWith<$Res> {
  factory _$EventScopeCopyWith(_EventScope value, $Res Function(_EventScope) _then) = __$EventScopeCopyWithImpl;
@override @useResult
$Res call({
 double t0, double t1, List<String> channels
});




}
/// @nodoc
class __$EventScopeCopyWithImpl<$Res>
    implements _$EventScopeCopyWith<$Res> {
  __$EventScopeCopyWithImpl(this._self, this._then);

  final _EventScope _self;
  final $Res Function(_EventScope) _then;

/// Create a copy of EventScope
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? t0 = null,Object? t1 = null,Object? channels = null,}) {
  return _then(_EventScope(
t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$EventReference {

 String get catalogId; double get time; double get lat; double get lon; double? get depthKm; double? get magnitude; String? get magType; String get place;
/// Create a copy of EventReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventReferenceCopyWith<EventReference> get copyWith => _$EventReferenceCopyWithImpl<EventReference>(this as EventReference, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventReference;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventReference&&(identical(other.catalogId, _this.catalogId) || other.catalogId == _this.catalogId)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.magnitude, _this.magnitude) || other.magnitude == _this.magnitude)&&(identical(other.magType, _this.magType) || other.magType == _this.magType)&&(identical(other.place, _this.place) || other.place == _this.place));
}


@override
int get hashCode {
  final _this = this as EventReference;
  return Object.hash(runtimeType,_this.catalogId,_this.time,_this.lat,_this.lon,_this.depthKm,_this.magnitude,_this.magType,_this.place);
}

@override
String toString() {
  final _this = this as EventReference;
  return 'EventReference(catalogId: ${_this.catalogId}, time: ${_this.time}, lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, magnitude: ${_this.magnitude}, magType: ${_this.magType}, place: ${_this.place})';
}


}

/// @nodoc
abstract mixin class $EventReferenceCopyWith<$Res>  {
  factory $EventReferenceCopyWith(EventReference value, $Res Function(EventReference) _then) = _$EventReferenceCopyWithImpl;
@useResult
$Res call({
 String catalogId, double time, double lat, double lon, double? depthKm, double? magnitude, String? magType, String place
});




}
/// @nodoc
class _$EventReferenceCopyWithImpl<$Res>
    implements $EventReferenceCopyWith<$Res> {
  _$EventReferenceCopyWithImpl(this._self, this._then);

  final EventReference _self;
  final $Res Function(EventReference) _then;

/// Create a copy of EventReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? catalogId = null,Object? time = null,Object? lat = null,Object? lon = null,Object? depthKm = freezed,Object? magnitude = freezed,Object? magType = freezed,Object? place = null,}) {
  return _then(EventReference(
catalogId: null == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: freezed == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double?,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as double?,magType: freezed == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String?,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EventReference].
extension EventReferencePatterns on EventReference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventReference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventReference value)  $default,){
final _that = this;
switch (_that) {
case _EventReference():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventReference value)?  $default,){
final _that = this;
switch (_that) {
case _EventReference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String catalogId,  double time,  double lat,  double lon,  double? depthKm,  double? magnitude,  String? magType,  String place)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventReference() when $default != null:
return $default(_that.catalogId,_that.time,_that.lat,_that.lon,_that.depthKm,_that.magnitude,_that.magType,_that.place);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String catalogId,  double time,  double lat,  double lon,  double? depthKm,  double? magnitude,  String? magType,  String place)  $default,) {final _that = this;
switch (_that) {
case _EventReference():
return $default(_that.catalogId,_that.time,_that.lat,_that.lon,_that.depthKm,_that.magnitude,_that.magType,_that.place);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String catalogId,  double time,  double lat,  double lon,  double? depthKm,  double? magnitude,  String? magType,  String place)?  $default,) {final _that = this;
switch (_that) {
case _EventReference() when $default != null:
return $default(_that.catalogId,_that.time,_that.lat,_that.lon,_that.depthKm,_that.magnitude,_that.magType,_that.place);case _:
  return null;

}
}

}

/// @nodoc


class _EventReference implements EventReference {
  const _EventReference({required this.catalogId, required this.time, required this.lat, required this.lon, required this.depthKm, required this.magnitude, required this.magType, required this.place});
  

@override final  String catalogId;
@override final  double time;
@override final  double lat;
@override final  double lon;
@override final  double? depthKm;
@override final  double? magnitude;
@override final  String? magType;
@override final  String place;

/// Create a copy of EventReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventReferenceCopyWith<_EventReference> get copyWith => __$EventReferenceCopyWithImpl<_EventReference>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventReference&&(identical(other.catalogId, catalogId) || other.catalogId == catalogId)&&(identical(other.time, time) || other.time == time)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.magnitude, magnitude) || other.magnitude == magnitude)&&(identical(other.magType, magType) || other.magType == magType)&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode {
    return Object.hash(runtimeType,catalogId,time,lat,lon,depthKm,magnitude,magType,place);
}

@override
String toString() {
    return 'EventReference(catalogId: $catalogId, time: $time, lat: $lat, lon: $lon, depthKm: $depthKm, magnitude: $magnitude, magType: $magType, place: $place)';
}


}

/// @nodoc
abstract mixin class _$EventReferenceCopyWith<$Res> implements $EventReferenceCopyWith<$Res> {
  factory _$EventReferenceCopyWith(_EventReference value, $Res Function(_EventReference) _then) = __$EventReferenceCopyWithImpl;
@override @useResult
$Res call({
 String catalogId, double time, double lat, double lon, double? depthKm, double? magnitude, String? magType, String place
});




}
/// @nodoc
class __$EventReferenceCopyWithImpl<$Res>
    implements _$EventReferenceCopyWith<$Res> {
  __$EventReferenceCopyWithImpl(this._self, this._then);

  final _EventReference _self;
  final $Res Function(_EventReference) _then;

/// Create a copy of EventReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? catalogId = null,Object? time = null,Object? lat = null,Object? lon = null,Object? depthKm = freezed,Object? magnitude = freezed,Object? magType = freezed,Object? place = null,}) {
  return _then(_EventReference(
catalogId: null == catalogId ? _self.catalogId : catalogId // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: freezed == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double?,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as double?,magType: freezed == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String?,place: null == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ArrivalView {

 String get nslc; String? get phase; double? get distanceKm; double? get azimuth; double? get residual; double? get weight; bool get used; double? get radiusKm;
/// Create a copy of ArrivalView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArrivalViewCopyWith<ArrivalView> get copyWith => _$ArrivalViewCopyWithImpl<ArrivalView>(this as ArrivalView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ArrivalView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArrivalView&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&(identical(other.azimuth, _this.azimuth) || other.azimuth == _this.azimuth)&&(identical(other.residual, _this.residual) || other.residual == _this.residual)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.used, _this.used) || other.used == _this.used)&&(identical(other.radiusKm, _this.radiusKm) || other.radiusKm == _this.radiusKm));
}


@override
int get hashCode {
  final _this = this as ArrivalView;
  return Object.hash(runtimeType,_this.nslc,_this.phase,_this.distanceKm,_this.azimuth,_this.residual,_this.weight,_this.used,_this.radiusKm);
}

@override
String toString() {
  final _this = this as ArrivalView;
  return 'ArrivalView(nslc: ${_this.nslc}, phase: ${_this.phase}, distanceKm: ${_this.distanceKm}, azimuth: ${_this.azimuth}, residual: ${_this.residual}, weight: ${_this.weight}, used: ${_this.used}, radiusKm: ${_this.radiusKm})';
}


}

/// @nodoc
abstract mixin class $ArrivalViewCopyWith<$Res>  {
  factory $ArrivalViewCopyWith(ArrivalView value, $Res Function(ArrivalView) _then) = _$ArrivalViewCopyWithImpl;
@useResult
$Res call({
 String nslc, String? phase, double? distanceKm, double? azimuth, double? residual, double? weight, bool used, double? radiusKm
});




}
/// @nodoc
class _$ArrivalViewCopyWithImpl<$Res>
    implements $ArrivalViewCopyWith<$Res> {
  _$ArrivalViewCopyWithImpl(this._self, this._then);

  final ArrivalView _self;
  final $Res Function(ArrivalView) _then;

/// Create a copy of ArrivalView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nslc = null,Object? phase = freezed,Object? distanceKm = freezed,Object? azimuth = freezed,Object? residual = freezed,Object? weight = freezed,Object? used = null,Object? radiusKm = freezed,}) {
  return _then(ArrivalView(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,phase: freezed == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,azimuth: freezed == azimuth ? _self.azimuth : azimuth // ignore: cast_nullable_to_non_nullable
as double?,residual: freezed == residual ? _self.residual : residual // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as bool,radiusKm: freezed == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArrivalView].
extension ArrivalViewPatterns on ArrivalView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArrivalView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArrivalView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArrivalView value)  $default,){
final _that = this;
switch (_that) {
case _ArrivalView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArrivalView value)?  $default,){
final _that = this;
switch (_that) {
case _ArrivalView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nslc,  String? phase,  double? distanceKm,  double? azimuth,  double? residual,  double? weight,  bool used,  double? radiusKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArrivalView() when $default != null:
return $default(_that.nslc,_that.phase,_that.distanceKm,_that.azimuth,_that.residual,_that.weight,_that.used,_that.radiusKm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nslc,  String? phase,  double? distanceKm,  double? azimuth,  double? residual,  double? weight,  bool used,  double? radiusKm)  $default,) {final _that = this;
switch (_that) {
case _ArrivalView():
return $default(_that.nslc,_that.phase,_that.distanceKm,_that.azimuth,_that.residual,_that.weight,_that.used,_that.radiusKm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nslc,  String? phase,  double? distanceKm,  double? azimuth,  double? residual,  double? weight,  bool used,  double? radiusKm)?  $default,) {final _that = this;
switch (_that) {
case _ArrivalView() when $default != null:
return $default(_that.nslc,_that.phase,_that.distanceKm,_that.azimuth,_that.residual,_that.weight,_that.used,_that.radiusKm);case _:
  return null;

}
}

}

/// @nodoc


class _ArrivalView implements ArrivalView {
  const _ArrivalView({required this.nslc, required this.phase, required this.distanceKm, required this.azimuth, required this.residual, required this.weight, required this.used, this.radiusKm});
  

@override final  String nslc;
@override final  String? phase;
@override final  double? distanceKm;
@override final  double? azimuth;
@override final  double? residual;
@override final  double? weight;
@override final  bool used;
@override final  double? radiusKm;

/// Create a copy of ArrivalView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArrivalViewCopyWith<_ArrivalView> get copyWith => __$ArrivalViewCopyWithImpl<_ArrivalView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArrivalView&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.azimuth, azimuth) || other.azimuth == azimuth)&&(identical(other.residual, residual) || other.residual == residual)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.used, used) || other.used == used)&&(identical(other.radiusKm, radiusKm) || other.radiusKm == radiusKm));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nslc,phase,distanceKm,azimuth,residual,weight,used,radiusKm);
}

@override
String toString() {
    return 'ArrivalView(nslc: $nslc, phase: $phase, distanceKm: $distanceKm, azimuth: $azimuth, residual: $residual, weight: $weight, used: $used, radiusKm: $radiusKm)';
}


}

/// @nodoc
abstract mixin class _$ArrivalViewCopyWith<$Res> implements $ArrivalViewCopyWith<$Res> {
  factory _$ArrivalViewCopyWith(_ArrivalView value, $Res Function(_ArrivalView) _then) = __$ArrivalViewCopyWithImpl;
@override @useResult
$Res call({
 String nslc, String? phase, double? distanceKm, double? azimuth, double? residual, double? weight, bool used, double? radiusKm
});




}
/// @nodoc
class __$ArrivalViewCopyWithImpl<$Res>
    implements _$ArrivalViewCopyWith<$Res> {
  __$ArrivalViewCopyWithImpl(this._self, this._then);

  final _ArrivalView _self;
  final $Res Function(_ArrivalView) _then;

/// Create a copy of ArrivalView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nslc = null,Object? phase = freezed,Object? distanceKm = freezed,Object? azimuth = freezed,Object? residual = freezed,Object? weight = freezed,Object? used = null,Object? radiusKm = freezed,}) {
  return _then(_ArrivalView(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,phase: freezed == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String?,distanceKm: freezed == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double?,azimuth: freezed == azimuth ? _self.azimuth : azimuth // ignore: cast_nullable_to_non_nullable
as double?,residual: freezed == residual ? _self.residual : residual // ignore: cast_nullable_to_non_nullable
as double?,weight: freezed == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as double?,used: null == used ? _self.used : used // ignore: cast_nullable_to_non_nullable
as bool,radiusKm: freezed == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$OriginView {

 double? get time; double? get lat; double? get lon; double? get depthKm; bool get depthFixed; DepthSource get depthSource; double? get rms; double? get erhKm; double? get erzKm; double? get gapDeg; double? get dminKm; String get quality; String get qualityFit; String get qualityGeometry; int get nStations; int get nP; int get nS; String get velocityModel; bool get unreliable; List<ArrivalView> get arrivals; DepthPhasesSummary? get depthPhases;
/// Create a copy of OriginView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OriginViewCopyWith<OriginView> get copyWith => _$OriginViewCopyWithImpl<OriginView>(this as OriginView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OriginView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OriginView&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.depthFixed, _this.depthFixed) || other.depthFixed == _this.depthFixed)&&(identical(other.depthSource, _this.depthSource) || other.depthSource == _this.depthSource)&&(identical(other.rms, _this.rms) || other.rms == _this.rms)&&(identical(other.erhKm, _this.erhKm) || other.erhKm == _this.erhKm)&&(identical(other.erzKm, _this.erzKm) || other.erzKm == _this.erzKm)&&(identical(other.gapDeg, _this.gapDeg) || other.gapDeg == _this.gapDeg)&&(identical(other.dminKm, _this.dminKm) || other.dminKm == _this.dminKm)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.qualityFit, _this.qualityFit) || other.qualityFit == _this.qualityFit)&&(identical(other.qualityGeometry, _this.qualityGeometry) || other.qualityGeometry == _this.qualityGeometry)&&(identical(other.nStations, _this.nStations) || other.nStations == _this.nStations)&&(identical(other.nP, _this.nP) || other.nP == _this.nP)&&(identical(other.nS, _this.nS) || other.nS == _this.nS)&&(identical(other.velocityModel, _this.velocityModel) || other.velocityModel == _this.velocityModel)&&(identical(other.unreliable, _this.unreliable) || other.unreliable == _this.unreliable)&&const DeepCollectionEquality().equals(other.arrivals, _this.arrivals)&&(identical(other.depthPhases, _this.depthPhases) || other.depthPhases == _this.depthPhases));
}


@override
int get hashCode {
  final _this = this as OriginView;
  return Object.hashAll([runtimeType,_this.time,_this.lat,_this.lon,_this.depthKm,_this.depthFixed,_this.depthSource,_this.rms,_this.erhKm,_this.erzKm,_this.gapDeg,_this.dminKm,_this.quality,_this.qualityFit,_this.qualityGeometry,_this.nStations,_this.nP,_this.nS,_this.velocityModel,_this.unreliable,const DeepCollectionEquality().hash(_this.arrivals),_this.depthPhases]);
}

@override
String toString() {
  final _this = this as OriginView;
  return 'OriginView(time: ${_this.time}, lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, depthFixed: ${_this.depthFixed}, depthSource: ${_this.depthSource}, rms: ${_this.rms}, erhKm: ${_this.erhKm}, erzKm: ${_this.erzKm}, gapDeg: ${_this.gapDeg}, dminKm: ${_this.dminKm}, quality: ${_this.quality}, qualityFit: ${_this.qualityFit}, qualityGeometry: ${_this.qualityGeometry}, nStations: ${_this.nStations}, nP: ${_this.nP}, nS: ${_this.nS}, velocityModel: ${_this.velocityModel}, unreliable: ${_this.unreliable}, arrivals: ${_this.arrivals}, depthPhases: ${_this.depthPhases})';
}


}

/// @nodoc
abstract mixin class $OriginViewCopyWith<$Res>  {
  factory $OriginViewCopyWith(OriginView value, $Res Function(OriginView) _then) = _$OriginViewCopyWithImpl;
@useResult
$Res call({
 double? time, double? lat, double? lon, double? depthKm, bool depthFixed, DepthSource depthSource, double? rms, double? erhKm, double? erzKm, double? gapDeg, double? dminKm, String quality, String qualityFit, String qualityGeometry, int nStations, int nP, int nS, String velocityModel, bool unreliable, List<ArrivalView> arrivals, DepthPhasesSummary? depthPhases
});




}
/// @nodoc
class _$OriginViewCopyWithImpl<$Res>
    implements $OriginViewCopyWith<$Res> {
  _$OriginViewCopyWithImpl(this._self, this._then);

  final OriginView _self;
  final $Res Function(OriginView) _then;

/// Create a copy of OriginView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = freezed,Object? lat = freezed,Object? lon = freezed,Object? depthKm = freezed,Object? depthFixed = null,Object? depthSource = null,Object? rms = freezed,Object? erhKm = freezed,Object? erzKm = freezed,Object? gapDeg = freezed,Object? dminKm = freezed,Object? quality = null,Object? qualityFit = null,Object? qualityGeometry = null,Object? nStations = null,Object? nP = null,Object? nS = null,Object? velocityModel = null,Object? unreliable = null,Object? arrivals = null,Object? depthPhases = freezed,}) {
  return _then(OriginView(
time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,depthKm: freezed == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double?,depthFixed: null == depthFixed ? _self.depthFixed : depthFixed // ignore: cast_nullable_to_non_nullable
as bool,depthSource: null == depthSource ? _self.depthSource : depthSource // ignore: cast_nullable_to_non_nullable
as DepthSource,rms: freezed == rms ? _self.rms : rms // ignore: cast_nullable_to_non_nullable
as double?,erhKm: freezed == erhKm ? _self.erhKm : erhKm // ignore: cast_nullable_to_non_nullable
as double?,erzKm: freezed == erzKm ? _self.erzKm : erzKm // ignore: cast_nullable_to_non_nullable
as double?,gapDeg: freezed == gapDeg ? _self.gapDeg : gapDeg // ignore: cast_nullable_to_non_nullable
as double?,dminKm: freezed == dminKm ? _self.dminKm : dminKm // ignore: cast_nullable_to_non_nullable
as double?,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String,qualityFit: null == qualityFit ? _self.qualityFit : qualityFit // ignore: cast_nullable_to_non_nullable
as String,qualityGeometry: null == qualityGeometry ? _self.qualityGeometry : qualityGeometry // ignore: cast_nullable_to_non_nullable
as String,nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,nP: null == nP ? _self.nP : nP // ignore: cast_nullable_to_non_nullable
as int,nS: null == nS ? _self.nS : nS // ignore: cast_nullable_to_non_nullable
as int,velocityModel: null == velocityModel ? _self.velocityModel : velocityModel // ignore: cast_nullable_to_non_nullable
as String,unreliable: null == unreliable ? _self.unreliable : unreliable // ignore: cast_nullable_to_non_nullable
as bool,arrivals: null == arrivals ? _self.arrivals : arrivals // ignore: cast_nullable_to_non_nullable
as List<ArrivalView>,depthPhases: freezed == depthPhases ? _self.depthPhases : depthPhases // ignore: cast_nullable_to_non_nullable
as DepthPhasesSummary?,
  ));
}

}


/// Adds pattern-matching-related methods to [OriginView].
extension OriginViewPatterns on OriginView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OriginView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OriginView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OriginView value)  $default,){
final _that = this;
switch (_that) {
case _OriginView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OriginView value)?  $default,){
final _that = this;
switch (_that) {
case _OriginView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double? time,  double? lat,  double? lon,  double? depthKm,  bool depthFixed,  DepthSource depthSource,  double? rms,  double? erhKm,  double? erzKm,  double? gapDeg,  double? dminKm,  String quality,  String qualityFit,  String qualityGeometry,  int nStations,  int nP,  int nS,  String velocityModel,  bool unreliable,  List<ArrivalView> arrivals,  DepthPhasesSummary? depthPhases)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OriginView() when $default != null:
return $default(_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.rms,_that.erhKm,_that.erzKm,_that.gapDeg,_that.dminKm,_that.quality,_that.qualityFit,_that.qualityGeometry,_that.nStations,_that.nP,_that.nS,_that.velocityModel,_that.unreliable,_that.arrivals,_that.depthPhases);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double? time,  double? lat,  double? lon,  double? depthKm,  bool depthFixed,  DepthSource depthSource,  double? rms,  double? erhKm,  double? erzKm,  double? gapDeg,  double? dminKm,  String quality,  String qualityFit,  String qualityGeometry,  int nStations,  int nP,  int nS,  String velocityModel,  bool unreliable,  List<ArrivalView> arrivals,  DepthPhasesSummary? depthPhases)  $default,) {final _that = this;
switch (_that) {
case _OriginView():
return $default(_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.rms,_that.erhKm,_that.erzKm,_that.gapDeg,_that.dminKm,_that.quality,_that.qualityFit,_that.qualityGeometry,_that.nStations,_that.nP,_that.nS,_that.velocityModel,_that.unreliable,_that.arrivals,_that.depthPhases);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double? time,  double? lat,  double? lon,  double? depthKm,  bool depthFixed,  DepthSource depthSource,  double? rms,  double? erhKm,  double? erzKm,  double? gapDeg,  double? dminKm,  String quality,  String qualityFit,  String qualityGeometry,  int nStations,  int nP,  int nS,  String velocityModel,  bool unreliable,  List<ArrivalView> arrivals,  DepthPhasesSummary? depthPhases)?  $default,) {final _that = this;
switch (_that) {
case _OriginView() when $default != null:
return $default(_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.rms,_that.erhKm,_that.erzKm,_that.gapDeg,_that.dminKm,_that.quality,_that.qualityFit,_that.qualityGeometry,_that.nStations,_that.nP,_that.nS,_that.velocityModel,_that.unreliable,_that.arrivals,_that.depthPhases);case _:
  return null;

}
}

}

/// @nodoc


class _OriginView extends OriginView {
  const _OriginView({required this.time, required this.lat, required this.lon, required this.depthKm, required this.depthFixed, required this.depthSource, required this.rms, required this.erhKm, required this.erzKm, required this.gapDeg, required this.dminKm, required this.quality, required this.qualityFit, required this.qualityGeometry, required this.nStations, required this.nP, required this.nS, required this.velocityModel, required this.unreliable, required this.arrivals, this.depthPhases}): super._();
  

@override final  double? time;
@override final  double? lat;
@override final  double? lon;
@override final  double? depthKm;
@override final  bool depthFixed;
@override final  DepthSource depthSource;
@override final  double? rms;
@override final  double? erhKm;
@override final  double? erzKm;
@override final  double? gapDeg;
@override final  double? dminKm;
@override final  String quality;
@override final  String qualityFit;
@override final  String qualityGeometry;
@override final  int nStations;
@override final  int nP;
@override final  int nS;
@override final  String velocityModel;
@override final  bool unreliable;
@override final  List<ArrivalView> arrivals;
@override final  DepthPhasesSummary? depthPhases;

/// Create a copy of OriginView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OriginViewCopyWith<_OriginView> get copyWith => __$OriginViewCopyWithImpl<_OriginView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OriginView&&(identical(other.time, time) || other.time == time)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.depthFixed, depthFixed) || other.depthFixed == depthFixed)&&(identical(other.depthSource, depthSource) || other.depthSource == depthSource)&&(identical(other.rms, rms) || other.rms == rms)&&(identical(other.erhKm, erhKm) || other.erhKm == erhKm)&&(identical(other.erzKm, erzKm) || other.erzKm == erzKm)&&(identical(other.gapDeg, gapDeg) || other.gapDeg == gapDeg)&&(identical(other.dminKm, dminKm) || other.dminKm == dminKm)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.qualityFit, qualityFit) || other.qualityFit == qualityFit)&&(identical(other.qualityGeometry, qualityGeometry) || other.qualityGeometry == qualityGeometry)&&(identical(other.nStations, nStations) || other.nStations == nStations)&&(identical(other.nP, nP) || other.nP == nP)&&(identical(other.nS, nS) || other.nS == nS)&&(identical(other.velocityModel, velocityModel) || other.velocityModel == velocityModel)&&(identical(other.unreliable, unreliable) || other.unreliable == unreliable)&&const DeepCollectionEquality().equals(other.arrivals, arrivals)&&(identical(other.depthPhases, depthPhases) || other.depthPhases == depthPhases));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,time,lat,lon,depthKm,depthFixed,depthSource,rms,erhKm,erzKm,gapDeg,dminKm,quality,qualityFit,qualityGeometry,nStations,nP,nS,velocityModel,unreliable,const DeepCollectionEquality().hash(arrivals),depthPhases]);
}

@override
String toString() {
    return 'OriginView(time: $time, lat: $lat, lon: $lon, depthKm: $depthKm, depthFixed: $depthFixed, depthSource: $depthSource, rms: $rms, erhKm: $erhKm, erzKm: $erzKm, gapDeg: $gapDeg, dminKm: $dminKm, quality: $quality, qualityFit: $qualityFit, qualityGeometry: $qualityGeometry, nStations: $nStations, nP: $nP, nS: $nS, velocityModel: $velocityModel, unreliable: $unreliable, arrivals: $arrivals, depthPhases: $depthPhases)';
}


}

/// @nodoc
abstract mixin class _$OriginViewCopyWith<$Res> implements $OriginViewCopyWith<$Res> {
  factory _$OriginViewCopyWith(_OriginView value, $Res Function(_OriginView) _then) = __$OriginViewCopyWithImpl;
@override @useResult
$Res call({
 double? time, double? lat, double? lon, double? depthKm, bool depthFixed, DepthSource depthSource, double? rms, double? erhKm, double? erzKm, double? gapDeg, double? dminKm, String quality, String qualityFit, String qualityGeometry, int nStations, int nP, int nS, String velocityModel, bool unreliable, List<ArrivalView> arrivals, DepthPhasesSummary? depthPhases
});




}
/// @nodoc
class __$OriginViewCopyWithImpl<$Res>
    implements _$OriginViewCopyWith<$Res> {
  __$OriginViewCopyWithImpl(this._self, this._then);

  final _OriginView _self;
  final $Res Function(_OriginView) _then;

/// Create a copy of OriginView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = freezed,Object? lat = freezed,Object? lon = freezed,Object? depthKm = freezed,Object? depthFixed = null,Object? depthSource = null,Object? rms = freezed,Object? erhKm = freezed,Object? erzKm = freezed,Object? gapDeg = freezed,Object? dminKm = freezed,Object? quality = null,Object? qualityFit = null,Object? qualityGeometry = null,Object? nStations = null,Object? nP = null,Object? nS = null,Object? velocityModel = null,Object? unreliable = null,Object? arrivals = null,Object? depthPhases = freezed,}) {
  return _then(_OriginView(
time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,depthKm: freezed == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double?,depthFixed: null == depthFixed ? _self.depthFixed : depthFixed // ignore: cast_nullable_to_non_nullable
as bool,depthSource: null == depthSource ? _self.depthSource : depthSource // ignore: cast_nullable_to_non_nullable
as DepthSource,rms: freezed == rms ? _self.rms : rms // ignore: cast_nullable_to_non_nullable
as double?,erhKm: freezed == erhKm ? _self.erhKm : erhKm // ignore: cast_nullable_to_non_nullable
as double?,erzKm: freezed == erzKm ? _self.erzKm : erzKm // ignore: cast_nullable_to_non_nullable
as double?,gapDeg: freezed == gapDeg ? _self.gapDeg : gapDeg // ignore: cast_nullable_to_non_nullable
as double?,dminKm: freezed == dminKm ? _self.dminKm : dminKm // ignore: cast_nullable_to_non_nullable
as double?,quality: null == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String,qualityFit: null == qualityFit ? _self.qualityFit : qualityFit // ignore: cast_nullable_to_non_nullable
as String,qualityGeometry: null == qualityGeometry ? _self.qualityGeometry : qualityGeometry // ignore: cast_nullable_to_non_nullable
as String,nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,nP: null == nP ? _self.nP : nP // ignore: cast_nullable_to_non_nullable
as int,nS: null == nS ? _self.nS : nS // ignore: cast_nullable_to_non_nullable
as int,velocityModel: null == velocityModel ? _self.velocityModel : velocityModel // ignore: cast_nullable_to_non_nullable
as String,unreliable: null == unreliable ? _self.unreliable : unreliable // ignore: cast_nullable_to_non_nullable
as bool,arrivals: null == arrivals ? _self.arrivals : arrivals // ignore: cast_nullable_to_non_nullable
as List<ArrivalView>,depthPhases: freezed == depthPhases ? _self.depthPhases : depthPhases // ignore: cast_nullable_to_non_nullable
as DepthPhasesSummary?,
  ));
}


}

/// @nodoc
mixin _$PrerequisitesView {

 MessageView? get locate; MessageView? get autopick; MessageView? get magnitudes;
/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PrerequisitesViewCopyWith<PrerequisitesView> get copyWith => _$PrerequisitesViewCopyWithImpl<PrerequisitesView>(this as PrerequisitesView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PrerequisitesView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PrerequisitesView&&(identical(other.locate, _this.locate) || other.locate == _this.locate)&&(identical(other.autopick, _this.autopick) || other.autopick == _this.autopick)&&(identical(other.magnitudes, _this.magnitudes) || other.magnitudes == _this.magnitudes));
}


@override
int get hashCode {
  final _this = this as PrerequisitesView;
  return Object.hash(runtimeType,_this.locate,_this.autopick,_this.magnitudes);
}

@override
String toString() {
  final _this = this as PrerequisitesView;
  return 'PrerequisitesView(locate: ${_this.locate}, autopick: ${_this.autopick}, magnitudes: ${_this.magnitudes})';
}


}

/// @nodoc
abstract mixin class $PrerequisitesViewCopyWith<$Res>  {
  factory $PrerequisitesViewCopyWith(PrerequisitesView value, $Res Function(PrerequisitesView) _then) = _$PrerequisitesViewCopyWithImpl;
@useResult
$Res call({
 MessageView? locate, MessageView? autopick, MessageView? magnitudes
});


$MessageViewCopyWith<$Res>? get locate;$MessageViewCopyWith<$Res>? get autopick;$MessageViewCopyWith<$Res>? get magnitudes;

}
/// @nodoc
class _$PrerequisitesViewCopyWithImpl<$Res>
    implements $PrerequisitesViewCopyWith<$Res> {
  _$PrerequisitesViewCopyWithImpl(this._self, this._then);

  final PrerequisitesView _self;
  final $Res Function(PrerequisitesView) _then;

/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locate = freezed,Object? autopick = freezed,Object? magnitudes = freezed,}) {
  return _then(PrerequisitesView(
locate: freezed == locate ? _self.locate : locate // ignore: cast_nullable_to_non_nullable
as MessageView?,autopick: freezed == autopick ? _self.autopick : autopick // ignore: cast_nullable_to_non_nullable
as MessageView?,magnitudes: freezed == magnitudes ? _self.magnitudes : magnitudes // ignore: cast_nullable_to_non_nullable
as MessageView?,
  ));
}
/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get locate {
    if (_self.locate == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.locate!, (value) {
    return _then(_self.copyWith(locate: value));
  });
}/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get autopick {
    if (_self.autopick == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.autopick!, (value) {
    return _then(_self.copyWith(autopick: value));
  });
}/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get magnitudes {
    if (_self.magnitudes == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.magnitudes!, (value) {
    return _then(_self.copyWith(magnitudes: value));
  });
}
}


/// Adds pattern-matching-related methods to [PrerequisitesView].
extension PrerequisitesViewPatterns on PrerequisitesView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PrerequisitesView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PrerequisitesView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PrerequisitesView value)  $default,){
final _that = this;
switch (_that) {
case _PrerequisitesView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PrerequisitesView value)?  $default,){
final _that = this;
switch (_that) {
case _PrerequisitesView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MessageView? locate,  MessageView? autopick,  MessageView? magnitudes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PrerequisitesView() when $default != null:
return $default(_that.locate,_that.autopick,_that.magnitudes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MessageView? locate,  MessageView? autopick,  MessageView? magnitudes)  $default,) {final _that = this;
switch (_that) {
case _PrerequisitesView():
return $default(_that.locate,_that.autopick,_that.magnitudes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MessageView? locate,  MessageView? autopick,  MessageView? magnitudes)?  $default,) {final _that = this;
switch (_that) {
case _PrerequisitesView() when $default != null:
return $default(_that.locate,_that.autopick,_that.magnitudes);case _:
  return null;

}
}

}

/// @nodoc


class _PrerequisitesView implements PrerequisitesView {
  const _PrerequisitesView({this.locate, this.autopick, this.magnitudes});
  

@override final  MessageView? locate;
@override final  MessageView? autopick;
@override final  MessageView? magnitudes;

/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PrerequisitesViewCopyWith<_PrerequisitesView> get copyWith => __$PrerequisitesViewCopyWithImpl<_PrerequisitesView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PrerequisitesView&&(identical(other.locate, locate) || other.locate == locate)&&(identical(other.autopick, autopick) || other.autopick == autopick)&&(identical(other.magnitudes, magnitudes) || other.magnitudes == magnitudes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locate,autopick,magnitudes);
}

@override
String toString() {
    return 'PrerequisitesView(locate: $locate, autopick: $autopick, magnitudes: $magnitudes)';
}


}

/// @nodoc
abstract mixin class _$PrerequisitesViewCopyWith<$Res> implements $PrerequisitesViewCopyWith<$Res> {
  factory _$PrerequisitesViewCopyWith(_PrerequisitesView value, $Res Function(_PrerequisitesView) _then) = __$PrerequisitesViewCopyWithImpl;
@override @useResult
$Res call({
 MessageView? locate, MessageView? autopick, MessageView? magnitudes
});


@override $MessageViewCopyWith<$Res>? get locate;@override $MessageViewCopyWith<$Res>? get autopick;@override $MessageViewCopyWith<$Res>? get magnitudes;

}
/// @nodoc
class __$PrerequisitesViewCopyWithImpl<$Res>
    implements _$PrerequisitesViewCopyWith<$Res> {
  __$PrerequisitesViewCopyWithImpl(this._self, this._then);

  final _PrerequisitesView _self;
  final $Res Function(_PrerequisitesView) _then;

/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locate = freezed,Object? autopick = freezed,Object? magnitudes = freezed,}) {
  return _then(_PrerequisitesView(
locate: freezed == locate ? _self.locate : locate // ignore: cast_nullable_to_non_nullable
as MessageView?,autopick: freezed == autopick ? _self.autopick : autopick // ignore: cast_nullable_to_non_nullable
as MessageView?,magnitudes: freezed == magnitudes ? _self.magnitudes : magnitudes // ignore: cast_nullable_to_non_nullable
as MessageView?,
  ));
}

/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get locate {
    if (_self.locate == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.locate!, (value) {
    return _then(_self.copyWith(locate: value));
  });
}/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get autopick {
    if (_self.autopick == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.autopick!, (value) {
    return _then(_self.copyWith(autopick: value));
  });
}/// Create a copy of PrerequisitesView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get magnitudes {
    if (_self.magnitudes == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.magnitudes!, (value) {
    return _then(_self.copyWith(magnitudes: value));
  });
}
}

/// @nodoc
mixin _$GlobalStationsView {

 MessageView? get block; bool get suggested;
/// Create a copy of GlobalStationsView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GlobalStationsViewCopyWith<GlobalStationsView> get copyWith => _$GlobalStationsViewCopyWithImpl<GlobalStationsView>(this as GlobalStationsView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GlobalStationsView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobalStationsView&&(identical(other.block, _this.block) || other.block == _this.block)&&(identical(other.suggested, _this.suggested) || other.suggested == _this.suggested));
}


@override
int get hashCode {
  final _this = this as GlobalStationsView;
  return Object.hash(runtimeType,_this.block,_this.suggested);
}

@override
String toString() {
  final _this = this as GlobalStationsView;
  return 'GlobalStationsView(block: ${_this.block}, suggested: ${_this.suggested})';
}


}

/// @nodoc
abstract mixin class $GlobalStationsViewCopyWith<$Res>  {
  factory $GlobalStationsViewCopyWith(GlobalStationsView value, $Res Function(GlobalStationsView) _then) = _$GlobalStationsViewCopyWithImpl;
@useResult
$Res call({
 MessageView? block, bool suggested
});


$MessageViewCopyWith<$Res>? get block;

}
/// @nodoc
class _$GlobalStationsViewCopyWithImpl<$Res>
    implements $GlobalStationsViewCopyWith<$Res> {
  _$GlobalStationsViewCopyWithImpl(this._self, this._then);

  final GlobalStationsView _self;
  final $Res Function(GlobalStationsView) _then;

/// Create a copy of GlobalStationsView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? block = freezed,Object? suggested = null,}) {
  return _then(GlobalStationsView(
block: freezed == block ? _self.block : block // ignore: cast_nullable_to_non_nullable
as MessageView?,suggested: null == suggested ? _self.suggested : suggested // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of GlobalStationsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get block {
    if (_self.block == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.block!, (value) {
    return _then(_self.copyWith(block: value));
  });
}
}


/// Adds pattern-matching-related methods to [GlobalStationsView].
extension GlobalStationsViewPatterns on GlobalStationsView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GlobalStationsView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GlobalStationsView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GlobalStationsView value)  $default,){
final _that = this;
switch (_that) {
case _GlobalStationsView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GlobalStationsView value)?  $default,){
final _that = this;
switch (_that) {
case _GlobalStationsView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MessageView? block,  bool suggested)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GlobalStationsView() when $default != null:
return $default(_that.block,_that.suggested);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MessageView? block,  bool suggested)  $default,) {final _that = this;
switch (_that) {
case _GlobalStationsView():
return $default(_that.block,_that.suggested);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MessageView? block,  bool suggested)?  $default,) {final _that = this;
switch (_that) {
case _GlobalStationsView() when $default != null:
return $default(_that.block,_that.suggested);case _:
  return null;

}
}

}

/// @nodoc


class _GlobalStationsView implements GlobalStationsView {
  const _GlobalStationsView({this.block, this.suggested = false});
  

@override final  MessageView? block;
@override@JsonKey() final  bool suggested;

/// Create a copy of GlobalStationsView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GlobalStationsViewCopyWith<_GlobalStationsView> get copyWith => __$GlobalStationsViewCopyWithImpl<_GlobalStationsView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GlobalStationsView&&(identical(other.block, block) || other.block == block)&&(identical(other.suggested, suggested) || other.suggested == suggested));
}


@override
int get hashCode {
    return Object.hash(runtimeType,block,suggested);
}

@override
String toString() {
    return 'GlobalStationsView(block: $block, suggested: $suggested)';
}


}

/// @nodoc
abstract mixin class _$GlobalStationsViewCopyWith<$Res> implements $GlobalStationsViewCopyWith<$Res> {
  factory _$GlobalStationsViewCopyWith(_GlobalStationsView value, $Res Function(_GlobalStationsView) _then) = __$GlobalStationsViewCopyWithImpl;
@override @useResult
$Res call({
 MessageView? block, bool suggested
});


@override $MessageViewCopyWith<$Res>? get block;

}
/// @nodoc
class __$GlobalStationsViewCopyWithImpl<$Res>
    implements _$GlobalStationsViewCopyWith<$Res> {
  __$GlobalStationsViewCopyWithImpl(this._self, this._then);

  final _GlobalStationsView _self;
  final $Res Function(_GlobalStationsView) _then;

/// Create a copy of GlobalStationsView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? block = freezed,Object? suggested = null,}) {
  return _then(_GlobalStationsView(
block: freezed == block ? _self.block : block // ignore: cast_nullable_to_non_nullable
as MessageView?,suggested: null == suggested ? _self.suggested : suggested // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of GlobalStationsView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get block {
    if (_self.block == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.block!, (value) {
    return _then(_self.copyWith(block: value));
  });
}
}

/// @nodoc
mixin _$TablesView {

 int get requested; int get ready; int get pending; int get building; int get failed;
/// Create a copy of TablesView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TablesViewCopyWith<TablesView> get copyWith => _$TablesViewCopyWithImpl<TablesView>(this as TablesView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TablesView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TablesView&&(identical(other.requested, _this.requested) || other.requested == _this.requested)&&(identical(other.ready, _this.ready) || other.ready == _this.ready)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.building, _this.building) || other.building == _this.building)&&(identical(other.failed, _this.failed) || other.failed == _this.failed));
}


@override
int get hashCode {
  final _this = this as TablesView;
  return Object.hash(runtimeType,_this.requested,_this.ready,_this.pending,_this.building,_this.failed);
}

@override
String toString() {
  final _this = this as TablesView;
  return 'TablesView(requested: ${_this.requested}, ready: ${_this.ready}, pending: ${_this.pending}, building: ${_this.building}, failed: ${_this.failed})';
}


}

/// @nodoc
abstract mixin class $TablesViewCopyWith<$Res>  {
  factory $TablesViewCopyWith(TablesView value, $Res Function(TablesView) _then) = _$TablesViewCopyWithImpl;
@useResult
$Res call({
 int requested, int ready, int pending, int building, int failed
});




}
/// @nodoc
class _$TablesViewCopyWithImpl<$Res>
    implements $TablesViewCopyWith<$Res> {
  _$TablesViewCopyWithImpl(this._self, this._then);

  final TablesView _self;
  final $Res Function(TablesView) _then;

/// Create a copy of TablesView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requested = null,Object? ready = null,Object? pending = null,Object? building = null,Object? failed = null,}) {
  return _then(TablesView(
requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,building: null == building ? _self.building : building // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [TablesView].
extension TablesViewPatterns on TablesView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TablesView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TablesView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TablesView value)  $default,){
final _that = this;
switch (_that) {
case _TablesView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TablesView value)?  $default,){
final _that = this;
switch (_that) {
case _TablesView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int requested,  int ready,  int pending,  int building,  int failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TablesView() when $default != null:
return $default(_that.requested,_that.ready,_that.pending,_that.building,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int requested,  int ready,  int pending,  int building,  int failed)  $default,) {final _that = this;
switch (_that) {
case _TablesView():
return $default(_that.requested,_that.ready,_that.pending,_that.building,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int requested,  int ready,  int pending,  int building,  int failed)?  $default,) {final _that = this;
switch (_that) {
case _TablesView() when $default != null:
return $default(_that.requested,_that.ready,_that.pending,_that.building,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _TablesView implements TablesView {
  const _TablesView({this.requested = 0, this.ready = 0, this.pending = 0, this.building = 0, this.failed = 0});
  

@override@JsonKey() final  int requested;
@override@JsonKey() final  int ready;
@override@JsonKey() final  int pending;
@override@JsonKey() final  int building;
@override@JsonKey() final  int failed;

/// Create a copy of TablesView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TablesViewCopyWith<_TablesView> get copyWith => __$TablesViewCopyWithImpl<_TablesView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TablesView&&(identical(other.requested, requested) || other.requested == requested)&&(identical(other.ready, ready) || other.ready == ready)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.building, building) || other.building == building)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,requested,ready,pending,building,failed);
}

@override
String toString() {
    return 'TablesView(requested: $requested, ready: $ready, pending: $pending, building: $building, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$TablesViewCopyWith<$Res> implements $TablesViewCopyWith<$Res> {
  factory _$TablesViewCopyWith(_TablesView value, $Res Function(_TablesView) _then) = __$TablesViewCopyWithImpl;
@override @useResult
$Res call({
 int requested, int ready, int pending, int building, int failed
});




}
/// @nodoc
class __$TablesViewCopyWithImpl<$Res>
    implements _$TablesViewCopyWith<$Res> {
  __$TablesViewCopyWithImpl(this._self, this._then);

  final _TablesView _self;
  final $Res Function(_TablesView) _then;

/// Create a copy of TablesView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requested = null,Object? ready = null,Object? pending = null,Object? building = null,Object? failed = null,}) {
  return _then(_TablesView(
requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as int,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as int,building: null == building ? _self.building : building // ignore: cast_nullable_to_non_nullable
as int,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$EventView {

 int get revision; bool get dirty; String? get path; String? get autoId; EventScope? get scope; EventReference? get reference; bool get originStale; bool get magnitudesStale; List<PickItem> get picks; List<PickItem> get otherPicks; List<WorkspaceEvent> get events; String get currentId; int get unassociated; OriginView? get origin; List<MagnitudeView> get magnitudes; List<MagnitudeDiagnosticView> get magnitudeDiagnostics; CmtView? get cmt; CmtView? get wphase; PrerequisitesView get prerequisites; GlobalStationsView get globalStations; String? get pending; ProgressView? get progress; ProgressView? get measuring; MessageView? get message; int? get rejected; int? get associated; TablesView get tables; bool get fallback1d;
/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventViewCopyWith<EventView> get copyWith => _$EventViewCopyWithImpl<EventView>(this as EventView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventView&&(identical(other.revision, _this.revision) || other.revision == _this.revision)&&(identical(other.dirty, _this.dirty) || other.dirty == _this.dirty)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.autoId, _this.autoId) || other.autoId == _this.autoId)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.originStale, _this.originStale) || other.originStale == _this.originStale)&&(identical(other.magnitudesStale, _this.magnitudesStale) || other.magnitudesStale == _this.magnitudesStale)&&const DeepCollectionEquality().equals(other.picks, _this.picks)&&const DeepCollectionEquality().equals(other.otherPicks, _this.otherPicks)&&const DeepCollectionEquality().equals(other.events, _this.events)&&(identical(other.currentId, _this.currentId) || other.currentId == _this.currentId)&&(identical(other.unassociated, _this.unassociated) || other.unassociated == _this.unassociated)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&const DeepCollectionEquality().equals(other.magnitudes, _this.magnitudes)&&const DeepCollectionEquality().equals(other.magnitudeDiagnostics, _this.magnitudeDiagnostics)&&(identical(other.cmt, _this.cmt) || other.cmt == _this.cmt)&&(identical(other.wphase, _this.wphase) || other.wphase == _this.wphase)&&(identical(other.prerequisites, _this.prerequisites) || other.prerequisites == _this.prerequisites)&&(identical(other.globalStations, _this.globalStations) || other.globalStations == _this.globalStations)&&(identical(other.pending, _this.pending) || other.pending == _this.pending)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.measuring, _this.measuring) || other.measuring == _this.measuring)&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.rejected, _this.rejected) || other.rejected == _this.rejected)&&(identical(other.associated, _this.associated) || other.associated == _this.associated)&&(identical(other.tables, _this.tables) || other.tables == _this.tables)&&(identical(other.fallback1d, _this.fallback1d) || other.fallback1d == _this.fallback1d));
}


@override
int get hashCode {
  final _this = this as EventView;
  return Object.hashAll([runtimeType,_this.revision,_this.dirty,_this.path,_this.autoId,_this.scope,_this.reference,_this.originStale,_this.magnitudesStale,const DeepCollectionEquality().hash(_this.picks),const DeepCollectionEquality().hash(_this.otherPicks),const DeepCollectionEquality().hash(_this.events),_this.currentId,_this.unassociated,_this.origin,const DeepCollectionEquality().hash(_this.magnitudes),const DeepCollectionEquality().hash(_this.magnitudeDiagnostics),_this.cmt,_this.wphase,_this.prerequisites,_this.globalStations,_this.pending,_this.progress,_this.measuring,_this.message,_this.rejected,_this.associated,_this.tables,_this.fallback1d]);
}

@override
String toString() {
  final _this = this as EventView;
  return 'EventView(revision: ${_this.revision}, dirty: ${_this.dirty}, path: ${_this.path}, autoId: ${_this.autoId}, scope: ${_this.scope}, reference: ${_this.reference}, originStale: ${_this.originStale}, magnitudesStale: ${_this.magnitudesStale}, picks: ${_this.picks}, otherPicks: ${_this.otherPicks}, events: ${_this.events}, currentId: ${_this.currentId}, unassociated: ${_this.unassociated}, origin: ${_this.origin}, magnitudes: ${_this.magnitudes}, magnitudeDiagnostics: ${_this.magnitudeDiagnostics}, cmt: ${_this.cmt}, wphase: ${_this.wphase}, prerequisites: ${_this.prerequisites}, globalStations: ${_this.globalStations}, pending: ${_this.pending}, progress: ${_this.progress}, measuring: ${_this.measuring}, message: ${_this.message}, rejected: ${_this.rejected}, associated: ${_this.associated}, tables: ${_this.tables}, fallback1d: ${_this.fallback1d})';
}


}

/// @nodoc
abstract mixin class $EventViewCopyWith<$Res>  {
  factory $EventViewCopyWith(EventView value, $Res Function(EventView) _then) = _$EventViewCopyWithImpl;
@useResult
$Res call({
 int revision, bool dirty, String? path, String? autoId, EventScope? scope, EventReference? reference, bool originStale, bool magnitudesStale, List<PickItem> picks, List<PickItem> otherPicks, List<WorkspaceEvent> events, String currentId, int unassociated, OriginView? origin, List<MagnitudeView> magnitudes, List<MagnitudeDiagnosticView> magnitudeDiagnostics, CmtView? cmt, CmtView? wphase, PrerequisitesView prerequisites, GlobalStationsView globalStations, String? pending, ProgressView? progress, ProgressView? measuring, MessageView? message, int? rejected, int? associated, TablesView tables, bool fallback1d
});


$EventScopeCopyWith<$Res>? get scope;$EventReferenceCopyWith<$Res>? get reference;$OriginViewCopyWith<$Res>? get origin;$CmtViewCopyWith<$Res>? get cmt;$CmtViewCopyWith<$Res>? get wphase;$PrerequisitesViewCopyWith<$Res> get prerequisites;$GlobalStationsViewCopyWith<$Res> get globalStations;$ProgressViewCopyWith<$Res>? get progress;$ProgressViewCopyWith<$Res>? get measuring;$MessageViewCopyWith<$Res>? get message;$TablesViewCopyWith<$Res> get tables;

}
/// @nodoc
class _$EventViewCopyWithImpl<$Res>
    implements $EventViewCopyWith<$Res> {
  _$EventViewCopyWithImpl(this._self, this._then);

  final EventView _self;
  final $Res Function(EventView) _then;

/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? revision = null,Object? dirty = null,Object? path = freezed,Object? autoId = freezed,Object? scope = freezed,Object? reference = freezed,Object? originStale = null,Object? magnitudesStale = null,Object? picks = null,Object? otherPicks = null,Object? events = null,Object? currentId = null,Object? unassociated = null,Object? origin = freezed,Object? magnitudes = null,Object? magnitudeDiagnostics = null,Object? cmt = freezed,Object? wphase = freezed,Object? prerequisites = null,Object? globalStations = null,Object? pending = freezed,Object? progress = freezed,Object? measuring = freezed,Object? message = freezed,Object? rejected = freezed,Object? associated = freezed,Object? tables = null,Object? fallback1d = null,}) {
  return _then(EventView(
revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,autoId: freezed == autoId ? _self.autoId : autoId // ignore: cast_nullable_to_non_nullable
as String?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as EventScope?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as EventReference?,originStale: null == originStale ? _self.originStale : originStale // ignore: cast_nullable_to_non_nullable
as bool,magnitudesStale: null == magnitudesStale ? _self.magnitudesStale : magnitudesStale // ignore: cast_nullable_to_non_nullable
as bool,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as List<PickItem>,otherPicks: null == otherPicks ? _self.otherPicks : otherPicks // ignore: cast_nullable_to_non_nullable
as List<PickItem>,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<WorkspaceEvent>,currentId: null == currentId ? _self.currentId : currentId // ignore: cast_nullable_to_non_nullable
as String,unassociated: null == unassociated ? _self.unassociated : unassociated // ignore: cast_nullable_to_non_nullable
as int,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as OriginView?,magnitudes: null == magnitudes ? _self.magnitudes : magnitudes // ignore: cast_nullable_to_non_nullable
as List<MagnitudeView>,magnitudeDiagnostics: null == magnitudeDiagnostics ? _self.magnitudeDiagnostics : magnitudeDiagnostics // ignore: cast_nullable_to_non_nullable
as List<MagnitudeDiagnosticView>,cmt: freezed == cmt ? _self.cmt : cmt // ignore: cast_nullable_to_non_nullable
as CmtView?,wphase: freezed == wphase ? _self.wphase : wphase // ignore: cast_nullable_to_non_nullable
as CmtView?,prerequisites: null == prerequisites ? _self.prerequisites : prerequisites // ignore: cast_nullable_to_non_nullable
as PrerequisitesView,globalStations: null == globalStations ? _self.globalStations : globalStations // ignore: cast_nullable_to_non_nullable
as GlobalStationsView,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as String?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ProgressView?,measuring: freezed == measuring ? _self.measuring : measuring // ignore: cast_nullable_to_non_nullable
as ProgressView?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageView?,rejected: freezed == rejected ? _self.rejected : rejected // ignore: cast_nullable_to_non_nullable
as int?,associated: freezed == associated ? _self.associated : associated // ignore: cast_nullable_to_non_nullable
as int?,tables: null == tables ? _self.tables : tables // ignore: cast_nullable_to_non_nullable
as TablesView,fallback1d: null == fallback1d ? _self.fallback1d : fallback1d // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventScopeCopyWith<$Res>? get scope {
    if (_self.scope == null) {
    return null;
  }

  return $EventScopeCopyWith<$Res>(_self.scope!, (value) {
    return _then(_self.copyWith(scope: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventReferenceCopyWith<$Res>? get reference {
    if (_self.reference == null) {
    return null;
  }

  return $EventReferenceCopyWith<$Res>(_self.reference!, (value) {
    return _then(_self.copyWith(reference: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OriginViewCopyWith<$Res>? get origin {
    if (_self.origin == null) {
    return null;
  }

  return $OriginViewCopyWith<$Res>(_self.origin!, (value) {
    return _then(_self.copyWith(origin: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmtViewCopyWith<$Res>? get cmt {
    if (_self.cmt == null) {
    return null;
  }

  return $CmtViewCopyWith<$Res>(_self.cmt!, (value) {
    return _then(_self.copyWith(cmt: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmtViewCopyWith<$Res>? get wphase {
    if (_self.wphase == null) {
    return null;
  }

  return $CmtViewCopyWith<$Res>(_self.wphase!, (value) {
    return _then(_self.copyWith(wphase: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrerequisitesViewCopyWith<$Res> get prerequisites {
  
  return $PrerequisitesViewCopyWith<$Res>(_self.prerequisites, (value) {
    return _then(_self.copyWith(prerequisites: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlobalStationsViewCopyWith<$Res> get globalStations {
  
  return $GlobalStationsViewCopyWith<$Res>(_self.globalStations, (value) {
    return _then(_self.copyWith(globalStations: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ProgressViewCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<$Res>? get measuring {
    if (_self.measuring == null) {
    return null;
  }

  return $ProgressViewCopyWith<$Res>(_self.measuring!, (value) {
    return _then(_self.copyWith(measuring: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get message {
    if (_self.message == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.message!, (value) {
    return _then(_self.copyWith(message: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TablesViewCopyWith<$Res> get tables {
  
  return $TablesViewCopyWith<$Res>(_self.tables, (value) {
    return _then(_self.copyWith(tables: value));
  });
}
}


/// Adds pattern-matching-related methods to [EventView].
extension EventViewPatterns on EventView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventView value)  $default,){
final _that = this;
switch (_that) {
case _EventView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventView value)?  $default,){
final _that = this;
switch (_that) {
case _EventView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int revision,  bool dirty,  String? path,  String? autoId,  EventScope? scope,  EventReference? reference,  bool originStale,  bool magnitudesStale,  List<PickItem> picks,  List<PickItem> otherPicks,  List<WorkspaceEvent> events,  String currentId,  int unassociated,  OriginView? origin,  List<MagnitudeView> magnitudes,  List<MagnitudeDiagnosticView> magnitudeDiagnostics,  CmtView? cmt,  CmtView? wphase,  PrerequisitesView prerequisites,  GlobalStationsView globalStations,  String? pending,  ProgressView? progress,  ProgressView? measuring,  MessageView? message,  int? rejected,  int? associated,  TablesView tables,  bool fallback1d)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventView() when $default != null:
return $default(_that.revision,_that.dirty,_that.path,_that.autoId,_that.scope,_that.reference,_that.originStale,_that.magnitudesStale,_that.picks,_that.otherPicks,_that.events,_that.currentId,_that.unassociated,_that.origin,_that.magnitudes,_that.magnitudeDiagnostics,_that.cmt,_that.wphase,_that.prerequisites,_that.globalStations,_that.pending,_that.progress,_that.measuring,_that.message,_that.rejected,_that.associated,_that.tables,_that.fallback1d);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int revision,  bool dirty,  String? path,  String? autoId,  EventScope? scope,  EventReference? reference,  bool originStale,  bool magnitudesStale,  List<PickItem> picks,  List<PickItem> otherPicks,  List<WorkspaceEvent> events,  String currentId,  int unassociated,  OriginView? origin,  List<MagnitudeView> magnitudes,  List<MagnitudeDiagnosticView> magnitudeDiagnostics,  CmtView? cmt,  CmtView? wphase,  PrerequisitesView prerequisites,  GlobalStationsView globalStations,  String? pending,  ProgressView? progress,  ProgressView? measuring,  MessageView? message,  int? rejected,  int? associated,  TablesView tables,  bool fallback1d)  $default,) {final _that = this;
switch (_that) {
case _EventView():
return $default(_that.revision,_that.dirty,_that.path,_that.autoId,_that.scope,_that.reference,_that.originStale,_that.magnitudesStale,_that.picks,_that.otherPicks,_that.events,_that.currentId,_that.unassociated,_that.origin,_that.magnitudes,_that.magnitudeDiagnostics,_that.cmt,_that.wphase,_that.prerequisites,_that.globalStations,_that.pending,_that.progress,_that.measuring,_that.message,_that.rejected,_that.associated,_that.tables,_that.fallback1d);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int revision,  bool dirty,  String? path,  String? autoId,  EventScope? scope,  EventReference? reference,  bool originStale,  bool magnitudesStale,  List<PickItem> picks,  List<PickItem> otherPicks,  List<WorkspaceEvent> events,  String currentId,  int unassociated,  OriginView? origin,  List<MagnitudeView> magnitudes,  List<MagnitudeDiagnosticView> magnitudeDiagnostics,  CmtView? cmt,  CmtView? wphase,  PrerequisitesView prerequisites,  GlobalStationsView globalStations,  String? pending,  ProgressView? progress,  ProgressView? measuring,  MessageView? message,  int? rejected,  int? associated,  TablesView tables,  bool fallback1d)?  $default,) {final _that = this;
switch (_that) {
case _EventView() when $default != null:
return $default(_that.revision,_that.dirty,_that.path,_that.autoId,_that.scope,_that.reference,_that.originStale,_that.magnitudesStale,_that.picks,_that.otherPicks,_that.events,_that.currentId,_that.unassociated,_that.origin,_that.magnitudes,_that.magnitudeDiagnostics,_that.cmt,_that.wphase,_that.prerequisites,_that.globalStations,_that.pending,_that.progress,_that.measuring,_that.message,_that.rejected,_that.associated,_that.tables,_that.fallback1d);case _:
  return null;

}
}

}

/// @nodoc


class _EventView extends EventView {
  const _EventView({this.revision = 0, this.dirty = false, this.path, this.autoId, this.scope, this.reference, this.originStale = false, this.magnitudesStale = false, this.picks = const <PickItem>[], this.otherPicks = const <PickItem>[], required this.events, required this.currentId, this.unassociated = 0, this.origin, this.magnitudes = const <MagnitudeView>[], this.magnitudeDiagnostics = const <MagnitudeDiagnosticView>[], this.cmt, this.wphase, this.prerequisites = const PrerequisitesView(), this.globalStations = const GlobalStationsView(), this.pending, this.progress, this.measuring, this.message, this.rejected, this.associated, this.tables = const TablesView(), this.fallback1d = false}): super._();
  

@override@JsonKey() final  int revision;
@override@JsonKey() final  bool dirty;
@override final  String? path;
@override final  String? autoId;
@override final  EventScope? scope;
@override final  EventReference? reference;
@override@JsonKey() final  bool originStale;
@override@JsonKey() final  bool magnitudesStale;
@override@JsonKey() final  List<PickItem> picks;
@override@JsonKey() final  List<PickItem> otherPicks;
@override final  List<WorkspaceEvent> events;
@override final  String currentId;
@override@JsonKey() final  int unassociated;
@override final  OriginView? origin;
@override@JsonKey() final  List<MagnitudeView> magnitudes;
@override@JsonKey() final  List<MagnitudeDiagnosticView> magnitudeDiagnostics;
@override final  CmtView? cmt;
@override final  CmtView? wphase;
@override@JsonKey() final  PrerequisitesView prerequisites;
@override@JsonKey() final  GlobalStationsView globalStations;
@override final  String? pending;
@override final  ProgressView? progress;
@override final  ProgressView? measuring;
@override final  MessageView? message;
@override final  int? rejected;
@override final  int? associated;
@override@JsonKey() final  TablesView tables;
@override@JsonKey() final  bool fallback1d;

/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventViewCopyWith<_EventView> get copyWith => __$EventViewCopyWithImpl<_EventView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventView&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.path, path) || other.path == path)&&(identical(other.autoId, autoId) || other.autoId == autoId)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.originStale, originStale) || other.originStale == originStale)&&(identical(other.magnitudesStale, magnitudesStale) || other.magnitudesStale == magnitudesStale)&&const DeepCollectionEquality().equals(other.picks, picks)&&const DeepCollectionEquality().equals(other.otherPicks, otherPicks)&&const DeepCollectionEquality().equals(other.events, events)&&(identical(other.currentId, currentId) || other.currentId == currentId)&&(identical(other.unassociated, unassociated) || other.unassociated == unassociated)&&(identical(other.origin, origin) || other.origin == origin)&&const DeepCollectionEquality().equals(other.magnitudes, magnitudes)&&const DeepCollectionEquality().equals(other.magnitudeDiagnostics, magnitudeDiagnostics)&&(identical(other.cmt, cmt) || other.cmt == cmt)&&(identical(other.wphase, wphase) || other.wphase == wphase)&&(identical(other.prerequisites, prerequisites) || other.prerequisites == prerequisites)&&(identical(other.globalStations, globalStations) || other.globalStations == globalStations)&&(identical(other.pending, pending) || other.pending == pending)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.measuring, measuring) || other.measuring == measuring)&&(identical(other.message, message) || other.message == message)&&(identical(other.rejected, rejected) || other.rejected == rejected)&&(identical(other.associated, associated) || other.associated == associated)&&(identical(other.tables, tables) || other.tables == tables)&&(identical(other.fallback1d, fallback1d) || other.fallback1d == fallback1d));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,revision,dirty,path,autoId,scope,reference,originStale,magnitudesStale,const DeepCollectionEquality().hash(picks),const DeepCollectionEquality().hash(otherPicks),const DeepCollectionEquality().hash(events),currentId,unassociated,origin,const DeepCollectionEquality().hash(magnitudes),const DeepCollectionEquality().hash(magnitudeDiagnostics),cmt,wphase,prerequisites,globalStations,pending,progress,measuring,message,rejected,associated,tables,fallback1d]);
}

@override
String toString() {
    return 'EventView(revision: $revision, dirty: $dirty, path: $path, autoId: $autoId, scope: $scope, reference: $reference, originStale: $originStale, magnitudesStale: $magnitudesStale, picks: $picks, otherPicks: $otherPicks, events: $events, currentId: $currentId, unassociated: $unassociated, origin: $origin, magnitudes: $magnitudes, magnitudeDiagnostics: $magnitudeDiagnostics, cmt: $cmt, wphase: $wphase, prerequisites: $prerequisites, globalStations: $globalStations, pending: $pending, progress: $progress, measuring: $measuring, message: $message, rejected: $rejected, associated: $associated, tables: $tables, fallback1d: $fallback1d)';
}


}

/// @nodoc
abstract mixin class _$EventViewCopyWith<$Res> implements $EventViewCopyWith<$Res> {
  factory _$EventViewCopyWith(_EventView value, $Res Function(_EventView) _then) = __$EventViewCopyWithImpl;
@override @useResult
$Res call({
 int revision, bool dirty, String? path, String? autoId, EventScope? scope, EventReference? reference, bool originStale, bool magnitudesStale, List<PickItem> picks, List<PickItem> otherPicks, List<WorkspaceEvent> events, String currentId, int unassociated, OriginView? origin, List<MagnitudeView> magnitudes, List<MagnitudeDiagnosticView> magnitudeDiagnostics, CmtView? cmt, CmtView? wphase, PrerequisitesView prerequisites, GlobalStationsView globalStations, String? pending, ProgressView? progress, ProgressView? measuring, MessageView? message, int? rejected, int? associated, TablesView tables, bool fallback1d
});


@override $EventScopeCopyWith<$Res>? get scope;@override $EventReferenceCopyWith<$Res>? get reference;@override $OriginViewCopyWith<$Res>? get origin;@override $CmtViewCopyWith<$Res>? get cmt;@override $CmtViewCopyWith<$Res>? get wphase;@override $PrerequisitesViewCopyWith<$Res> get prerequisites;@override $GlobalStationsViewCopyWith<$Res> get globalStations;@override $ProgressViewCopyWith<$Res>? get progress;@override $ProgressViewCopyWith<$Res>? get measuring;@override $MessageViewCopyWith<$Res>? get message;@override $TablesViewCopyWith<$Res> get tables;

}
/// @nodoc
class __$EventViewCopyWithImpl<$Res>
    implements _$EventViewCopyWith<$Res> {
  __$EventViewCopyWithImpl(this._self, this._then);

  final _EventView _self;
  final $Res Function(_EventView) _then;

/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? revision = null,Object? dirty = null,Object? path = freezed,Object? autoId = freezed,Object? scope = freezed,Object? reference = freezed,Object? originStale = null,Object? magnitudesStale = null,Object? picks = null,Object? otherPicks = null,Object? events = null,Object? currentId = null,Object? unassociated = null,Object? origin = freezed,Object? magnitudes = null,Object? magnitudeDiagnostics = null,Object? cmt = freezed,Object? wphase = freezed,Object? prerequisites = null,Object? globalStations = null,Object? pending = freezed,Object? progress = freezed,Object? measuring = freezed,Object? message = freezed,Object? rejected = freezed,Object? associated = freezed,Object? tables = null,Object? fallback1d = null,}) {
  return _then(_EventView(
revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,autoId: freezed == autoId ? _self.autoId : autoId // ignore: cast_nullable_to_non_nullable
as String?,scope: freezed == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as EventScope?,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as EventReference?,originStale: null == originStale ? _self.originStale : originStale // ignore: cast_nullable_to_non_nullable
as bool,magnitudesStale: null == magnitudesStale ? _self.magnitudesStale : magnitudesStale // ignore: cast_nullable_to_non_nullable
as bool,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as List<PickItem>,otherPicks: null == otherPicks ? _self.otherPicks : otherPicks // ignore: cast_nullable_to_non_nullable
as List<PickItem>,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as List<WorkspaceEvent>,currentId: null == currentId ? _self.currentId : currentId // ignore: cast_nullable_to_non_nullable
as String,unassociated: null == unassociated ? _self.unassociated : unassociated // ignore: cast_nullable_to_non_nullable
as int,origin: freezed == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as OriginView?,magnitudes: null == magnitudes ? _self.magnitudes : magnitudes // ignore: cast_nullable_to_non_nullable
as List<MagnitudeView>,magnitudeDiagnostics: null == magnitudeDiagnostics ? _self.magnitudeDiagnostics : magnitudeDiagnostics // ignore: cast_nullable_to_non_nullable
as List<MagnitudeDiagnosticView>,cmt: freezed == cmt ? _self.cmt : cmt // ignore: cast_nullable_to_non_nullable
as CmtView?,wphase: freezed == wphase ? _self.wphase : wphase // ignore: cast_nullable_to_non_nullable
as CmtView?,prerequisites: null == prerequisites ? _self.prerequisites : prerequisites // ignore: cast_nullable_to_non_nullable
as PrerequisitesView,globalStations: null == globalStations ? _self.globalStations : globalStations // ignore: cast_nullable_to_non_nullable
as GlobalStationsView,pending: freezed == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as String?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as ProgressView?,measuring: freezed == measuring ? _self.measuring : measuring // ignore: cast_nullable_to_non_nullable
as ProgressView?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageView?,rejected: freezed == rejected ? _self.rejected : rejected // ignore: cast_nullable_to_non_nullable
as int?,associated: freezed == associated ? _self.associated : associated // ignore: cast_nullable_to_non_nullable
as int?,tables: null == tables ? _self.tables : tables // ignore: cast_nullable_to_non_nullable
as TablesView,fallback1d: null == fallback1d ? _self.fallback1d : fallback1d // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventScopeCopyWith<$Res>? get scope {
    if (_self.scope == null) {
    return null;
  }

  return $EventScopeCopyWith<$Res>(_self.scope!, (value) {
    return _then(_self.copyWith(scope: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventReferenceCopyWith<$Res>? get reference {
    if (_self.reference == null) {
    return null;
  }

  return $EventReferenceCopyWith<$Res>(_self.reference!, (value) {
    return _then(_self.copyWith(reference: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OriginViewCopyWith<$Res>? get origin {
    if (_self.origin == null) {
    return null;
  }

  return $OriginViewCopyWith<$Res>(_self.origin!, (value) {
    return _then(_self.copyWith(origin: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmtViewCopyWith<$Res>? get cmt {
    if (_self.cmt == null) {
    return null;
  }

  return $CmtViewCopyWith<$Res>(_self.cmt!, (value) {
    return _then(_self.copyWith(cmt: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CmtViewCopyWith<$Res>? get wphase {
    if (_self.wphase == null) {
    return null;
  }

  return $CmtViewCopyWith<$Res>(_self.wphase!, (value) {
    return _then(_self.copyWith(wphase: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PrerequisitesViewCopyWith<$Res> get prerequisites {
  
  return $PrerequisitesViewCopyWith<$Res>(_self.prerequisites, (value) {
    return _then(_self.copyWith(prerequisites: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlobalStationsViewCopyWith<$Res> get globalStations {
  
  return $GlobalStationsViewCopyWith<$Res>(_self.globalStations, (value) {
    return _then(_self.copyWith(globalStations: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $ProgressViewCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<$Res>? get measuring {
    if (_self.measuring == null) {
    return null;
  }

  return $ProgressViewCopyWith<$Res>(_self.measuring!, (value) {
    return _then(_self.copyWith(measuring: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MessageViewCopyWith<$Res>? get message {
    if (_self.message == null) {
    return null;
  }

  return $MessageViewCopyWith<$Res>(_self.message!, (value) {
    return _then(_self.copyWith(message: value));
  });
}/// Create a copy of EventView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TablesViewCopyWith<$Res> get tables {
  
  return $TablesViewCopyWith<$Res>(_self.tables, (value) {
    return _then(_self.copyWith(tables: value));
  });
}
}

// dart format on
