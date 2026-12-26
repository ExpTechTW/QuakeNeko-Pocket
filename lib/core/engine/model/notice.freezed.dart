// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notice.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NtpStatus {

 String get server; bool get synced; double get offsetS;
/// Create a copy of NtpStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NtpStatusCopyWith<NtpStatus> get copyWith => _$NtpStatusCopyWithImpl<NtpStatus>(this as NtpStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NtpStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NtpStatus&&(identical(other.server, _this.server) || other.server == _this.server)&&(identical(other.synced, _this.synced) || other.synced == _this.synced)&&(identical(other.offsetS, _this.offsetS) || other.offsetS == _this.offsetS));
}


@override
int get hashCode {
  final _this = this as NtpStatus;
  return Object.hash(runtimeType,_this.server,_this.synced,_this.offsetS);
}

@override
String toString() {
  final _this = this as NtpStatus;
  return 'NtpStatus(server: ${_this.server}, synced: ${_this.synced}, offsetS: ${_this.offsetS})';
}


}

/// @nodoc
abstract mixin class $NtpStatusCopyWith<$Res>  {
  factory $NtpStatusCopyWith(NtpStatus value, $Res Function(NtpStatus) _then) = _$NtpStatusCopyWithImpl;
@useResult
$Res call({
 String server, bool synced, double offsetS
});




}
/// @nodoc
class _$NtpStatusCopyWithImpl<$Res>
    implements $NtpStatusCopyWith<$Res> {
  _$NtpStatusCopyWithImpl(this._self, this._then);

  final NtpStatus _self;
  final $Res Function(NtpStatus) _then;

/// Create a copy of NtpStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? server = null,Object? synced = null,Object? offsetS = null,}) {
  return _then(NtpStatus(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,synced: null == synced ? _self.synced : synced // ignore: cast_nullable_to_non_nullable
as bool,offsetS: null == offsetS ? _self.offsetS : offsetS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [NtpStatus].
extension NtpStatusPatterns on NtpStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NtpStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NtpStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NtpStatus value)  $default,){
final _that = this;
switch (_that) {
case _NtpStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NtpStatus value)?  $default,){
final _that = this;
switch (_that) {
case _NtpStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String server,  bool synced,  double offsetS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NtpStatus() when $default != null:
return $default(_that.server,_that.synced,_that.offsetS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String server,  bool synced,  double offsetS)  $default,) {final _that = this;
switch (_that) {
case _NtpStatus():
return $default(_that.server,_that.synced,_that.offsetS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String server,  bool synced,  double offsetS)?  $default,) {final _that = this;
switch (_that) {
case _NtpStatus() when $default != null:
return $default(_that.server,_that.synced,_that.offsetS);case _:
  return null;

}
}

}

/// @nodoc


class _NtpStatus implements NtpStatus {
  const _NtpStatus({this.server = '', this.synced = false, this.offsetS = 0});
  

@override@JsonKey() final  String server;
@override@JsonKey() final  bool synced;
@override@JsonKey() final  double offsetS;

/// Create a copy of NtpStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NtpStatusCopyWith<_NtpStatus> get copyWith => __$NtpStatusCopyWithImpl<_NtpStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NtpStatus&&(identical(other.server, server) || other.server == server)&&(identical(other.synced, synced) || other.synced == synced)&&(identical(other.offsetS, offsetS) || other.offsetS == offsetS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,server,synced,offsetS);
}

@override
String toString() {
    return 'NtpStatus(server: $server, synced: $synced, offsetS: $offsetS)';
}


}

/// @nodoc
abstract mixin class _$NtpStatusCopyWith<$Res> implements $NtpStatusCopyWith<$Res> {
  factory _$NtpStatusCopyWith(_NtpStatus value, $Res Function(_NtpStatus) _then) = __$NtpStatusCopyWithImpl;
@override @useResult
$Res call({
 String server, bool synced, double offsetS
});




}
/// @nodoc
class __$NtpStatusCopyWithImpl<$Res>
    implements _$NtpStatusCopyWith<$Res> {
  __$NtpStatusCopyWithImpl(this._self, this._then);

  final _NtpStatus _self;
  final $Res Function(_NtpStatus) _then;

/// Create a copy of NtpStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? server = null,Object? synced = null,Object? offsetS = null,}) {
  return _then(_NtpStatus(
server: null == server ? _self.server : server // ignore: cast_nullable_to_non_nullable
as String,synced: null == synced ? _self.synced : synced // ignore: cast_nullable_to_non_nullable
as bool,offsetS: null == offsetS ? _self.offsetS : offsetS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$ChannelLatency {

 Nslc get nslc; double? get latencyS;
/// Create a copy of ChannelLatency
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelLatencyCopyWith<ChannelLatency> get copyWith => _$ChannelLatencyCopyWithImpl<ChannelLatency>(this as ChannelLatency, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelLatency;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelLatency&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.latencyS, _this.latencyS) || other.latencyS == _this.latencyS));
}


@override
int get hashCode {
  final _this = this as ChannelLatency;
  return Object.hash(runtimeType,_this.nslc,_this.latencyS);
}

@override
String toString() {
  final _this = this as ChannelLatency;
  return 'ChannelLatency(nslc: ${_this.nslc}, latencyS: ${_this.latencyS})';
}


}

/// @nodoc
abstract mixin class $ChannelLatencyCopyWith<$Res>  {
  factory $ChannelLatencyCopyWith(ChannelLatency value, $Res Function(ChannelLatency) _then) = _$ChannelLatencyCopyWithImpl;
@useResult
$Res call({
 Nslc nslc, double? latencyS
});


$NslcCopyWith<$Res> get nslc;

}
/// @nodoc
class _$ChannelLatencyCopyWithImpl<$Res>
    implements $ChannelLatencyCopyWith<$Res> {
  _$ChannelLatencyCopyWithImpl(this._self, this._then);

  final ChannelLatency _self;
  final $Res Function(ChannelLatency) _then;

/// Create a copy of ChannelLatency
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nslc = null,Object? latencyS = freezed,}) {
  return _then(ChannelLatency(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as Nslc,latencyS: freezed == latencyS ? _self.latencyS : latencyS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of ChannelLatency
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NslcCopyWith<$Res> get nslc {
  
  return $NslcCopyWith<$Res>(_self.nslc, (value) {
    return _then(_self.copyWith(nslc: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChannelLatency].
extension ChannelLatencyPatterns on ChannelLatency {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelLatency value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelLatency() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelLatency value)  $default,){
final _that = this;
switch (_that) {
case _ChannelLatency():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelLatency value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelLatency() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Nslc nslc,  double? latencyS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelLatency() when $default != null:
return $default(_that.nslc,_that.latencyS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Nslc nslc,  double? latencyS)  $default,) {final _that = this;
switch (_that) {
case _ChannelLatency():
return $default(_that.nslc,_that.latencyS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Nslc nslc,  double? latencyS)?  $default,) {final _that = this;
switch (_that) {
case _ChannelLatency() when $default != null:
return $default(_that.nslc,_that.latencyS);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelLatency implements ChannelLatency {
  const _ChannelLatency({required this.nslc, required this.latencyS});
  

@override final  Nslc nslc;
@override final  double? latencyS;

/// Create a copy of ChannelLatency
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelLatencyCopyWith<_ChannelLatency> get copyWith => __$ChannelLatencyCopyWithImpl<_ChannelLatency>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelLatency&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.latencyS, latencyS) || other.latencyS == latencyS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nslc,latencyS);
}

@override
String toString() {
    return 'ChannelLatency(nslc: $nslc, latencyS: $latencyS)';
}


}

/// @nodoc
abstract mixin class _$ChannelLatencyCopyWith<$Res> implements $ChannelLatencyCopyWith<$Res> {
  factory _$ChannelLatencyCopyWith(_ChannelLatency value, $Res Function(_ChannelLatency) _then) = __$ChannelLatencyCopyWithImpl;
@override @useResult
$Res call({
 Nslc nslc, double? latencyS
});


@override $NslcCopyWith<$Res> get nslc;

}
/// @nodoc
class __$ChannelLatencyCopyWithImpl<$Res>
    implements _$ChannelLatencyCopyWith<$Res> {
  __$ChannelLatencyCopyWithImpl(this._self, this._then);

  final _ChannelLatency _self;
  final $Res Function(_ChannelLatency) _then;

/// Create a copy of ChannelLatency
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nslc = null,Object? latencyS = freezed,}) {
  return _then(_ChannelLatency(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as Nslc,latencyS: freezed == latencyS ? _self.latencyS : latencyS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of ChannelLatency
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
mixin _$StationQcIssue {

 String get station; String get reason;
/// Create a copy of StationQcIssue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationQcIssueCopyWith<StationQcIssue> get copyWith => _$StationQcIssueCopyWithImpl<StationQcIssue>(this as StationQcIssue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StationQcIssue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StationQcIssue&&(identical(other.station, _this.station) || other.station == _this.station)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as StationQcIssue;
  return Object.hash(runtimeType,_this.station,_this.reason);
}

@override
String toString() {
  final _this = this as StationQcIssue;
  return 'StationQcIssue(station: ${_this.station}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $StationQcIssueCopyWith<$Res>  {
  factory $StationQcIssueCopyWith(StationQcIssue value, $Res Function(StationQcIssue) _then) = _$StationQcIssueCopyWithImpl;
@useResult
$Res call({
 String station, String reason
});




}
/// @nodoc
class _$StationQcIssueCopyWithImpl<$Res>
    implements $StationQcIssueCopyWith<$Res> {
  _$StationQcIssueCopyWithImpl(this._self, this._then);

  final StationQcIssue _self;
  final $Res Function(StationQcIssue) _then;

/// Create a copy of StationQcIssue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? station = null,Object? reason = null,}) {
  return _then(StationQcIssue(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StationQcIssue].
extension StationQcIssuePatterns on StationQcIssue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StationQcIssue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StationQcIssue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StationQcIssue value)  $default,){
final _that = this;
switch (_that) {
case _StationQcIssue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StationQcIssue value)?  $default,){
final _that = this;
switch (_that) {
case _StationQcIssue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String station,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StationQcIssue() when $default != null:
return $default(_that.station,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String station,  String reason)  $default,) {final _that = this;
switch (_that) {
case _StationQcIssue():
return $default(_that.station,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String station,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _StationQcIssue() when $default != null:
return $default(_that.station,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _StationQcIssue implements StationQcIssue {
  const _StationQcIssue({required this.station, required this.reason});
  

@override final  String station;
@override final  String reason;

/// Create a copy of StationQcIssue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationQcIssueCopyWith<_StationQcIssue> get copyWith => __$StationQcIssueCopyWithImpl<_StationQcIssue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StationQcIssue&&(identical(other.station, station) || other.station == station)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,station,reason);
}

@override
String toString() {
    return 'StationQcIssue(station: $station, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$StationQcIssueCopyWith<$Res> implements $StationQcIssueCopyWith<$Res> {
  factory _$StationQcIssueCopyWith(_StationQcIssue value, $Res Function(_StationQcIssue) _then) = __$StationQcIssueCopyWithImpl;
@override @useResult
$Res call({
 String station, String reason
});




}
/// @nodoc
class __$StationQcIssueCopyWithImpl<$Res>
    implements _$StationQcIssueCopyWith<$Res> {
  __$StationQcIssueCopyWithImpl(this._self, this._then);

  final _StationQcIssue _self;
  final $Res Function(_StationQcIssue) _then;

/// Create a copy of StationQcIssue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? station = null,Object? reason = null,}) {
  return _then(_StationQcIssue(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ChannelQcIssue {

 String get nslc; String get reason;
/// Create a copy of ChannelQcIssue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelQcIssueCopyWith<ChannelQcIssue> get copyWith => _$ChannelQcIssueCopyWithImpl<ChannelQcIssue>(this as ChannelQcIssue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelQcIssue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelQcIssue&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}


@override
int get hashCode {
  final _this = this as ChannelQcIssue;
  return Object.hash(runtimeType,_this.nslc,_this.reason);
}

@override
String toString() {
  final _this = this as ChannelQcIssue;
  return 'ChannelQcIssue(nslc: ${_this.nslc}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $ChannelQcIssueCopyWith<$Res>  {
  factory $ChannelQcIssueCopyWith(ChannelQcIssue value, $Res Function(ChannelQcIssue) _then) = _$ChannelQcIssueCopyWithImpl;
@useResult
$Res call({
 String nslc, String reason
});




}
/// @nodoc
class _$ChannelQcIssueCopyWithImpl<$Res>
    implements $ChannelQcIssueCopyWith<$Res> {
  _$ChannelQcIssueCopyWithImpl(this._self, this._then);

  final ChannelQcIssue _self;
  final $Res Function(ChannelQcIssue) _then;

/// Create a copy of ChannelQcIssue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nslc = null,Object? reason = null,}) {
  return _then(ChannelQcIssue(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelQcIssue].
extension ChannelQcIssuePatterns on ChannelQcIssue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelQcIssue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelQcIssue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelQcIssue value)  $default,){
final _that = this;
switch (_that) {
case _ChannelQcIssue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelQcIssue value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelQcIssue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nslc,  String reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelQcIssue() when $default != null:
return $default(_that.nslc,_that.reason);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nslc,  String reason)  $default,) {final _that = this;
switch (_that) {
case _ChannelQcIssue():
return $default(_that.nslc,_that.reason);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nslc,  String reason)?  $default,) {final _that = this;
switch (_that) {
case _ChannelQcIssue() when $default != null:
return $default(_that.nslc,_that.reason);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelQcIssue implements ChannelQcIssue {
  const _ChannelQcIssue({required this.nslc, required this.reason});
  

@override final  String nslc;
@override final  String reason;

/// Create a copy of ChannelQcIssue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelQcIssueCopyWith<_ChannelQcIssue> get copyWith => __$ChannelQcIssueCopyWithImpl<_ChannelQcIssue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelQcIssue&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.reason, reason) || other.reason == reason));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nslc,reason);
}

@override
String toString() {
    return 'ChannelQcIssue(nslc: $nslc, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$ChannelQcIssueCopyWith<$Res> implements $ChannelQcIssueCopyWith<$Res> {
  factory _$ChannelQcIssueCopyWith(_ChannelQcIssue value, $Res Function(_ChannelQcIssue) _then) = __$ChannelQcIssueCopyWithImpl;
@override @useResult
$Res call({
 String nslc, String reason
});




}
/// @nodoc
class __$ChannelQcIssueCopyWithImpl<$Res>
    implements _$ChannelQcIssueCopyWith<$Res> {
  __$ChannelQcIssueCopyWithImpl(this._self, this._then);

  final _ChannelQcIssue _self;
  final $Res Function(_ChannelQcIssue) _then;

/// Create a copy of ChannelQcIssue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nslc = null,Object? reason = null,}) {
  return _then(_ChannelQcIssue(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$Notice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Notice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Notice()';
}


}

/// @nodoc
class $NoticeCopyWith<$Res>  {
$NoticeCopyWith(Notice _, $Res Function(Notice) __);
}


/// Adds pattern-matching-related methods to [Notice].
extension NoticePatterns on Notice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( StatusNotice value)?  status,TResult Function( SourcesNotice value)?  sources,TResult Function( StationsNotice value)?  stations,TResult Function( DataChangedNotice value)?  dataChanged,TResult Function( CoverageChangedNotice value)?  coverageChanged,TResult Function( StatsNotice value)?  stats,TResult Function( ProblemNotice value)?  problem,TResult Function( EventNotice value)?  event,TResult Function( CatalogNotice value)?  catalog,TResult Function( SavedEventsNotice value)?  savedEvents,TResult Function( MonitorNotice value)?  monitor,TResult Function( AutoEventsNotice value)?  autoEvents,TResult Function( MonitorAlertNotice value)?  monitorAlert,TResult Function( MonitorScanNotice value)?  monitorScan,TResult Function( MonitorPicksNotice value)?  monitorPicks,TResult Function( MonitorCirclesNotice value)?  monitorCircles,TResult Function( MseedLoadedNotice value)?  mseedLoaded,TResult Function( HistoryNotice value)?  history,TResult Function( StationQcNotice value)?  stationQc,TResult Function( IntensityProgressNotice value)?  intensityProgress,TResult Function( ConfigNotice value)?  config,TResult Function( ResponsesNotice value)?  responses,TResult Function( ReviewNotice value)?  review,TResult Function( UnknownNotice value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case StatusNotice() when status != null:
return status(_that);case SourcesNotice() when sources != null:
return sources(_that);case StationsNotice() when stations != null:
return stations(_that);case DataChangedNotice() when dataChanged != null:
return dataChanged(_that);case CoverageChangedNotice() when coverageChanged != null:
return coverageChanged(_that);case StatsNotice() when stats != null:
return stats(_that);case ProblemNotice() when problem != null:
return problem(_that);case EventNotice() when event != null:
return event(_that);case CatalogNotice() when catalog != null:
return catalog(_that);case SavedEventsNotice() when savedEvents != null:
return savedEvents(_that);case MonitorNotice() when monitor != null:
return monitor(_that);case AutoEventsNotice() when autoEvents != null:
return autoEvents(_that);case MonitorAlertNotice() when monitorAlert != null:
return monitorAlert(_that);case MonitorScanNotice() when monitorScan != null:
return monitorScan(_that);case MonitorPicksNotice() when monitorPicks != null:
return monitorPicks(_that);case MonitorCirclesNotice() when monitorCircles != null:
return monitorCircles(_that);case MseedLoadedNotice() when mseedLoaded != null:
return mseedLoaded(_that);case HistoryNotice() when history != null:
return history(_that);case StationQcNotice() when stationQc != null:
return stationQc(_that);case IntensityProgressNotice() when intensityProgress != null:
return intensityProgress(_that);case ConfigNotice() when config != null:
return config(_that);case ResponsesNotice() when responses != null:
return responses(_that);case ReviewNotice() when review != null:
return review(_that);case UnknownNotice() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( StatusNotice value)  status,required TResult Function( SourcesNotice value)  sources,required TResult Function( StationsNotice value)  stations,required TResult Function( DataChangedNotice value)  dataChanged,required TResult Function( CoverageChangedNotice value)  coverageChanged,required TResult Function( StatsNotice value)  stats,required TResult Function( ProblemNotice value)  problem,required TResult Function( EventNotice value)  event,required TResult Function( CatalogNotice value)  catalog,required TResult Function( SavedEventsNotice value)  savedEvents,required TResult Function( MonitorNotice value)  monitor,required TResult Function( AutoEventsNotice value)  autoEvents,required TResult Function( MonitorAlertNotice value)  monitorAlert,required TResult Function( MonitorScanNotice value)  monitorScan,required TResult Function( MonitorPicksNotice value)  monitorPicks,required TResult Function( MonitorCirclesNotice value)  monitorCircles,required TResult Function( MseedLoadedNotice value)  mseedLoaded,required TResult Function( HistoryNotice value)  history,required TResult Function( StationQcNotice value)  stationQc,required TResult Function( IntensityProgressNotice value)  intensityProgress,required TResult Function( ConfigNotice value)  config,required TResult Function( ResponsesNotice value)  responses,required TResult Function( ReviewNotice value)  review,required TResult Function( UnknownNotice value)  unknown,}){
final _that = this;
switch (_that) {
case StatusNotice():
return status(_that);case SourcesNotice():
return sources(_that);case StationsNotice():
return stations(_that);case DataChangedNotice():
return dataChanged(_that);case CoverageChangedNotice():
return coverageChanged(_that);case StatsNotice():
return stats(_that);case ProblemNotice():
return problem(_that);case EventNotice():
return event(_that);case CatalogNotice():
return catalog(_that);case SavedEventsNotice():
return savedEvents(_that);case MonitorNotice():
return monitor(_that);case AutoEventsNotice():
return autoEvents(_that);case MonitorAlertNotice():
return monitorAlert(_that);case MonitorScanNotice():
return monitorScan(_that);case MonitorPicksNotice():
return monitorPicks(_that);case MonitorCirclesNotice():
return monitorCircles(_that);case MseedLoadedNotice():
return mseedLoaded(_that);case HistoryNotice():
return history(_that);case StationQcNotice():
return stationQc(_that);case IntensityProgressNotice():
return intensityProgress(_that);case ConfigNotice():
return config(_that);case ResponsesNotice():
return responses(_that);case ReviewNotice():
return review(_that);case UnknownNotice():
return unknown(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( StatusNotice value)?  status,TResult? Function( SourcesNotice value)?  sources,TResult? Function( StationsNotice value)?  stations,TResult? Function( DataChangedNotice value)?  dataChanged,TResult? Function( CoverageChangedNotice value)?  coverageChanged,TResult? Function( StatsNotice value)?  stats,TResult? Function( ProblemNotice value)?  problem,TResult? Function( EventNotice value)?  event,TResult? Function( CatalogNotice value)?  catalog,TResult? Function( SavedEventsNotice value)?  savedEvents,TResult? Function( MonitorNotice value)?  monitor,TResult? Function( AutoEventsNotice value)?  autoEvents,TResult? Function( MonitorAlertNotice value)?  monitorAlert,TResult? Function( MonitorScanNotice value)?  monitorScan,TResult? Function( MonitorPicksNotice value)?  monitorPicks,TResult? Function( MonitorCirclesNotice value)?  monitorCircles,TResult? Function( MseedLoadedNotice value)?  mseedLoaded,TResult? Function( HistoryNotice value)?  history,TResult? Function( StationQcNotice value)?  stationQc,TResult? Function( IntensityProgressNotice value)?  intensityProgress,TResult? Function( ConfigNotice value)?  config,TResult? Function( ResponsesNotice value)?  responses,TResult? Function( ReviewNotice value)?  review,TResult? Function( UnknownNotice value)?  unknown,}){
final _that = this;
switch (_that) {
case StatusNotice() when status != null:
return status(_that);case SourcesNotice() when sources != null:
return sources(_that);case StationsNotice() when stations != null:
return stations(_that);case DataChangedNotice() when dataChanged != null:
return dataChanged(_that);case CoverageChangedNotice() when coverageChanged != null:
return coverageChanged(_that);case StatsNotice() when stats != null:
return stats(_that);case ProblemNotice() when problem != null:
return problem(_that);case EventNotice() when event != null:
return event(_that);case CatalogNotice() when catalog != null:
return catalog(_that);case SavedEventsNotice() when savedEvents != null:
return savedEvents(_that);case MonitorNotice() when monitor != null:
return monitor(_that);case AutoEventsNotice() when autoEvents != null:
return autoEvents(_that);case MonitorAlertNotice() when monitorAlert != null:
return monitorAlert(_that);case MonitorScanNotice() when monitorScan != null:
return monitorScan(_that);case MonitorPicksNotice() when monitorPicks != null:
return monitorPicks(_that);case MonitorCirclesNotice() when monitorCircles != null:
return monitorCircles(_that);case MseedLoadedNotice() when mseedLoaded != null:
return mseedLoaded(_that);case HistoryNotice() when history != null:
return history(_that);case StationQcNotice() when stationQc != null:
return stationQc(_that);case IntensityProgressNotice() when intensityProgress != null:
return intensityProgress(_that);case ConfigNotice() when config != null:
return config(_that);case ResponsesNotice() when responses != null:
return responses(_that);case ReviewNotice() when review != null:
return review(_that);case UnknownNotice() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String source,  LinkPhase phase,  String detail)?  status,TResult Function( List<SourceStatusView> sources)?  sources,TResult Function( List<Station> stations)?  stations,TResult Function( List<Nslc> nslcs,  int version)?  dataChanged,TResult Function()?  coverageChanged,TResult Function( double packetsPerS,  double? medianLatencyS,  double? now,  NtpStatus ntp,  List<ChannelLatency> latency)?  stats,TResult Function( String message)?  problem,TResult Function( EventView event)?  event,TResult Function( CatalogView catalog)?  catalog,TResult Function( SavedEventsView savedEvents)?  savedEvents,TResult Function( MonitorView monitor)?  monitor,TResult Function( List<AutoEventItem> items)?  autoEvents,TResult Function( AutoEventItem event)?  monitorAlert,TResult Function( MonitorScanView? scan)?  monitorScan,TResult Function( List<MonitorPickItem> picks)?  monitorPicks,TResult Function( MonitorCirclesView? circles)?  monitorCircles,TResult Function( MseedLoadedView mseed)?  mseedLoaded,TResult Function( HistoryView history)?  history,TResult Function( List<StationQcIssue> issues,  List<ChannelQcIssue> channels)?  stationQc,TResult Function( int id,  int done,  int total)?  intensityProgress,TResult Function( ConfigView config)?  config,TResult Function( ResponseInventorySummary summary,  int revision)?  responses,TResult Function( ReviewRef? event)?  review,TResult Function( String type)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case StatusNotice() when status != null:
return status(_that.source,_that.phase,_that.detail);case SourcesNotice() when sources != null:
return sources(_that.sources);case StationsNotice() when stations != null:
return stations(_that.stations);case DataChangedNotice() when dataChanged != null:
return dataChanged(_that.nslcs,_that.version);case CoverageChangedNotice() when coverageChanged != null:
return coverageChanged();case StatsNotice() when stats != null:
return stats(_that.packetsPerS,_that.medianLatencyS,_that.now,_that.ntp,_that.latency);case ProblemNotice() when problem != null:
return problem(_that.message);case EventNotice() when event != null:
return event(_that.event);case CatalogNotice() when catalog != null:
return catalog(_that.catalog);case SavedEventsNotice() when savedEvents != null:
return savedEvents(_that.savedEvents);case MonitorNotice() when monitor != null:
return monitor(_that.monitor);case AutoEventsNotice() when autoEvents != null:
return autoEvents(_that.items);case MonitorAlertNotice() when monitorAlert != null:
return monitorAlert(_that.event);case MonitorScanNotice() when monitorScan != null:
return monitorScan(_that.scan);case MonitorPicksNotice() when monitorPicks != null:
return monitorPicks(_that.picks);case MonitorCirclesNotice() when monitorCircles != null:
return monitorCircles(_that.circles);case MseedLoadedNotice() when mseedLoaded != null:
return mseedLoaded(_that.mseed);case HistoryNotice() when history != null:
return history(_that.history);case StationQcNotice() when stationQc != null:
return stationQc(_that.issues,_that.channels);case IntensityProgressNotice() when intensityProgress != null:
return intensityProgress(_that.id,_that.done,_that.total);case ConfigNotice() when config != null:
return config(_that.config);case ResponsesNotice() when responses != null:
return responses(_that.summary,_that.revision);case ReviewNotice() when review != null:
return review(_that.event);case UnknownNotice() when unknown != null:
return unknown(_that.type);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String source,  LinkPhase phase,  String detail)  status,required TResult Function( List<SourceStatusView> sources)  sources,required TResult Function( List<Station> stations)  stations,required TResult Function( List<Nslc> nslcs,  int version)  dataChanged,required TResult Function()  coverageChanged,required TResult Function( double packetsPerS,  double? medianLatencyS,  double? now,  NtpStatus ntp,  List<ChannelLatency> latency)  stats,required TResult Function( String message)  problem,required TResult Function( EventView event)  event,required TResult Function( CatalogView catalog)  catalog,required TResult Function( SavedEventsView savedEvents)  savedEvents,required TResult Function( MonitorView monitor)  monitor,required TResult Function( List<AutoEventItem> items)  autoEvents,required TResult Function( AutoEventItem event)  monitorAlert,required TResult Function( MonitorScanView? scan)  monitorScan,required TResult Function( List<MonitorPickItem> picks)  monitorPicks,required TResult Function( MonitorCirclesView? circles)  monitorCircles,required TResult Function( MseedLoadedView mseed)  mseedLoaded,required TResult Function( HistoryView history)  history,required TResult Function( List<StationQcIssue> issues,  List<ChannelQcIssue> channels)  stationQc,required TResult Function( int id,  int done,  int total)  intensityProgress,required TResult Function( ConfigView config)  config,required TResult Function( ResponseInventorySummary summary,  int revision)  responses,required TResult Function( ReviewRef? event)  review,required TResult Function( String type)  unknown,}) {final _that = this;
switch (_that) {
case StatusNotice():
return status(_that.source,_that.phase,_that.detail);case SourcesNotice():
return sources(_that.sources);case StationsNotice():
return stations(_that.stations);case DataChangedNotice():
return dataChanged(_that.nslcs,_that.version);case CoverageChangedNotice():
return coverageChanged();case StatsNotice():
return stats(_that.packetsPerS,_that.medianLatencyS,_that.now,_that.ntp,_that.latency);case ProblemNotice():
return problem(_that.message);case EventNotice():
return event(_that.event);case CatalogNotice():
return catalog(_that.catalog);case SavedEventsNotice():
return savedEvents(_that.savedEvents);case MonitorNotice():
return monitor(_that.monitor);case AutoEventsNotice():
return autoEvents(_that.items);case MonitorAlertNotice():
return monitorAlert(_that.event);case MonitorScanNotice():
return monitorScan(_that.scan);case MonitorPicksNotice():
return monitorPicks(_that.picks);case MonitorCirclesNotice():
return monitorCircles(_that.circles);case MseedLoadedNotice():
return mseedLoaded(_that.mseed);case HistoryNotice():
return history(_that.history);case StationQcNotice():
return stationQc(_that.issues,_that.channels);case IntensityProgressNotice():
return intensityProgress(_that.id,_that.done,_that.total);case ConfigNotice():
return config(_that.config);case ResponsesNotice():
return responses(_that.summary,_that.revision);case ReviewNotice():
return review(_that.event);case UnknownNotice():
return unknown(_that.type);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String source,  LinkPhase phase,  String detail)?  status,TResult? Function( List<SourceStatusView> sources)?  sources,TResult? Function( List<Station> stations)?  stations,TResult? Function( List<Nslc> nslcs,  int version)?  dataChanged,TResult? Function()?  coverageChanged,TResult? Function( double packetsPerS,  double? medianLatencyS,  double? now,  NtpStatus ntp,  List<ChannelLatency> latency)?  stats,TResult? Function( String message)?  problem,TResult? Function( EventView event)?  event,TResult? Function( CatalogView catalog)?  catalog,TResult? Function( SavedEventsView savedEvents)?  savedEvents,TResult? Function( MonitorView monitor)?  monitor,TResult? Function( List<AutoEventItem> items)?  autoEvents,TResult? Function( AutoEventItem event)?  monitorAlert,TResult? Function( MonitorScanView? scan)?  monitorScan,TResult? Function( List<MonitorPickItem> picks)?  monitorPicks,TResult? Function( MonitorCirclesView? circles)?  monitorCircles,TResult? Function( MseedLoadedView mseed)?  mseedLoaded,TResult? Function( HistoryView history)?  history,TResult? Function( List<StationQcIssue> issues,  List<ChannelQcIssue> channels)?  stationQc,TResult? Function( int id,  int done,  int total)?  intensityProgress,TResult? Function( ConfigView config)?  config,TResult? Function( ResponseInventorySummary summary,  int revision)?  responses,TResult? Function( ReviewRef? event)?  review,TResult? Function( String type)?  unknown,}) {final _that = this;
switch (_that) {
case StatusNotice() when status != null:
return status(_that.source,_that.phase,_that.detail);case SourcesNotice() when sources != null:
return sources(_that.sources);case StationsNotice() when stations != null:
return stations(_that.stations);case DataChangedNotice() when dataChanged != null:
return dataChanged(_that.nslcs,_that.version);case CoverageChangedNotice() when coverageChanged != null:
return coverageChanged();case StatsNotice() when stats != null:
return stats(_that.packetsPerS,_that.medianLatencyS,_that.now,_that.ntp,_that.latency);case ProblemNotice() when problem != null:
return problem(_that.message);case EventNotice() when event != null:
return event(_that.event);case CatalogNotice() when catalog != null:
return catalog(_that.catalog);case SavedEventsNotice() when savedEvents != null:
return savedEvents(_that.savedEvents);case MonitorNotice() when monitor != null:
return monitor(_that.monitor);case AutoEventsNotice() when autoEvents != null:
return autoEvents(_that.items);case MonitorAlertNotice() when monitorAlert != null:
return monitorAlert(_that.event);case MonitorScanNotice() when monitorScan != null:
return monitorScan(_that.scan);case MonitorPicksNotice() when monitorPicks != null:
return monitorPicks(_that.picks);case MonitorCirclesNotice() when monitorCircles != null:
return monitorCircles(_that.circles);case MseedLoadedNotice() when mseedLoaded != null:
return mseedLoaded(_that.mseed);case HistoryNotice() when history != null:
return history(_that.history);case StationQcNotice() when stationQc != null:
return stationQc(_that.issues,_that.channels);case IntensityProgressNotice() when intensityProgress != null:
return intensityProgress(_that.id,_that.done,_that.total);case ConfigNotice() when config != null:
return config(_that.config);case ResponsesNotice() when responses != null:
return responses(_that.summary,_that.revision);case ReviewNotice() when review != null:
return review(_that.event);case UnknownNotice() when unknown != null:
return unknown(_that.type);case _:
  return null;

}
}

}

/// @nodoc


class StatusNotice implements Notice {
  const StatusNotice({required this.source, required this.phase, required this.detail});
  

 final  String source;
 final  LinkPhase phase;
 final  String detail;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatusNoticeCopyWith<StatusNotice> get copyWith => _$StatusNoticeCopyWithImpl<StatusNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatusNotice&&(identical(other.source, source) || other.source == source)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,phase,detail);
}

@override
String toString() {
    return 'Notice.status(source: $source, phase: $phase, detail: $detail)';
}


}

/// @nodoc
abstract mixin class $StatusNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $StatusNoticeCopyWith(StatusNotice value, $Res Function(StatusNotice) _then) = _$StatusNoticeCopyWithImpl;
@useResult
$Res call({
 String source, LinkPhase phase, String detail
});




}
/// @nodoc
class _$StatusNoticeCopyWithImpl<$Res>
    implements $StatusNoticeCopyWith<$Res> {
  _$StatusNoticeCopyWithImpl(this._self, this._then);

  final StatusNotice _self;
  final $Res Function(StatusNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? phase = null,Object? detail = null,}) {
  return _then(StatusNotice(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LinkPhase,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SourcesNotice implements Notice {
  const SourcesNotice(this.sources);
  

 final  List<SourceStatusView> sources;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourcesNoticeCopyWith<SourcesNotice> get copyWith => _$SourcesNoticeCopyWithImpl<SourcesNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SourcesNotice&&const DeepCollectionEquality().equals(other.sources, sources));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(sources));
}

@override
String toString() {
    return 'Notice.sources(sources: $sources)';
}


}

/// @nodoc
abstract mixin class $SourcesNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $SourcesNoticeCopyWith(SourcesNotice value, $Res Function(SourcesNotice) _then) = _$SourcesNoticeCopyWithImpl;
@useResult
$Res call({
 List<SourceStatusView> sources
});




}
/// @nodoc
class _$SourcesNoticeCopyWithImpl<$Res>
    implements $SourcesNoticeCopyWith<$Res> {
  _$SourcesNoticeCopyWithImpl(this._self, this._then);

  final SourcesNotice _self;
  final $Res Function(SourcesNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sources = null,}) {
  return _then(SourcesNotice(
null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<SourceStatusView>,
  ));
}


}

/// @nodoc


class StationsNotice implements Notice {
  const StationsNotice(this.stations);
  

 final  List<Station> stations;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationsNoticeCopyWith<StationsNotice> get copyWith => _$StationsNoticeCopyWithImpl<StationsNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StationsNotice&&const DeepCollectionEquality().equals(other.stations, stations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(stations));
}

@override
String toString() {
    return 'Notice.stations(stations: $stations)';
}


}

/// @nodoc
abstract mixin class $StationsNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $StationsNoticeCopyWith(StationsNotice value, $Res Function(StationsNotice) _then) = _$StationsNoticeCopyWithImpl;
@useResult
$Res call({
 List<Station> stations
});




}
/// @nodoc
class _$StationsNoticeCopyWithImpl<$Res>
    implements $StationsNoticeCopyWith<$Res> {
  _$StationsNoticeCopyWithImpl(this._self, this._then);

  final StationsNotice _self;
  final $Res Function(StationsNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stations = null,}) {
  return _then(StationsNotice(
null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<Station>,
  ));
}


}

/// @nodoc


class DataChangedNotice implements Notice {
  const DataChangedNotice({required this.nslcs, required this.version});
  

 final  List<Nslc> nslcs;
 final  int version;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataChangedNoticeCopyWith<DataChangedNotice> get copyWith => _$DataChangedNoticeCopyWithImpl<DataChangedNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DataChangedNotice&&const DeepCollectionEquality().equals(other.nslcs, nslcs)&&(identical(other.version, version) || other.version == version));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(nslcs),version);
}

@override
String toString() {
    return 'Notice.dataChanged(nslcs: $nslcs, version: $version)';
}


}

/// @nodoc
abstract mixin class $DataChangedNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $DataChangedNoticeCopyWith(DataChangedNotice value, $Res Function(DataChangedNotice) _then) = _$DataChangedNoticeCopyWithImpl;
@useResult
$Res call({
 List<Nslc> nslcs, int version
});




}
/// @nodoc
class _$DataChangedNoticeCopyWithImpl<$Res>
    implements $DataChangedNoticeCopyWith<$Res> {
  _$DataChangedNoticeCopyWithImpl(this._self, this._then);

  final DataChangedNotice _self;
  final $Res Function(DataChangedNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? nslcs = null,Object? version = null,}) {
  return _then(DataChangedNotice(
nslcs: null == nslcs ? _self.nslcs : nslcs // ignore: cast_nullable_to_non_nullable
as List<Nslc>,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class CoverageChangedNotice implements Notice {
  const CoverageChangedNotice();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CoverageChangedNotice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Notice.coverageChanged()';
}


}




/// @nodoc


class StatsNotice implements Notice {
  const StatsNotice({required this.packetsPerS, required this.medianLatencyS, required this.now, required this.ntp, required this.latency});
  

 final  double packetsPerS;
 final  double? medianLatencyS;
 final  double? now;
 final  NtpStatus ntp;
 final  List<ChannelLatency> latency;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StatsNoticeCopyWith<StatsNotice> get copyWith => _$StatsNoticeCopyWithImpl<StatsNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StatsNotice&&(identical(other.packetsPerS, packetsPerS) || other.packetsPerS == packetsPerS)&&(identical(other.medianLatencyS, medianLatencyS) || other.medianLatencyS == medianLatencyS)&&(identical(other.now, now) || other.now == now)&&(identical(other.ntp, ntp) || other.ntp == ntp)&&const DeepCollectionEquality().equals(other.latency, latency));
}


@override
int get hashCode {
    return Object.hash(runtimeType,packetsPerS,medianLatencyS,now,ntp,const DeepCollectionEquality().hash(latency));
}

@override
String toString() {
    return 'Notice.stats(packetsPerS: $packetsPerS, medianLatencyS: $medianLatencyS, now: $now, ntp: $ntp, latency: $latency)';
}


}

/// @nodoc
abstract mixin class $StatsNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $StatsNoticeCopyWith(StatsNotice value, $Res Function(StatsNotice) _then) = _$StatsNoticeCopyWithImpl;
@useResult
$Res call({
 double packetsPerS, double? medianLatencyS, double? now, NtpStatus ntp, List<ChannelLatency> latency
});


$NtpStatusCopyWith<$Res> get ntp;

}
/// @nodoc
class _$StatsNoticeCopyWithImpl<$Res>
    implements $StatsNoticeCopyWith<$Res> {
  _$StatsNoticeCopyWithImpl(this._self, this._then);

  final StatsNotice _self;
  final $Res Function(StatsNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? packetsPerS = null,Object? medianLatencyS = freezed,Object? now = freezed,Object? ntp = null,Object? latency = null,}) {
  return _then(StatsNotice(
packetsPerS: null == packetsPerS ? _self.packetsPerS : packetsPerS // ignore: cast_nullable_to_non_nullable
as double,medianLatencyS: freezed == medianLatencyS ? _self.medianLatencyS : medianLatencyS // ignore: cast_nullable_to_non_nullable
as double?,now: freezed == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as double?,ntp: null == ntp ? _self.ntp : ntp // ignore: cast_nullable_to_non_nullable
as NtpStatus,latency: null == latency ? _self.latency : latency // ignore: cast_nullable_to_non_nullable
as List<ChannelLatency>,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NtpStatusCopyWith<$Res> get ntp {
  
  return $NtpStatusCopyWith<$Res>(_self.ntp, (value) {
    return _then(_self.copyWith(ntp: value));
  });
}
}

/// @nodoc


class ProblemNotice implements Notice {
  const ProblemNotice(this.message);
  

 final  String message;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProblemNoticeCopyWith<ProblemNotice> get copyWith => _$ProblemNoticeCopyWithImpl<ProblemNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProblemNotice&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'Notice.problem(message: $message)';
}


}

/// @nodoc
abstract mixin class $ProblemNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $ProblemNoticeCopyWith(ProblemNotice value, $Res Function(ProblemNotice) _then) = _$ProblemNoticeCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ProblemNoticeCopyWithImpl<$Res>
    implements $ProblemNoticeCopyWith<$Res> {
  _$ProblemNoticeCopyWithImpl(this._self, this._then);

  final ProblemNotice _self;
  final $Res Function(ProblemNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ProblemNotice(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EventNotice implements Notice {
  const EventNotice(this.event);
  

 final  EventView event;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventNoticeCopyWith<EventNotice> get copyWith => _$EventNoticeCopyWithImpl<EventNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EventNotice&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode {
    return Object.hash(runtimeType,event);
}

@override
String toString() {
    return 'Notice.event(event: $event)';
}


}

/// @nodoc
abstract mixin class $EventNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $EventNoticeCopyWith(EventNotice value, $Res Function(EventNotice) _then) = _$EventNoticeCopyWithImpl;
@useResult
$Res call({
 EventView event
});


$EventViewCopyWith<$Res> get event;

}
/// @nodoc
class _$EventNoticeCopyWithImpl<$Res>
    implements $EventNoticeCopyWith<$Res> {
  _$EventNoticeCopyWithImpl(this._self, this._then);

  final EventNotice _self;
  final $Res Function(EventNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? event = null,}) {
  return _then(EventNotice(
null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as EventView,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventViewCopyWith<$Res> get event {
  
  return $EventViewCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}

/// @nodoc


class CatalogNotice implements Notice {
  const CatalogNotice(this.catalog);
  

 final  CatalogView catalog;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogNoticeCopyWith<CatalogNotice> get copyWith => _$CatalogNoticeCopyWithImpl<CatalogNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogNotice&&(identical(other.catalog, catalog) || other.catalog == catalog));
}


@override
int get hashCode {
    return Object.hash(runtimeType,catalog);
}

@override
String toString() {
    return 'Notice.catalog(catalog: $catalog)';
}


}

/// @nodoc
abstract mixin class $CatalogNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $CatalogNoticeCopyWith(CatalogNotice value, $Res Function(CatalogNotice) _then) = _$CatalogNoticeCopyWithImpl;
@useResult
$Res call({
 CatalogView catalog
});


$CatalogViewCopyWith<$Res> get catalog;

}
/// @nodoc
class _$CatalogNoticeCopyWithImpl<$Res>
    implements $CatalogNoticeCopyWith<$Res> {
  _$CatalogNoticeCopyWithImpl(this._self, this._then);

  final CatalogNotice _self;
  final $Res Function(CatalogNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? catalog = null,}) {
  return _then(CatalogNotice(
null == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as CatalogView,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogViewCopyWith<$Res> get catalog {
  
  return $CatalogViewCopyWith<$Res>(_self.catalog, (value) {
    return _then(_self.copyWith(catalog: value));
  });
}
}

/// @nodoc


class SavedEventsNotice implements Notice {
  const SavedEventsNotice(this.savedEvents);
  

 final  SavedEventsView savedEvents;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedEventsNoticeCopyWith<SavedEventsNotice> get copyWith => _$SavedEventsNoticeCopyWithImpl<SavedEventsNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedEventsNotice&&(identical(other.savedEvents, savedEvents) || other.savedEvents == savedEvents));
}


@override
int get hashCode {
    return Object.hash(runtimeType,savedEvents);
}

@override
String toString() {
    return 'Notice.savedEvents(savedEvents: $savedEvents)';
}


}

/// @nodoc
abstract mixin class $SavedEventsNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $SavedEventsNoticeCopyWith(SavedEventsNotice value, $Res Function(SavedEventsNotice) _then) = _$SavedEventsNoticeCopyWithImpl;
@useResult
$Res call({
 SavedEventsView savedEvents
});


$SavedEventsViewCopyWith<$Res> get savedEvents;

}
/// @nodoc
class _$SavedEventsNoticeCopyWithImpl<$Res>
    implements $SavedEventsNoticeCopyWith<$Res> {
  _$SavedEventsNoticeCopyWithImpl(this._self, this._then);

  final SavedEventsNotice _self;
  final $Res Function(SavedEventsNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? savedEvents = null,}) {
  return _then(SavedEventsNotice(
null == savedEvents ? _self.savedEvents : savedEvents // ignore: cast_nullable_to_non_nullable
as SavedEventsView,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SavedEventsViewCopyWith<$Res> get savedEvents {
  
  return $SavedEventsViewCopyWith<$Res>(_self.savedEvents, (value) {
    return _then(_self.copyWith(savedEvents: value));
  });
}
}

/// @nodoc


class MonitorNotice implements Notice {
  const MonitorNotice(this.monitor);
  

 final  MonitorView monitor;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorNoticeCopyWith<MonitorNotice> get copyWith => _$MonitorNoticeCopyWithImpl<MonitorNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorNotice&&(identical(other.monitor, monitor) || other.monitor == monitor));
}


@override
int get hashCode {
    return Object.hash(runtimeType,monitor);
}

@override
String toString() {
    return 'Notice.monitor(monitor: $monitor)';
}


}

/// @nodoc
abstract mixin class $MonitorNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $MonitorNoticeCopyWith(MonitorNotice value, $Res Function(MonitorNotice) _then) = _$MonitorNoticeCopyWithImpl;
@useResult
$Res call({
 MonitorView monitor
});


$MonitorViewCopyWith<$Res> get monitor;

}
/// @nodoc
class _$MonitorNoticeCopyWithImpl<$Res>
    implements $MonitorNoticeCopyWith<$Res> {
  _$MonitorNoticeCopyWithImpl(this._self, this._then);

  final MonitorNotice _self;
  final $Res Function(MonitorNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? monitor = null,}) {
  return _then(MonitorNotice(
null == monitor ? _self.monitor : monitor // ignore: cast_nullable_to_non_nullable
as MonitorView,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorViewCopyWith<$Res> get monitor {
  
  return $MonitorViewCopyWith<$Res>(_self.monitor, (value) {
    return _then(_self.copyWith(monitor: value));
  });
}
}

/// @nodoc


class AutoEventsNotice implements Notice {
  const AutoEventsNotice(this.items);
  

 final  List<AutoEventItem> items;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoEventsNoticeCopyWith<AutoEventsNotice> get copyWith => _$AutoEventsNoticeCopyWithImpl<AutoEventsNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoEventsNotice&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(items));
}

@override
String toString() {
    return 'Notice.autoEvents(items: $items)';
}


}

/// @nodoc
abstract mixin class $AutoEventsNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $AutoEventsNoticeCopyWith(AutoEventsNotice value, $Res Function(AutoEventsNotice) _then) = _$AutoEventsNoticeCopyWithImpl;
@useResult
$Res call({
 List<AutoEventItem> items
});




}
/// @nodoc
class _$AutoEventsNoticeCopyWithImpl<$Res>
    implements $AutoEventsNoticeCopyWith<$Res> {
  _$AutoEventsNoticeCopyWithImpl(this._self, this._then);

  final AutoEventsNotice _self;
  final $Res Function(AutoEventsNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(AutoEventsNotice(
null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<AutoEventItem>,
  ));
}


}

/// @nodoc


class MonitorAlertNotice implements Notice {
  const MonitorAlertNotice(this.event);
  

 final  AutoEventItem event;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorAlertNoticeCopyWith<MonitorAlertNotice> get copyWith => _$MonitorAlertNoticeCopyWithImpl<MonitorAlertNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorAlertNotice&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode {
    return Object.hash(runtimeType,event);
}

@override
String toString() {
    return 'Notice.monitorAlert(event: $event)';
}


}

/// @nodoc
abstract mixin class $MonitorAlertNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $MonitorAlertNoticeCopyWith(MonitorAlertNotice value, $Res Function(MonitorAlertNotice) _then) = _$MonitorAlertNoticeCopyWithImpl;
@useResult
$Res call({
 AutoEventItem event
});


$AutoEventItemCopyWith<$Res> get event;

}
/// @nodoc
class _$MonitorAlertNoticeCopyWithImpl<$Res>
    implements $MonitorAlertNoticeCopyWith<$Res> {
  _$MonitorAlertNoticeCopyWithImpl(this._self, this._then);

  final MonitorAlertNotice _self;
  final $Res Function(MonitorAlertNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? event = null,}) {
  return _then(MonitorAlertNotice(
null == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as AutoEventItem,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoEventItemCopyWith<$Res> get event {
  
  return $AutoEventItemCopyWith<$Res>(_self.event, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}

/// @nodoc


class MonitorScanNotice implements Notice {
  const MonitorScanNotice(this.scan);
  

 final  MonitorScanView? scan;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorScanNoticeCopyWith<MonitorScanNotice> get copyWith => _$MonitorScanNoticeCopyWithImpl<MonitorScanNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorScanNotice&&(identical(other.scan, scan) || other.scan == scan));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scan);
}

@override
String toString() {
    return 'Notice.monitorScan(scan: $scan)';
}


}

/// @nodoc
abstract mixin class $MonitorScanNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $MonitorScanNoticeCopyWith(MonitorScanNotice value, $Res Function(MonitorScanNotice) _then) = _$MonitorScanNoticeCopyWithImpl;
@useResult
$Res call({
 MonitorScanView? scan
});


$MonitorScanViewCopyWith<$Res>? get scan;

}
/// @nodoc
class _$MonitorScanNoticeCopyWithImpl<$Res>
    implements $MonitorScanNoticeCopyWith<$Res> {
  _$MonitorScanNoticeCopyWithImpl(this._self, this._then);

  final MonitorScanNotice _self;
  final $Res Function(MonitorScanNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scan = freezed,}) {
  return _then(MonitorScanNotice(
freezed == scan ? _self.scan : scan // ignore: cast_nullable_to_non_nullable
as MonitorScanView?,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorScanViewCopyWith<$Res>? get scan {
    if (_self.scan == null) {
    return null;
  }

  return $MonitorScanViewCopyWith<$Res>(_self.scan!, (value) {
    return _then(_self.copyWith(scan: value));
  });
}
}

/// @nodoc


class MonitorPicksNotice implements Notice {
  const MonitorPicksNotice(this.picks);
  

 final  List<MonitorPickItem> picks;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorPicksNoticeCopyWith<MonitorPicksNotice> get copyWith => _$MonitorPicksNoticeCopyWithImpl<MonitorPicksNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorPicksNotice&&const DeepCollectionEquality().equals(other.picks, picks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(picks));
}

@override
String toString() {
    return 'Notice.monitorPicks(picks: $picks)';
}


}

/// @nodoc
abstract mixin class $MonitorPicksNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $MonitorPicksNoticeCopyWith(MonitorPicksNotice value, $Res Function(MonitorPicksNotice) _then) = _$MonitorPicksNoticeCopyWithImpl;
@useResult
$Res call({
 List<MonitorPickItem> picks
});




}
/// @nodoc
class _$MonitorPicksNoticeCopyWithImpl<$Res>
    implements $MonitorPicksNoticeCopyWith<$Res> {
  _$MonitorPicksNoticeCopyWithImpl(this._self, this._then);

  final MonitorPicksNotice _self;
  final $Res Function(MonitorPicksNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? picks = null,}) {
  return _then(MonitorPicksNotice(
null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as List<MonitorPickItem>,
  ));
}


}

/// @nodoc


class MonitorCirclesNotice implements Notice {
  const MonitorCirclesNotice(this.circles);
  

 final  MonitorCirclesView? circles;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorCirclesNoticeCopyWith<MonitorCirclesNotice> get copyWith => _$MonitorCirclesNoticeCopyWithImpl<MonitorCirclesNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorCirclesNotice&&(identical(other.circles, circles) || other.circles == circles));
}


@override
int get hashCode {
    return Object.hash(runtimeType,circles);
}

@override
String toString() {
    return 'Notice.monitorCircles(circles: $circles)';
}


}

/// @nodoc
abstract mixin class $MonitorCirclesNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $MonitorCirclesNoticeCopyWith(MonitorCirclesNotice value, $Res Function(MonitorCirclesNotice) _then) = _$MonitorCirclesNoticeCopyWithImpl;
@useResult
$Res call({
 MonitorCirclesView? circles
});


$MonitorCirclesViewCopyWith<$Res>? get circles;

}
/// @nodoc
class _$MonitorCirclesNoticeCopyWithImpl<$Res>
    implements $MonitorCirclesNoticeCopyWith<$Res> {
  _$MonitorCirclesNoticeCopyWithImpl(this._self, this._then);

  final MonitorCirclesNotice _self;
  final $Res Function(MonitorCirclesNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? circles = freezed,}) {
  return _then(MonitorCirclesNotice(
freezed == circles ? _self.circles : circles // ignore: cast_nullable_to_non_nullable
as MonitorCirclesView?,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorCirclesViewCopyWith<$Res>? get circles {
    if (_self.circles == null) {
    return null;
  }

  return $MonitorCirclesViewCopyWith<$Res>(_self.circles!, (value) {
    return _then(_self.copyWith(circles: value));
  });
}
}

/// @nodoc


class MseedLoadedNotice implements Notice {
  const MseedLoadedNotice(this.mseed);
  

 final  MseedLoadedView mseed;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MseedLoadedNoticeCopyWith<MseedLoadedNotice> get copyWith => _$MseedLoadedNoticeCopyWithImpl<MseedLoadedNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MseedLoadedNotice&&(identical(other.mseed, mseed) || other.mseed == mseed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mseed);
}

@override
String toString() {
    return 'Notice.mseedLoaded(mseed: $mseed)';
}


}

/// @nodoc
abstract mixin class $MseedLoadedNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $MseedLoadedNoticeCopyWith(MseedLoadedNotice value, $Res Function(MseedLoadedNotice) _then) = _$MseedLoadedNoticeCopyWithImpl;
@useResult
$Res call({
 MseedLoadedView mseed
});


$MseedLoadedViewCopyWith<$Res> get mseed;

}
/// @nodoc
class _$MseedLoadedNoticeCopyWithImpl<$Res>
    implements $MseedLoadedNoticeCopyWith<$Res> {
  _$MseedLoadedNoticeCopyWithImpl(this._self, this._then);

  final MseedLoadedNotice _self;
  final $Res Function(MseedLoadedNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? mseed = null,}) {
  return _then(MseedLoadedNotice(
null == mseed ? _self.mseed : mseed // ignore: cast_nullable_to_non_nullable
as MseedLoadedView,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MseedLoadedViewCopyWith<$Res> get mseed {
  
  return $MseedLoadedViewCopyWith<$Res>(_self.mseed, (value) {
    return _then(_self.copyWith(mseed: value));
  });
}
}

/// @nodoc


class HistoryNotice implements Notice {
  const HistoryNotice(this.history);
  

 final  HistoryView history;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryNoticeCopyWith<HistoryNotice> get copyWith => _$HistoryNoticeCopyWithImpl<HistoryNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryNotice&&(identical(other.history, history) || other.history == history));
}


@override
int get hashCode {
    return Object.hash(runtimeType,history);
}

@override
String toString() {
    return 'Notice.history(history: $history)';
}


}

/// @nodoc
abstract mixin class $HistoryNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $HistoryNoticeCopyWith(HistoryNotice value, $Res Function(HistoryNotice) _then) = _$HistoryNoticeCopyWithImpl;
@useResult
$Res call({
 HistoryView history
});


$HistoryViewCopyWith<$Res> get history;

}
/// @nodoc
class _$HistoryNoticeCopyWithImpl<$Res>
    implements $HistoryNoticeCopyWith<$Res> {
  _$HistoryNoticeCopyWithImpl(this._self, this._then);

  final HistoryNotice _self;
  final $Res Function(HistoryNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? history = null,}) {
  return _then(HistoryNotice(
null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as HistoryView,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryViewCopyWith<$Res> get history {
  
  return $HistoryViewCopyWith<$Res>(_self.history, (value) {
    return _then(_self.copyWith(history: value));
  });
}
}

/// @nodoc


class StationQcNotice implements Notice {
  const StationQcNotice({required this.issues, required this.channels});
  

 final  List<StationQcIssue> issues;
 final  List<ChannelQcIssue> channels;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationQcNoticeCopyWith<StationQcNotice> get copyWith => _$StationQcNoticeCopyWithImpl<StationQcNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is StationQcNotice&&const DeepCollectionEquality().equals(other.issues, issues)&&const DeepCollectionEquality().equals(other.channels, channels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(issues),const DeepCollectionEquality().hash(channels));
}

@override
String toString() {
    return 'Notice.stationQc(issues: $issues, channels: $channels)';
}


}

/// @nodoc
abstract mixin class $StationQcNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $StationQcNoticeCopyWith(StationQcNotice value, $Res Function(StationQcNotice) _then) = _$StationQcNoticeCopyWithImpl;
@useResult
$Res call({
 List<StationQcIssue> issues, List<ChannelQcIssue> channels
});




}
/// @nodoc
class _$StationQcNoticeCopyWithImpl<$Res>
    implements $StationQcNoticeCopyWith<$Res> {
  _$StationQcNoticeCopyWithImpl(this._self, this._then);

  final StationQcNotice _self;
  final $Res Function(StationQcNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? issues = null,Object? channels = null,}) {
  return _then(StationQcNotice(
issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as List<StationQcIssue>,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<ChannelQcIssue>,
  ));
}


}

/// @nodoc


class IntensityProgressNotice implements Notice {
  const IntensityProgressNotice({required this.id, required this.done, required this.total});
  

 final  int id;
 final  int done;
 final  int total;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntensityProgressNoticeCopyWith<IntensityProgressNotice> get copyWith => _$IntensityProgressNoticeCopyWithImpl<IntensityProgressNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is IntensityProgressNotice&&(identical(other.id, id) || other.id == id)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,done,total);
}

@override
String toString() {
    return 'Notice.intensityProgress(id: $id, done: $done, total: $total)';
}


}

/// @nodoc
abstract mixin class $IntensityProgressNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $IntensityProgressNoticeCopyWith(IntensityProgressNotice value, $Res Function(IntensityProgressNotice) _then) = _$IntensityProgressNoticeCopyWithImpl;
@useResult
$Res call({
 int id, int done, int total
});




}
/// @nodoc
class _$IntensityProgressNoticeCopyWithImpl<$Res>
    implements $IntensityProgressNoticeCopyWith<$Res> {
  _$IntensityProgressNoticeCopyWithImpl(this._self, this._then);

  final IntensityProgressNotice _self;
  final $Res Function(IntensityProgressNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? done = null,Object? total = null,}) {
  return _then(IntensityProgressNotice(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ConfigNotice implements Notice {
  const ConfigNotice(this.config);
  

 final  ConfigView config;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigNoticeCopyWith<ConfigNotice> get copyWith => _$ConfigNoticeCopyWithImpl<ConfigNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigNotice&&(identical(other.config, config) || other.config == config));
}


@override
int get hashCode {
    return Object.hash(runtimeType,config);
}

@override
String toString() {
    return 'Notice.config(config: $config)';
}


}

/// @nodoc
abstract mixin class $ConfigNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $ConfigNoticeCopyWith(ConfigNotice value, $Res Function(ConfigNotice) _then) = _$ConfigNoticeCopyWithImpl;
@useResult
$Res call({
 ConfigView config
});


$ConfigViewCopyWith<$Res> get config;

}
/// @nodoc
class _$ConfigNoticeCopyWithImpl<$Res>
    implements $ConfigNoticeCopyWith<$Res> {
  _$ConfigNoticeCopyWithImpl(this._self, this._then);

  final ConfigNotice _self;
  final $Res Function(ConfigNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? config = null,}) {
  return _then(ConfigNotice(
null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ConfigView,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfigViewCopyWith<$Res> get config {
  
  return $ConfigViewCopyWith<$Res>(_self.config, (value) {
    return _then(_self.copyWith(config: value));
  });
}
}

/// @nodoc


class ResponsesNotice implements Notice {
  const ResponsesNotice({required this.summary, required this.revision});
  

 final  ResponseInventorySummary summary;
 final  int revision;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponsesNoticeCopyWith<ResponsesNotice> get copyWith => _$ResponsesNoticeCopyWithImpl<ResponsesNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponsesNotice&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,revision);
}

@override
String toString() {
    return 'Notice.responses(summary: $summary, revision: $revision)';
}


}

/// @nodoc
abstract mixin class $ResponsesNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $ResponsesNoticeCopyWith(ResponsesNotice value, $Res Function(ResponsesNotice) _then) = _$ResponsesNoticeCopyWithImpl;
@useResult
$Res call({
 ResponseInventorySummary summary, int revision
});


$ResponseInventorySummaryCopyWith<$Res> get summary;

}
/// @nodoc
class _$ResponsesNoticeCopyWithImpl<$Res>
    implements $ResponsesNoticeCopyWith<$Res> {
  _$ResponsesNoticeCopyWithImpl(this._self, this._then);

  final ResponsesNotice _self;
  final $Res Function(ResponsesNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? revision = null,}) {
  return _then(ResponsesNotice(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ResponseInventorySummary,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseInventorySummaryCopyWith<$Res> get summary {
  
  return $ResponseInventorySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

/// @nodoc


class ReviewNotice implements Notice {
  const ReviewNotice(this.event);
  

 final  ReviewRef? event;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewNoticeCopyWith<ReviewNotice> get copyWith => _$ReviewNoticeCopyWithImpl<ReviewNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewNotice&&(identical(other.event, event) || other.event == event));
}


@override
int get hashCode {
    return Object.hash(runtimeType,event);
}

@override
String toString() {
    return 'Notice.review(event: $event)';
}


}

/// @nodoc
abstract mixin class $ReviewNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $ReviewNoticeCopyWith(ReviewNotice value, $Res Function(ReviewNotice) _then) = _$ReviewNoticeCopyWithImpl;
@useResult
$Res call({
 ReviewRef? event
});


$ReviewRefCopyWith<$Res>? get event;

}
/// @nodoc
class _$ReviewNoticeCopyWithImpl<$Res>
    implements $ReviewNoticeCopyWith<$Res> {
  _$ReviewNoticeCopyWithImpl(this._self, this._then);

  final ReviewNotice _self;
  final $Res Function(ReviewNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? event = freezed,}) {
  return _then(ReviewNotice(
freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as ReviewRef?,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ReviewRefCopyWith<$Res>? get event {
    if (_self.event == null) {
    return null;
  }

  return $ReviewRefCopyWith<$Res>(_self.event!, (value) {
    return _then(_self.copyWith(event: value));
  });
}
}

/// @nodoc


class UnknownNotice implements Notice {
  const UnknownNotice(this.type);
  

 final  String type;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UnknownNoticeCopyWith<UnknownNotice> get copyWith => _$UnknownNoticeCopyWithImpl<UnknownNotice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UnknownNotice&&(identical(other.type, type) || other.type == type));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type);
}

@override
String toString() {
    return 'Notice.unknown(type: $type)';
}


}

/// @nodoc
abstract mixin class $UnknownNoticeCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $UnknownNoticeCopyWith(UnknownNotice value, $Res Function(UnknownNotice) _then) = _$UnknownNoticeCopyWithImpl;
@useResult
$Res call({
 String type
});




}
/// @nodoc
class _$UnknownNoticeCopyWithImpl<$Res>
    implements $UnknownNoticeCopyWith<$Res> {
  _$UnknownNoticeCopyWithImpl(this._self, this._then);

  final UnknownNotice _self;
  final $Res Function(UnknownNotice) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? type = null,}) {
  return _then(UnknownNotice(
null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
