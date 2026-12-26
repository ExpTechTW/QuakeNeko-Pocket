// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'session_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LinkStatus {

 String get source; LinkPhase get phase; String get detail;
/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LinkStatusCopyWith<LinkStatus> get copyWith => _$LinkStatusCopyWithImpl<LinkStatus>(this as LinkStatus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LinkStatus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LinkStatus&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.detail, _this.detail) || other.detail == _this.detail));
}


@override
int get hashCode {
  final _this = this as LinkStatus;
  return Object.hash(runtimeType,_this.source,_this.phase,_this.detail);
}

@override
String toString() {
  final _this = this as LinkStatus;
  return 'LinkStatus(source: ${_this.source}, phase: ${_this.phase}, detail: ${_this.detail})';
}


}

/// @nodoc
abstract mixin class $LinkStatusCopyWith<$Res>  {
  factory $LinkStatusCopyWith(LinkStatus value, $Res Function(LinkStatus) _then) = _$LinkStatusCopyWithImpl;
@useResult
$Res call({
 String source, LinkPhase phase, String detail
});




}
/// @nodoc
class _$LinkStatusCopyWithImpl<$Res>
    implements $LinkStatusCopyWith<$Res> {
  _$LinkStatusCopyWithImpl(this._self, this._then);

  final LinkStatus _self;
  final $Res Function(LinkStatus) _then;

/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? source = null,Object? phase = null,Object? detail = null,}) {
  return _then(LinkStatus(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LinkPhase,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [LinkStatus].
extension LinkStatusPatterns on LinkStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LinkStatus value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LinkStatus() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LinkStatus value)  $default,){
final _that = this;
switch (_that) {
case _LinkStatus():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LinkStatus value)?  $default,){
final _that = this;
switch (_that) {
case _LinkStatus() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String source,  LinkPhase phase,  String detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LinkStatus() when $default != null:
return $default(_that.source,_that.phase,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String source,  LinkPhase phase,  String detail)  $default,) {final _that = this;
switch (_that) {
case _LinkStatus():
return $default(_that.source,_that.phase,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String source,  LinkPhase phase,  String detail)?  $default,) {final _that = this;
switch (_that) {
case _LinkStatus() when $default != null:
return $default(_that.source,_that.phase,_that.detail);case _:
  return null;

}
}

}

/// @nodoc


class _LinkStatus implements LinkStatus {
  const _LinkStatus({this.source = '', this.phase = LinkPhase.starting, this.detail = ''});
  

@override@JsonKey() final  String source;
@override@JsonKey() final  LinkPhase phase;
@override@JsonKey() final  String detail;

/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LinkStatusCopyWith<_LinkStatus> get copyWith => __$LinkStatusCopyWithImpl<_LinkStatus>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LinkStatus&&(identical(other.source, source) || other.source == source)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,source,phase,detail);
}

@override
String toString() {
    return 'LinkStatus(source: $source, phase: $phase, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$LinkStatusCopyWith<$Res> implements $LinkStatusCopyWith<$Res> {
  factory _$LinkStatusCopyWith(_LinkStatus value, $Res Function(_LinkStatus) _then) = __$LinkStatusCopyWithImpl;
@override @useResult
$Res call({
 String source, LinkPhase phase, String detail
});




}
/// @nodoc
class __$LinkStatusCopyWithImpl<$Res>
    implements _$LinkStatusCopyWith<$Res> {
  __$LinkStatusCopyWithImpl(this._self, this._then);

  final _LinkStatus _self;
  final $Res Function(_LinkStatus) _then;

/// Create a copy of LinkStatus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? source = null,Object? phase = null,Object? detail = null,}) {
  return _then(_LinkStatus(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LinkPhase,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$EngineStats {

 double get packetsPerS; double? get medianLatencyS; double? get now; NtpStatus get ntp; Duration get arrivedAt;
/// Create a copy of EngineStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineStatsCopyWith<EngineStats> get copyWith => _$EngineStatsCopyWithImpl<EngineStats>(this as EngineStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EngineStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineStats&&(identical(other.packetsPerS, _this.packetsPerS) || other.packetsPerS == _this.packetsPerS)&&(identical(other.medianLatencyS, _this.medianLatencyS) || other.medianLatencyS == _this.medianLatencyS)&&(identical(other.now, _this.now) || other.now == _this.now)&&(identical(other.ntp, _this.ntp) || other.ntp == _this.ntp)&&(identical(other.arrivedAt, _this.arrivedAt) || other.arrivedAt == _this.arrivedAt));
}


@override
int get hashCode {
  final _this = this as EngineStats;
  return Object.hash(runtimeType,_this.packetsPerS,_this.medianLatencyS,_this.now,_this.ntp,_this.arrivedAt);
}

@override
String toString() {
  final _this = this as EngineStats;
  return 'EngineStats(packetsPerS: ${_this.packetsPerS}, medianLatencyS: ${_this.medianLatencyS}, now: ${_this.now}, ntp: ${_this.ntp}, arrivedAt: ${_this.arrivedAt})';
}


}

/// @nodoc
abstract mixin class $EngineStatsCopyWith<$Res>  {
  factory $EngineStatsCopyWith(EngineStats value, $Res Function(EngineStats) _then) = _$EngineStatsCopyWithImpl;
@useResult
$Res call({
 double packetsPerS, double? medianLatencyS, double? now, NtpStatus ntp, Duration arrivedAt
});


$NtpStatusCopyWith<$Res> get ntp;

}
/// @nodoc
class _$EngineStatsCopyWithImpl<$Res>
    implements $EngineStatsCopyWith<$Res> {
  _$EngineStatsCopyWithImpl(this._self, this._then);

  final EngineStats _self;
  final $Res Function(EngineStats) _then;

/// Create a copy of EngineStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? packetsPerS = null,Object? medianLatencyS = freezed,Object? now = freezed,Object? ntp = null,Object? arrivedAt = null,}) {
  return _then(EngineStats(
packetsPerS: null == packetsPerS ? _self.packetsPerS : packetsPerS // ignore: cast_nullable_to_non_nullable
as double,medianLatencyS: freezed == medianLatencyS ? _self.medianLatencyS : medianLatencyS // ignore: cast_nullable_to_non_nullable
as double?,now: freezed == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as double?,ntp: null == ntp ? _self.ntp : ntp // ignore: cast_nullable_to_non_nullable
as NtpStatus,arrivedAt: null == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}
/// Create a copy of EngineStats
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NtpStatusCopyWith<$Res> get ntp {
  
  return $NtpStatusCopyWith<$Res>(_self.ntp, (value) {
    return _then(_self.copyWith(ntp: value));
  });
}
}


/// Adds pattern-matching-related methods to [EngineStats].
extension EngineStatsPatterns on EngineStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngineStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngineStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngineStats value)  $default,){
final _that = this;
switch (_that) {
case _EngineStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngineStats value)?  $default,){
final _that = this;
switch (_that) {
case _EngineStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double packetsPerS,  double? medianLatencyS,  double? now,  NtpStatus ntp,  Duration arrivedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngineStats() when $default != null:
return $default(_that.packetsPerS,_that.medianLatencyS,_that.now,_that.ntp,_that.arrivedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double packetsPerS,  double? medianLatencyS,  double? now,  NtpStatus ntp,  Duration arrivedAt)  $default,) {final _that = this;
switch (_that) {
case _EngineStats():
return $default(_that.packetsPerS,_that.medianLatencyS,_that.now,_that.ntp,_that.arrivedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double packetsPerS,  double? medianLatencyS,  double? now,  NtpStatus ntp,  Duration arrivedAt)?  $default,) {final _that = this;
switch (_that) {
case _EngineStats() when $default != null:
return $default(_that.packetsPerS,_that.medianLatencyS,_that.now,_that.ntp,_that.arrivedAt);case _:
  return null;

}
}

}

/// @nodoc


class _EngineStats implements EngineStats {
  const _EngineStats({this.packetsPerS = 0, this.medianLatencyS, this.now, this.ntp = const NtpStatus(), this.arrivedAt = Duration.zero});
  

@override@JsonKey() final  double packetsPerS;
@override final  double? medianLatencyS;
@override final  double? now;
@override@JsonKey() final  NtpStatus ntp;
@override@JsonKey() final  Duration arrivedAt;

/// Create a copy of EngineStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngineStatsCopyWith<_EngineStats> get copyWith => __$EngineStatsCopyWithImpl<_EngineStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngineStats&&(identical(other.packetsPerS, packetsPerS) || other.packetsPerS == packetsPerS)&&(identical(other.medianLatencyS, medianLatencyS) || other.medianLatencyS == medianLatencyS)&&(identical(other.now, now) || other.now == now)&&(identical(other.ntp, ntp) || other.ntp == ntp)&&(identical(other.arrivedAt, arrivedAt) || other.arrivedAt == arrivedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,packetsPerS,medianLatencyS,now,ntp,arrivedAt);
}

@override
String toString() {
    return 'EngineStats(packetsPerS: $packetsPerS, medianLatencyS: $medianLatencyS, now: $now, ntp: $ntp, arrivedAt: $arrivedAt)';
}


}

/// @nodoc
abstract mixin class _$EngineStatsCopyWith<$Res> implements $EngineStatsCopyWith<$Res> {
  factory _$EngineStatsCopyWith(_EngineStats value, $Res Function(_EngineStats) _then) = __$EngineStatsCopyWithImpl;
@override @useResult
$Res call({
 double packetsPerS, double? medianLatencyS, double? now, NtpStatus ntp, Duration arrivedAt
});


@override $NtpStatusCopyWith<$Res> get ntp;

}
/// @nodoc
class __$EngineStatsCopyWithImpl<$Res>
    implements _$EngineStatsCopyWith<$Res> {
  __$EngineStatsCopyWithImpl(this._self, this._then);

  final _EngineStats _self;
  final $Res Function(_EngineStats) _then;

/// Create a copy of EngineStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? packetsPerS = null,Object? medianLatencyS = freezed,Object? now = freezed,Object? ntp = null,Object? arrivedAt = null,}) {
  return _then(_EngineStats(
packetsPerS: null == packetsPerS ? _self.packetsPerS : packetsPerS // ignore: cast_nullable_to_non_nullable
as double,medianLatencyS: freezed == medianLatencyS ? _self.medianLatencyS : medianLatencyS // ignore: cast_nullable_to_non_nullable
as double?,now: freezed == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as double?,ntp: null == ntp ? _self.ntp : ntp // ignore: cast_nullable_to_non_nullable
as NtpStatus,arrivedAt: null == arrivedAt ? _self.arrivedAt : arrivedAt // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

/// Create a copy of EngineStats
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
mixin _$ProblemLog {

 List<String> get messages; int get count;
/// Create a copy of ProblemLog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProblemLogCopyWith<ProblemLog> get copyWith => _$ProblemLogCopyWithImpl<ProblemLog>(this as ProblemLog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProblemLog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProblemLog&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&(identical(other.count, _this.count) || other.count == _this.count));
}


@override
int get hashCode {
  final _this = this as ProblemLog;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.messages),_this.count);
}

@override
String toString() {
  final _this = this as ProblemLog;
  return 'ProblemLog(messages: ${_this.messages}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $ProblemLogCopyWith<$Res>  {
  factory $ProblemLogCopyWith(ProblemLog value, $Res Function(ProblemLog) _then) = _$ProblemLogCopyWithImpl;
@useResult
$Res call({
 List<String> messages, int count
});




}
/// @nodoc
class _$ProblemLogCopyWithImpl<$Res>
    implements $ProblemLogCopyWith<$Res> {
  _$ProblemLogCopyWithImpl(this._self, this._then);

  final ProblemLog _self;
  final $Res Function(ProblemLog) _then;

/// Create a copy of ProblemLog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? messages = null,Object? count = null,}) {
  return _then(ProblemLog(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ProblemLog].
extension ProblemLogPatterns on ProblemLog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProblemLog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProblemLog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProblemLog value)  $default,){
final _that = this;
switch (_that) {
case _ProblemLog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProblemLog value)?  $default,){
final _that = this;
switch (_that) {
case _ProblemLog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> messages,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProblemLog() when $default != null:
return $default(_that.messages,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> messages,  int count)  $default,) {final _that = this;
switch (_that) {
case _ProblemLog():
return $default(_that.messages,_that.count);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> messages,  int count)?  $default,) {final _that = this;
switch (_that) {
case _ProblemLog() when $default != null:
return $default(_that.messages,_that.count);case _:
  return null;

}
}

}

/// @nodoc


class _ProblemLog implements ProblemLog {
  const _ProblemLog({this.messages = const <String>[], this.count = 0});
  

@override@JsonKey() final  List<String> messages;
@override@JsonKey() final  int count;

/// Create a copy of ProblemLog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProblemLogCopyWith<_ProblemLog> get copyWith => __$ProblemLogCopyWithImpl<_ProblemLog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProblemLog&&const DeepCollectionEquality().equals(other.messages, messages)&&(identical(other.count, count) || other.count == count));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(messages),count);
}

@override
String toString() {
    return 'ProblemLog(messages: $messages, count: $count)';
}


}

/// @nodoc
abstract mixin class _$ProblemLogCopyWith<$Res> implements $ProblemLogCopyWith<$Res> {
  factory _$ProblemLogCopyWith(_ProblemLog value, $Res Function(_ProblemLog) _then) = __$ProblemLogCopyWithImpl;
@override @useResult
$Res call({
 List<String> messages, int count
});




}
/// @nodoc
class __$ProblemLogCopyWithImpl<$Res>
    implements _$ProblemLogCopyWith<$Res> {
  __$ProblemLogCopyWithImpl(this._self, this._then);

  final _ProblemLog _self;
  final $Res Function(_ProblemLog) _then;

/// Create a copy of ProblemLog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? messages = null,Object? count = null,}) {
  return _then(_ProblemLog(
messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<String>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$QcFlags {

 Map<String, String> get stations; Map<String, String> get channels;
/// Create a copy of QcFlags
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QcFlagsCopyWith<QcFlags> get copyWith => _$QcFlagsCopyWithImpl<QcFlags>(this as QcFlags, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as QcFlags;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QcFlags&&const DeepCollectionEquality().equals(other.stations, _this.stations)&&const DeepCollectionEquality().equals(other.channels, _this.channels));
}


@override
int get hashCode {
  final _this = this as QcFlags;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.stations),const DeepCollectionEquality().hash(_this.channels));
}

@override
String toString() {
  final _this = this as QcFlags;
  return 'QcFlags(stations: ${_this.stations}, channels: ${_this.channels})';
}


}

/// @nodoc
abstract mixin class $QcFlagsCopyWith<$Res>  {
  factory $QcFlagsCopyWith(QcFlags value, $Res Function(QcFlags) _then) = _$QcFlagsCopyWithImpl;
@useResult
$Res call({
 Map<String, String> stations, Map<String, String> channels
});




}
/// @nodoc
class _$QcFlagsCopyWithImpl<$Res>
    implements $QcFlagsCopyWith<$Res> {
  _$QcFlagsCopyWithImpl(this._self, this._then);

  final QcFlags _self;
  final $Res Function(QcFlags) _then;

/// Create a copy of QcFlags
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stations = null,Object? channels = null,}) {
  return _then(QcFlags(
stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as Map<String, String>,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [QcFlags].
extension QcFlagsPatterns on QcFlags {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QcFlags value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QcFlags() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QcFlags value)  $default,){
final _that = this;
switch (_that) {
case _QcFlags():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QcFlags value)?  $default,){
final _that = this;
switch (_that) {
case _QcFlags() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Map<String, String> stations,  Map<String, String> channels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QcFlags() when $default != null:
return $default(_that.stations,_that.channels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Map<String, String> stations,  Map<String, String> channels)  $default,) {final _that = this;
switch (_that) {
case _QcFlags():
return $default(_that.stations,_that.channels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Map<String, String> stations,  Map<String, String> channels)?  $default,) {final _that = this;
switch (_that) {
case _QcFlags() when $default != null:
return $default(_that.stations,_that.channels);case _:
  return null;

}
}

}

/// @nodoc


class _QcFlags implements QcFlags {
  const _QcFlags({this.stations = const <String, String>{}, this.channels = const <String, String>{}});
  

@override@JsonKey() final  Map<String, String> stations;
@override@JsonKey() final  Map<String, String> channels;

/// Create a copy of QcFlags
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QcFlagsCopyWith<_QcFlags> get copyWith => __$QcFlagsCopyWithImpl<_QcFlags>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QcFlags&&const DeepCollectionEquality().equals(other.stations, stations)&&const DeepCollectionEquality().equals(other.channels, channels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(stations),const DeepCollectionEquality().hash(channels));
}

@override
String toString() {
    return 'QcFlags(stations: $stations, channels: $channels)';
}


}

/// @nodoc
abstract mixin class _$QcFlagsCopyWith<$Res> implements $QcFlagsCopyWith<$Res> {
  factory _$QcFlagsCopyWith(_QcFlags value, $Res Function(_QcFlags) _then) = __$QcFlagsCopyWithImpl;
@override @useResult
$Res call({
 Map<String, String> stations, Map<String, String> channels
});




}
/// @nodoc
class __$QcFlagsCopyWithImpl<$Res>
    implements _$QcFlagsCopyWith<$Res> {
  __$QcFlagsCopyWithImpl(this._self, this._then);

  final _QcFlags _self;
  final $Res Function(_QcFlags) _then;

/// Create a copy of QcFlags
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stations = null,Object? channels = null,}) {
  return _then(_QcFlags(
stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as Map<String, String>,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

/// @nodoc
mixin _$IntensityProgress {

 int get id; int get done; int get total;
/// Create a copy of IntensityProgress
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntensityProgressCopyWith<IntensityProgress> get copyWith => _$IntensityProgressCopyWithImpl<IntensityProgress>(this as IntensityProgress, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IntensityProgress;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntensityProgress&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.total, _this.total) || other.total == _this.total));
}


@override
int get hashCode {
  final _this = this as IntensityProgress;
  return Object.hash(runtimeType,_this.id,_this.done,_this.total);
}

@override
String toString() {
  final _this = this as IntensityProgress;
  return 'IntensityProgress(id: ${_this.id}, done: ${_this.done}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $IntensityProgressCopyWith<$Res>  {
  factory $IntensityProgressCopyWith(IntensityProgress value, $Res Function(IntensityProgress) _then) = _$IntensityProgressCopyWithImpl;
@useResult
$Res call({
 int id, int done, int total
});




}
/// @nodoc
class _$IntensityProgressCopyWithImpl<$Res>
    implements $IntensityProgressCopyWith<$Res> {
  _$IntensityProgressCopyWithImpl(this._self, this._then);

  final IntensityProgress _self;
  final $Res Function(IntensityProgress) _then;

/// Create a copy of IntensityProgress
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? done = null,Object? total = null,}) {
  return _then(IntensityProgress(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [IntensityProgress].
extension IntensityProgressPatterns on IntensityProgress {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntensityProgress value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntensityProgress() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntensityProgress value)  $default,){
final _that = this;
switch (_that) {
case _IntensityProgress():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntensityProgress value)?  $default,){
final _that = this;
switch (_that) {
case _IntensityProgress() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int done,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntensityProgress() when $default != null:
return $default(_that.id,_that.done,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int done,  int total)  $default,) {final _that = this;
switch (_that) {
case _IntensityProgress():
return $default(_that.id,_that.done,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int done,  int total)?  $default,) {final _that = this;
switch (_that) {
case _IntensityProgress() when $default != null:
return $default(_that.id,_that.done,_that.total);case _:
  return null;

}
}

}

/// @nodoc


class _IntensityProgress implements IntensityProgress {
  const _IntensityProgress({required this.id, required this.done, required this.total});
  

@override final  int id;
@override final  int done;
@override final  int total;

/// Create a copy of IntensityProgress
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntensityProgressCopyWith<_IntensityProgress> get copyWith => __$IntensityProgressCopyWithImpl<_IntensityProgress>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntensityProgress&&(identical(other.id, id) || other.id == id)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,done,total);
}

@override
String toString() {
    return 'IntensityProgress(id: $id, done: $done, total: $total)';
}


}

/// @nodoc
abstract mixin class _$IntensityProgressCopyWith<$Res> implements $IntensityProgressCopyWith<$Res> {
  factory _$IntensityProgressCopyWith(_IntensityProgress value, $Res Function(_IntensityProgress) _then) = __$IntensityProgressCopyWithImpl;
@override @useResult
$Res call({
 int id, int done, int total
});




}
/// @nodoc
class __$IntensityProgressCopyWithImpl<$Res>
    implements _$IntensityProgressCopyWith<$Res> {
  __$IntensityProgressCopyWithImpl(this._self, this._then);

  final _IntensityProgress _self;
  final $Res Function(_IntensityProgress) _then;

/// Create a copy of IntensityProgress
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? done = null,Object? total = null,}) {
  return _then(_IntensityProgress(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SessionState {

 LinkStatus get status; EngineStats get stats; Set<String>? get liveChannels; List<Station> get stations; List<SourceStatusView> get sources; ProblemLog get problems; QcFlags get qc; CatalogView? get catalog; SavedEventsView? get savedEvents; MonitorView? get monitor; List<AutoEventItem> get autoEvents; MonitorScanView? get monitorScan; List<MonitorPickItem> get monitorPicks; MonitorCirclesView? get monitorCircles; EventView? get event; ProgressView? get jobProgress; MseedLoadedView? get mseed; HistoryView? get history; IntensityProgress? get intensityProgress; String get version;
/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SessionStateCopyWith<SessionState> get copyWith => _$SessionStateCopyWithImpl<SessionState>(this as SessionState, _$identity);





@override
String toString() {
  final _this = this as SessionState;
  return 'SessionState(status: ${_this.status}, stats: ${_this.stats}, liveChannels: ${_this.liveChannels}, stations: ${_this.stations}, sources: ${_this.sources}, problems: ${_this.problems}, qc: ${_this.qc}, catalog: ${_this.catalog}, savedEvents: ${_this.savedEvents}, monitor: ${_this.monitor}, autoEvents: ${_this.autoEvents}, monitorScan: ${_this.monitorScan}, monitorPicks: ${_this.monitorPicks}, monitorCircles: ${_this.monitorCircles}, event: ${_this.event}, jobProgress: ${_this.jobProgress}, mseed: ${_this.mseed}, history: ${_this.history}, intensityProgress: ${_this.intensityProgress}, version: ${_this.version})';
}


}

/// @nodoc
abstract mixin class $SessionStateCopyWith<$Res>  {
  factory $SessionStateCopyWith(SessionState value, $Res Function(SessionState) _then) = _$SessionStateCopyWithImpl;
@useResult
$Res call({
 LinkStatus status, EngineStats stats, Set<String>? liveChannels, List<Station> stations, List<SourceStatusView> sources, ProblemLog problems, QcFlags qc, CatalogView? catalog, SavedEventsView? savedEvents, MonitorView? monitor, List<AutoEventItem> autoEvents, MonitorScanView? monitorScan, List<MonitorPickItem> monitorPicks, MonitorCirclesView? monitorCircles, EventView? event, ProgressView? jobProgress, MseedLoadedView? mseed, HistoryView? history, IntensityProgress? intensityProgress, String version
});


$LinkStatusCopyWith<$Res> get status;$EngineStatsCopyWith<$Res> get stats;$ProblemLogCopyWith<$Res> get problems;$QcFlagsCopyWith<$Res> get qc;$CatalogViewCopyWith<$Res>? get catalog;$SavedEventsViewCopyWith<$Res>? get savedEvents;$MonitorViewCopyWith<$Res>? get monitor;$MonitorScanViewCopyWith<$Res>? get monitorScan;$MonitorCirclesViewCopyWith<$Res>? get monitorCircles;$EventViewCopyWith<$Res>? get event;$ProgressViewCopyWith<$Res>? get jobProgress;$MseedLoadedViewCopyWith<$Res>? get mseed;$HistoryViewCopyWith<$Res>? get history;$IntensityProgressCopyWith<$Res>? get intensityProgress;

}
/// @nodoc
class _$SessionStateCopyWithImpl<$Res>
    implements $SessionStateCopyWith<$Res> {
  _$SessionStateCopyWithImpl(this._self, this._then);

  final SessionState _self;
  final $Res Function(SessionState) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? stats = null,Object? liveChannels = freezed,Object? stations = null,Object? sources = null,Object? problems = null,Object? qc = null,Object? catalog = freezed,Object? savedEvents = freezed,Object? monitor = freezed,Object? autoEvents = null,Object? monitorScan = freezed,Object? monitorPicks = null,Object? monitorCircles = freezed,Object? event = freezed,Object? jobProgress = freezed,Object? mseed = freezed,Object? history = freezed,Object? intensityProgress = freezed,Object? version = null,}) {
  return _then(SessionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LinkStatus,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as EngineStats,liveChannels: freezed == liveChannels ? _self.liveChannels : liveChannels // ignore: cast_nullable_to_non_nullable
as Set<String>?,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<Station>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<SourceStatusView>,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as ProblemLog,qc: null == qc ? _self.qc : qc // ignore: cast_nullable_to_non_nullable
as QcFlags,catalog: freezed == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as CatalogView?,savedEvents: freezed == savedEvents ? _self.savedEvents : savedEvents // ignore: cast_nullable_to_non_nullable
as SavedEventsView?,monitor: freezed == monitor ? _self.monitor : monitor // ignore: cast_nullable_to_non_nullable
as MonitorView?,autoEvents: null == autoEvents ? _self.autoEvents : autoEvents // ignore: cast_nullable_to_non_nullable
as List<AutoEventItem>,monitorScan: freezed == monitorScan ? _self.monitorScan : monitorScan // ignore: cast_nullable_to_non_nullable
as MonitorScanView?,monitorPicks: null == monitorPicks ? _self.monitorPicks : monitorPicks // ignore: cast_nullable_to_non_nullable
as List<MonitorPickItem>,monitorCircles: freezed == monitorCircles ? _self.monitorCircles : monitorCircles // ignore: cast_nullable_to_non_nullable
as MonitorCirclesView?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as EventView?,jobProgress: freezed == jobProgress ? _self.jobProgress : jobProgress // ignore: cast_nullable_to_non_nullable
as ProgressView?,mseed: freezed == mseed ? _self.mseed : mseed // ignore: cast_nullable_to_non_nullable
as MseedLoadedView?,history: freezed == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as HistoryView?,intensityProgress: freezed == intensityProgress ? _self.intensityProgress : intensityProgress // ignore: cast_nullable_to_non_nullable
as IntensityProgress?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkStatusCopyWith<$Res> get status {
  
  return $LinkStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EngineStatsCopyWith<$Res> get stats {
  
  return $EngineStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProblemLogCopyWith<$Res> get problems {
  
  return $ProblemLogCopyWith<$Res>(_self.problems, (value) {
    return _then(_self.copyWith(problems: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QcFlagsCopyWith<$Res> get qc {
  
  return $QcFlagsCopyWith<$Res>(_self.qc, (value) {
    return _then(_self.copyWith(qc: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogViewCopyWith<$Res>? get catalog {
    if (_self.catalog == null) {
    return null;
  }

  return $CatalogViewCopyWith<$Res>(_self.catalog!, (value) {
    return _then(_self.copyWith(catalog: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SavedEventsViewCopyWith<$Res>? get savedEvents {
    if (_self.savedEvents == null) {
    return null;
  }

  return $SavedEventsViewCopyWith<$Res>(_self.savedEvents!, (value) {
    return _then(_self.copyWith(savedEvents: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorViewCopyWith<$Res>? get monitor {
    if (_self.monitor == null) {
    return null;
  }

  return $MonitorViewCopyWith<$Res>(_self.monitor!, (value) {
    return _then(_self.copyWith(monitor: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorScanViewCopyWith<$Res>? get monitorScan {
    if (_self.monitorScan == null) {
    return null;
  }

  return $MonitorScanViewCopyWith<$Res>(_self.monitorScan!, (value) {
    return _then(_self.copyWith(monitorScan: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorCirclesViewCopyWith<$Res>? get monitorCircles {
    if (_self.monitorCircles == null) {
    return null;
  }

  return $MonitorCirclesViewCopyWith<$Res>(_self.monitorCircles!, (value) {
    return _then(_self.copyWith(monitorCircles: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventViewCopyWith<$Res>? get event {
    if (_self.event == null) {
    return null;
  }

  return $EventViewCopyWith<$Res>(_self.event!, (value) {
    return _then(_self.copyWith(event: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<$Res>? get jobProgress {
    if (_self.jobProgress == null) {
    return null;
  }

  return $ProgressViewCopyWith<$Res>(_self.jobProgress!, (value) {
    return _then(_self.copyWith(jobProgress: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MseedLoadedViewCopyWith<$Res>? get mseed {
    if (_self.mseed == null) {
    return null;
  }

  return $MseedLoadedViewCopyWith<$Res>(_self.mseed!, (value) {
    return _then(_self.copyWith(mseed: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryViewCopyWith<$Res>? get history {
    if (_self.history == null) {
    return null;
  }

  return $HistoryViewCopyWith<$Res>(_self.history!, (value) {
    return _then(_self.copyWith(history: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntensityProgressCopyWith<$Res>? get intensityProgress {
    if (_self.intensityProgress == null) {
    return null;
  }

  return $IntensityProgressCopyWith<$Res>(_self.intensityProgress!, (value) {
    return _then(_self.copyWith(intensityProgress: value));
  });
}
}


/// Adds pattern-matching-related methods to [SessionState].
extension SessionStatePatterns on SessionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SessionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SessionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SessionState value)  $default,){
final _that = this;
switch (_that) {
case _SessionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SessionState value)?  $default,){
final _that = this;
switch (_that) {
case _SessionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LinkStatus status,  EngineStats stats,  Set<String>? liveChannels,  List<Station> stations,  List<SourceStatusView> sources,  ProblemLog problems,  QcFlags qc,  CatalogView? catalog,  SavedEventsView? savedEvents,  MonitorView? monitor,  List<AutoEventItem> autoEvents,  MonitorScanView? monitorScan,  List<MonitorPickItem> monitorPicks,  MonitorCirclesView? monitorCircles,  EventView? event,  ProgressView? jobProgress,  MseedLoadedView? mseed,  HistoryView? history,  IntensityProgress? intensityProgress,  String version)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SessionState() when $default != null:
return $default(_that.status,_that.stats,_that.liveChannels,_that.stations,_that.sources,_that.problems,_that.qc,_that.catalog,_that.savedEvents,_that.monitor,_that.autoEvents,_that.monitorScan,_that.monitorPicks,_that.monitorCircles,_that.event,_that.jobProgress,_that.mseed,_that.history,_that.intensityProgress,_that.version);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LinkStatus status,  EngineStats stats,  Set<String>? liveChannels,  List<Station> stations,  List<SourceStatusView> sources,  ProblemLog problems,  QcFlags qc,  CatalogView? catalog,  SavedEventsView? savedEvents,  MonitorView? monitor,  List<AutoEventItem> autoEvents,  MonitorScanView? monitorScan,  List<MonitorPickItem> monitorPicks,  MonitorCirclesView? monitorCircles,  EventView? event,  ProgressView? jobProgress,  MseedLoadedView? mseed,  HistoryView? history,  IntensityProgress? intensityProgress,  String version)  $default,) {final _that = this;
switch (_that) {
case _SessionState():
return $default(_that.status,_that.stats,_that.liveChannels,_that.stations,_that.sources,_that.problems,_that.qc,_that.catalog,_that.savedEvents,_that.monitor,_that.autoEvents,_that.monitorScan,_that.monitorPicks,_that.monitorCircles,_that.event,_that.jobProgress,_that.mseed,_that.history,_that.intensityProgress,_that.version);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LinkStatus status,  EngineStats stats,  Set<String>? liveChannels,  List<Station> stations,  List<SourceStatusView> sources,  ProblemLog problems,  QcFlags qc,  CatalogView? catalog,  SavedEventsView? savedEvents,  MonitorView? monitor,  List<AutoEventItem> autoEvents,  MonitorScanView? monitorScan,  List<MonitorPickItem> monitorPicks,  MonitorCirclesView? monitorCircles,  EventView? event,  ProgressView? jobProgress,  MseedLoadedView? mseed,  HistoryView? history,  IntensityProgress? intensityProgress,  String version)?  $default,) {final _that = this;
switch (_that) {
case _SessionState() when $default != null:
return $default(_that.status,_that.stats,_that.liveChannels,_that.stations,_that.sources,_that.problems,_that.qc,_that.catalog,_that.savedEvents,_that.monitor,_that.autoEvents,_that.monitorScan,_that.monitorPicks,_that.monitorCircles,_that.event,_that.jobProgress,_that.mseed,_that.history,_that.intensityProgress,_that.version);case _:
  return null;

}
}

}

/// @nodoc


class _SessionState implements SessionState {
  const _SessionState({this.status = const LinkStatus(), this.stats = const EngineStats(), this.liveChannels, this.stations = const <Station>[], this.sources = const <SourceStatusView>[], this.problems = const ProblemLog(), this.qc = const QcFlags(), this.catalog, this.savedEvents, this.monitor, this.autoEvents = const <AutoEventItem>[], this.monitorScan, this.monitorPicks = const <MonitorPickItem>[], this.monitorCircles, this.event, this.jobProgress, this.mseed, this.history, this.intensityProgress, this.version = ''});
  

@override@JsonKey() final  LinkStatus status;
@override@JsonKey() final  EngineStats stats;
@override final  Set<String>? liveChannels;
@override@JsonKey() final  List<Station> stations;
@override@JsonKey() final  List<SourceStatusView> sources;
@override@JsonKey() final  ProblemLog problems;
@override@JsonKey() final  QcFlags qc;
@override final  CatalogView? catalog;
@override final  SavedEventsView? savedEvents;
@override final  MonitorView? monitor;
@override@JsonKey() final  List<AutoEventItem> autoEvents;
@override final  MonitorScanView? monitorScan;
@override@JsonKey() final  List<MonitorPickItem> monitorPicks;
@override final  MonitorCirclesView? monitorCircles;
@override final  EventView? event;
@override final  ProgressView? jobProgress;
@override final  MseedLoadedView? mseed;
@override final  HistoryView? history;
@override final  IntensityProgress? intensityProgress;
@override@JsonKey() final  String version;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SessionStateCopyWith<_SessionState> get copyWith => __$SessionStateCopyWithImpl<_SessionState>(this, _$identity);





@override
String toString() {
    return 'SessionState(status: $status, stats: $stats, liveChannels: $liveChannels, stations: $stations, sources: $sources, problems: $problems, qc: $qc, catalog: $catalog, savedEvents: $savedEvents, monitor: $monitor, autoEvents: $autoEvents, monitorScan: $monitorScan, monitorPicks: $monitorPicks, monitorCircles: $monitorCircles, event: $event, jobProgress: $jobProgress, mseed: $mseed, history: $history, intensityProgress: $intensityProgress, version: $version)';
}


}

/// @nodoc
abstract mixin class _$SessionStateCopyWith<$Res> implements $SessionStateCopyWith<$Res> {
  factory _$SessionStateCopyWith(_SessionState value, $Res Function(_SessionState) _then) = __$SessionStateCopyWithImpl;
@override @useResult
$Res call({
 LinkStatus status, EngineStats stats, Set<String>? liveChannels, List<Station> stations, List<SourceStatusView> sources, ProblemLog problems, QcFlags qc, CatalogView? catalog, SavedEventsView? savedEvents, MonitorView? monitor, List<AutoEventItem> autoEvents, MonitorScanView? monitorScan, List<MonitorPickItem> monitorPicks, MonitorCirclesView? monitorCircles, EventView? event, ProgressView? jobProgress, MseedLoadedView? mseed, HistoryView? history, IntensityProgress? intensityProgress, String version
});


@override $LinkStatusCopyWith<$Res> get status;@override $EngineStatsCopyWith<$Res> get stats;@override $ProblemLogCopyWith<$Res> get problems;@override $QcFlagsCopyWith<$Res> get qc;@override $CatalogViewCopyWith<$Res>? get catalog;@override $SavedEventsViewCopyWith<$Res>? get savedEvents;@override $MonitorViewCopyWith<$Res>? get monitor;@override $MonitorScanViewCopyWith<$Res>? get monitorScan;@override $MonitorCirclesViewCopyWith<$Res>? get monitorCircles;@override $EventViewCopyWith<$Res>? get event;@override $ProgressViewCopyWith<$Res>? get jobProgress;@override $MseedLoadedViewCopyWith<$Res>? get mseed;@override $HistoryViewCopyWith<$Res>? get history;@override $IntensityProgressCopyWith<$Res>? get intensityProgress;

}
/// @nodoc
class __$SessionStateCopyWithImpl<$Res>
    implements _$SessionStateCopyWith<$Res> {
  __$SessionStateCopyWithImpl(this._self, this._then);

  final _SessionState _self;
  final $Res Function(_SessionState) _then;

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? stats = null,Object? liveChannels = freezed,Object? stations = null,Object? sources = null,Object? problems = null,Object? qc = null,Object? catalog = freezed,Object? savedEvents = freezed,Object? monitor = freezed,Object? autoEvents = null,Object? monitorScan = freezed,Object? monitorPicks = null,Object? monitorCircles = freezed,Object? event = freezed,Object? jobProgress = freezed,Object? mseed = freezed,Object? history = freezed,Object? intensityProgress = freezed,Object? version = null,}) {
  return _then(_SessionState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LinkStatus,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as EngineStats,liveChannels: freezed == liveChannels ? _self.liveChannels : liveChannels // ignore: cast_nullable_to_non_nullable
as Set<String>?,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<Station>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<SourceStatusView>,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as ProblemLog,qc: null == qc ? _self.qc : qc // ignore: cast_nullable_to_non_nullable
as QcFlags,catalog: freezed == catalog ? _self.catalog : catalog // ignore: cast_nullable_to_non_nullable
as CatalogView?,savedEvents: freezed == savedEvents ? _self.savedEvents : savedEvents // ignore: cast_nullable_to_non_nullable
as SavedEventsView?,monitor: freezed == monitor ? _self.monitor : monitor // ignore: cast_nullable_to_non_nullable
as MonitorView?,autoEvents: null == autoEvents ? _self.autoEvents : autoEvents // ignore: cast_nullable_to_non_nullable
as List<AutoEventItem>,monitorScan: freezed == monitorScan ? _self.monitorScan : monitorScan // ignore: cast_nullable_to_non_nullable
as MonitorScanView?,monitorPicks: null == monitorPicks ? _self.monitorPicks : monitorPicks // ignore: cast_nullable_to_non_nullable
as List<MonitorPickItem>,monitorCircles: freezed == monitorCircles ? _self.monitorCircles : monitorCircles // ignore: cast_nullable_to_non_nullable
as MonitorCirclesView?,event: freezed == event ? _self.event : event // ignore: cast_nullable_to_non_nullable
as EventView?,jobProgress: freezed == jobProgress ? _self.jobProgress : jobProgress // ignore: cast_nullable_to_non_nullable
as ProgressView?,mseed: freezed == mseed ? _self.mseed : mseed // ignore: cast_nullable_to_non_nullable
as MseedLoadedView?,history: freezed == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as HistoryView?,intensityProgress: freezed == intensityProgress ? _self.intensityProgress : intensityProgress // ignore: cast_nullable_to_non_nullable
as IntensityProgress?,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkStatusCopyWith<$Res> get status {
  
  return $LinkStatusCopyWith<$Res>(_self.status, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EngineStatsCopyWith<$Res> get stats {
  
  return $EngineStatsCopyWith<$Res>(_self.stats, (value) {
    return _then(_self.copyWith(stats: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProblemLogCopyWith<$Res> get problems {
  
  return $ProblemLogCopyWith<$Res>(_self.problems, (value) {
    return _then(_self.copyWith(problems: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QcFlagsCopyWith<$Res> get qc {
  
  return $QcFlagsCopyWith<$Res>(_self.qc, (value) {
    return _then(_self.copyWith(qc: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogViewCopyWith<$Res>? get catalog {
    if (_self.catalog == null) {
    return null;
  }

  return $CatalogViewCopyWith<$Res>(_self.catalog!, (value) {
    return _then(_self.copyWith(catalog: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SavedEventsViewCopyWith<$Res>? get savedEvents {
    if (_self.savedEvents == null) {
    return null;
  }

  return $SavedEventsViewCopyWith<$Res>(_self.savedEvents!, (value) {
    return _then(_self.copyWith(savedEvents: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorViewCopyWith<$Res>? get monitor {
    if (_self.monitor == null) {
    return null;
  }

  return $MonitorViewCopyWith<$Res>(_self.monitor!, (value) {
    return _then(_self.copyWith(monitor: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorScanViewCopyWith<$Res>? get monitorScan {
    if (_self.monitorScan == null) {
    return null;
  }

  return $MonitorScanViewCopyWith<$Res>(_self.monitorScan!, (value) {
    return _then(_self.copyWith(monitorScan: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorCirclesViewCopyWith<$Res>? get monitorCircles {
    if (_self.monitorCircles == null) {
    return null;
  }

  return $MonitorCirclesViewCopyWith<$Res>(_self.monitorCircles!, (value) {
    return _then(_self.copyWith(monitorCircles: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventViewCopyWith<$Res>? get event {
    if (_self.event == null) {
    return null;
  }

  return $EventViewCopyWith<$Res>(_self.event!, (value) {
    return _then(_self.copyWith(event: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<$Res>? get jobProgress {
    if (_self.jobProgress == null) {
    return null;
  }

  return $ProgressViewCopyWith<$Res>(_self.jobProgress!, (value) {
    return _then(_self.copyWith(jobProgress: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MseedLoadedViewCopyWith<$Res>? get mseed {
    if (_self.mseed == null) {
    return null;
  }

  return $MseedLoadedViewCopyWith<$Res>(_self.mseed!, (value) {
    return _then(_self.copyWith(mseed: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryViewCopyWith<$Res>? get history {
    if (_self.history == null) {
    return null;
  }

  return $HistoryViewCopyWith<$Res>(_self.history!, (value) {
    return _then(_self.copyWith(history: value));
  });
}/// Create a copy of SessionState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$IntensityProgressCopyWith<$Res>? get intensityProgress {
    if (_self.intensityProgress == null) {
    return null;
  }

  return $IntensityProgressCopyWith<$Res>(_self.intensityProgress!, (value) {
    return _then(_self.copyWith(intensityProgress: value));
  });
}
}

// dart format on
