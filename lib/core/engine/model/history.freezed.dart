// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MseedLoadedView {

 List<String> get files; List<Nslc> get channels; double get t0; double get t1; int get traces;
/// Create a copy of MseedLoadedView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MseedLoadedViewCopyWith<MseedLoadedView> get copyWith => _$MseedLoadedViewCopyWithImpl<MseedLoadedView>(this as MseedLoadedView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MseedLoadedView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MseedLoadedView&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.channels, _this.channels)&&(identical(other.t0, _this.t0) || other.t0 == _this.t0)&&(identical(other.t1, _this.t1) || other.t1 == _this.t1)&&(identical(other.traces, _this.traces) || other.traces == _this.traces));
}


@override
int get hashCode {
  final _this = this as MseedLoadedView;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.channels),_this.t0,_this.t1,_this.traces);
}

@override
String toString() {
  final _this = this as MseedLoadedView;
  return 'MseedLoadedView(files: ${_this.files}, channels: ${_this.channels}, t0: ${_this.t0}, t1: ${_this.t1}, traces: ${_this.traces})';
}


}

/// @nodoc
abstract mixin class $MseedLoadedViewCopyWith<$Res>  {
  factory $MseedLoadedViewCopyWith(MseedLoadedView value, $Res Function(MseedLoadedView) _then) = _$MseedLoadedViewCopyWithImpl;
@useResult
$Res call({
 List<String> files, List<Nslc> channels, double t0, double t1, int traces
});




}
/// @nodoc
class _$MseedLoadedViewCopyWithImpl<$Res>
    implements $MseedLoadedViewCopyWith<$Res> {
  _$MseedLoadedViewCopyWithImpl(this._self, this._then);

  final MseedLoadedView _self;
  final $Res Function(MseedLoadedView) _then;

/// Create a copy of MseedLoadedView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? files = null,Object? channels = null,Object? t0 = null,Object? t1 = null,Object? traces = null,}) {
  return _then(MseedLoadedView(
files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<String>,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<Nslc>,t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,traces: null == traces ? _self.traces : traces // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MseedLoadedView].
extension MseedLoadedViewPatterns on MseedLoadedView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MseedLoadedView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MseedLoadedView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MseedLoadedView value)  $default,){
final _that = this;
switch (_that) {
case _MseedLoadedView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MseedLoadedView value)?  $default,){
final _that = this;
switch (_that) {
case _MseedLoadedView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> files,  List<Nslc> channels,  double t0,  double t1,  int traces)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MseedLoadedView() when $default != null:
return $default(_that.files,_that.channels,_that.t0,_that.t1,_that.traces);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> files,  List<Nslc> channels,  double t0,  double t1,  int traces)  $default,) {final _that = this;
switch (_that) {
case _MseedLoadedView():
return $default(_that.files,_that.channels,_that.t0,_that.t1,_that.traces);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> files,  List<Nslc> channels,  double t0,  double t1,  int traces)?  $default,) {final _that = this;
switch (_that) {
case _MseedLoadedView() when $default != null:
return $default(_that.files,_that.channels,_that.t0,_that.t1,_that.traces);case _:
  return null;

}
}

}

/// @nodoc


class _MseedLoadedView extends MseedLoadedView {
  const _MseedLoadedView({required this.files, required this.channels, required this.t0, required this.t1, required this.traces}): super._();
  

@override final  List<String> files;
@override final  List<Nslc> channels;
@override final  double t0;
@override final  double t1;
@override final  int traces;

/// Create a copy of MseedLoadedView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MseedLoadedViewCopyWith<_MseedLoadedView> get copyWith => __$MseedLoadedViewCopyWithImpl<_MseedLoadedView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MseedLoadedView&&const DeepCollectionEquality().equals(other.files, files)&&const DeepCollectionEquality().equals(other.channels, channels)&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1)&&(identical(other.traces, traces) || other.traces == traces));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(files),const DeepCollectionEquality().hash(channels),t0,t1,traces);
}

@override
String toString() {
    return 'MseedLoadedView(files: $files, channels: $channels, t0: $t0, t1: $t1, traces: $traces)';
}


}

/// @nodoc
abstract mixin class _$MseedLoadedViewCopyWith<$Res> implements $MseedLoadedViewCopyWith<$Res> {
  factory _$MseedLoadedViewCopyWith(_MseedLoadedView value, $Res Function(_MseedLoadedView) _then) = __$MseedLoadedViewCopyWithImpl;
@override @useResult
$Res call({
 List<String> files, List<Nslc> channels, double t0, double t1, int traces
});




}
/// @nodoc
class __$MseedLoadedViewCopyWithImpl<$Res>
    implements _$MseedLoadedViewCopyWith<$Res> {
  __$MseedLoadedViewCopyWithImpl(this._self, this._then);

  final _MseedLoadedView _self;
  final $Res Function(_MseedLoadedView) _then;

/// Create a copy of MseedLoadedView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? files = null,Object? channels = null,Object? t0 = null,Object? t1 = null,Object? traces = null,}) {
  return _then(_MseedLoadedView(
files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<String>,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<Nslc>,t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,traces: null == traces ? _self.traces : traces // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$HistoryProgressView {

 HistoryStage get stage; int get done; int get total; double get elapsedS; double? get etaS;
/// Create a copy of HistoryProgressView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryProgressViewCopyWith<HistoryProgressView> get copyWith => _$HistoryProgressViewCopyWithImpl<HistoryProgressView>(this as HistoryProgressView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistoryProgressView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryProgressView&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.elapsedS, _this.elapsedS) || other.elapsedS == _this.elapsedS)&&(identical(other.etaS, _this.etaS) || other.etaS == _this.etaS));
}


@override
int get hashCode {
  final _this = this as HistoryProgressView;
  return Object.hash(runtimeType,_this.stage,_this.done,_this.total,_this.elapsedS,_this.etaS);
}

@override
String toString() {
  final _this = this as HistoryProgressView;
  return 'HistoryProgressView(stage: ${_this.stage}, done: ${_this.done}, total: ${_this.total}, elapsedS: ${_this.elapsedS}, etaS: ${_this.etaS})';
}


}

/// @nodoc
abstract mixin class $HistoryProgressViewCopyWith<$Res>  {
  factory $HistoryProgressViewCopyWith(HistoryProgressView value, $Res Function(HistoryProgressView) _then) = _$HistoryProgressViewCopyWithImpl;
@useResult
$Res call({
 HistoryStage stage, int done, int total, double elapsedS, double? etaS
});




}
/// @nodoc
class _$HistoryProgressViewCopyWithImpl<$Res>
    implements $HistoryProgressViewCopyWith<$Res> {
  _$HistoryProgressViewCopyWithImpl(this._self, this._then);

  final HistoryProgressView _self;
  final $Res Function(HistoryProgressView) _then;

/// Create a copy of HistoryProgressView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,Object? done = null,Object? total = null,Object? elapsedS = null,Object? etaS = freezed,}) {
  return _then(HistoryProgressView(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as HistoryStage,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,elapsedS: null == elapsedS ? _self.elapsedS : elapsedS // ignore: cast_nullable_to_non_nullable
as double,etaS: freezed == etaS ? _self.etaS : etaS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryProgressView].
extension HistoryProgressViewPatterns on HistoryProgressView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryProgressView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryProgressView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryProgressView value)  $default,){
final _that = this;
switch (_that) {
case _HistoryProgressView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryProgressView value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryProgressView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HistoryStage stage,  int done,  int total,  double elapsedS,  double? etaS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryProgressView() when $default != null:
return $default(_that.stage,_that.done,_that.total,_that.elapsedS,_that.etaS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HistoryStage stage,  int done,  int total,  double elapsedS,  double? etaS)  $default,) {final _that = this;
switch (_that) {
case _HistoryProgressView():
return $default(_that.stage,_that.done,_that.total,_that.elapsedS,_that.etaS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HistoryStage stage,  int done,  int total,  double elapsedS,  double? etaS)?  $default,) {final _that = this;
switch (_that) {
case _HistoryProgressView() when $default != null:
return $default(_that.stage,_that.done,_that.total,_that.elapsedS,_that.etaS);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryProgressView implements HistoryProgressView {
  const _HistoryProgressView({required this.stage, required this.done, required this.total, required this.elapsedS, required this.etaS});
  

@override final  HistoryStage stage;
@override final  int done;
@override final  int total;
@override final  double elapsedS;
@override final  double? etaS;

/// Create a copy of HistoryProgressView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryProgressViewCopyWith<_HistoryProgressView> get copyWith => __$HistoryProgressViewCopyWithImpl<_HistoryProgressView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryProgressView&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&(identical(other.elapsedS, elapsedS) || other.elapsedS == elapsedS)&&(identical(other.etaS, etaS) || other.etaS == etaS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stage,done,total,elapsedS,etaS);
}

@override
String toString() {
    return 'HistoryProgressView(stage: $stage, done: $done, total: $total, elapsedS: $elapsedS, etaS: $etaS)';
}


}

/// @nodoc
abstract mixin class _$HistoryProgressViewCopyWith<$Res> implements $HistoryProgressViewCopyWith<$Res> {
  factory _$HistoryProgressViewCopyWith(_HistoryProgressView value, $Res Function(_HistoryProgressView) _then) = __$HistoryProgressViewCopyWithImpl;
@override @useResult
$Res call({
 HistoryStage stage, int done, int total, double elapsedS, double? etaS
});




}
/// @nodoc
class __$HistoryProgressViewCopyWithImpl<$Res>
    implements _$HistoryProgressViewCopyWith<$Res> {
  __$HistoryProgressViewCopyWithImpl(this._self, this._then);

  final _HistoryProgressView _self;
  final $Res Function(_HistoryProgressView) _then;

/// Create a copy of HistoryProgressView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,Object? done = null,Object? total = null,Object? elapsedS = null,Object? etaS = freezed,}) {
  return _then(_HistoryProgressView(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as HistoryStage,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,elapsedS: null == elapsedS ? _self.elapsedS : elapsedS // ignore: cast_nullable_to_non_nullable
as double,etaS: freezed == etaS ? _self.etaS : etaS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
mixin _$HistoryAttemptView {

 String get sourceId; String get sourceName; HistoryOutcome get outcome; int? get status; String get detail;
/// Create a copy of HistoryAttemptView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryAttemptViewCopyWith<HistoryAttemptView> get copyWith => _$HistoryAttemptViewCopyWithImpl<HistoryAttemptView>(this as HistoryAttemptView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistoryAttemptView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryAttemptView&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&(identical(other.sourceName, _this.sourceName) || other.sourceName == _this.sourceName)&&(identical(other.outcome, _this.outcome) || other.outcome == _this.outcome)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.detail, _this.detail) || other.detail == _this.detail));
}


@override
int get hashCode {
  final _this = this as HistoryAttemptView;
  return Object.hash(runtimeType,_this.sourceId,_this.sourceName,_this.outcome,_this.status,_this.detail);
}

@override
String toString() {
  final _this = this as HistoryAttemptView;
  return 'HistoryAttemptView(sourceId: ${_this.sourceId}, sourceName: ${_this.sourceName}, outcome: ${_this.outcome}, status: ${_this.status}, detail: ${_this.detail})';
}


}

/// @nodoc
abstract mixin class $HistoryAttemptViewCopyWith<$Res>  {
  factory $HistoryAttemptViewCopyWith(HistoryAttemptView value, $Res Function(HistoryAttemptView) _then) = _$HistoryAttemptViewCopyWithImpl;
@useResult
$Res call({
 String sourceId, String sourceName, HistoryOutcome outcome, int? status, String detail
});




}
/// @nodoc
class _$HistoryAttemptViewCopyWithImpl<$Res>
    implements $HistoryAttemptViewCopyWith<$Res> {
  _$HistoryAttemptViewCopyWithImpl(this._self, this._then);

  final HistoryAttemptView _self;
  final $Res Function(HistoryAttemptView) _then;

/// Create a copy of HistoryAttemptView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceId = null,Object? sourceName = null,Object? outcome = null,Object? status = freezed,Object? detail = null,}) {
  return _then(HistoryAttemptView(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as HistoryOutcome,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryAttemptView].
extension HistoryAttemptViewPatterns on HistoryAttemptView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryAttemptView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryAttemptView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryAttemptView value)  $default,){
final _that = this;
switch (_that) {
case _HistoryAttemptView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryAttemptView value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryAttemptView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceId,  String sourceName,  HistoryOutcome outcome,  int? status,  String detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryAttemptView() when $default != null:
return $default(_that.sourceId,_that.sourceName,_that.outcome,_that.status,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceId,  String sourceName,  HistoryOutcome outcome,  int? status,  String detail)  $default,) {final _that = this;
switch (_that) {
case _HistoryAttemptView():
return $default(_that.sourceId,_that.sourceName,_that.outcome,_that.status,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceId,  String sourceName,  HistoryOutcome outcome,  int? status,  String detail)?  $default,) {final _that = this;
switch (_that) {
case _HistoryAttemptView() when $default != null:
return $default(_that.sourceId,_that.sourceName,_that.outcome,_that.status,_that.detail);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryAttemptView implements HistoryAttemptView {
  const _HistoryAttemptView({required this.sourceId, required this.sourceName, required this.outcome, required this.status, required this.detail});
  

@override final  String sourceId;
@override final  String sourceName;
@override final  HistoryOutcome outcome;
@override final  int? status;
@override final  String detail;

/// Create a copy of HistoryAttemptView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryAttemptViewCopyWith<_HistoryAttemptView> get copyWith => __$HistoryAttemptViewCopyWithImpl<_HistoryAttemptView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryAttemptView&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&(identical(other.sourceName, sourceName) || other.sourceName == sourceName)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.status, status) || other.status == status)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sourceId,sourceName,outcome,status,detail);
}

@override
String toString() {
    return 'HistoryAttemptView(sourceId: $sourceId, sourceName: $sourceName, outcome: $outcome, status: $status, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$HistoryAttemptViewCopyWith<$Res> implements $HistoryAttemptViewCopyWith<$Res> {
  factory _$HistoryAttemptViewCopyWith(_HistoryAttemptView value, $Res Function(_HistoryAttemptView) _then) = __$HistoryAttemptViewCopyWithImpl;
@override @useResult
$Res call({
 String sourceId, String sourceName, HistoryOutcome outcome, int? status, String detail
});




}
/// @nodoc
class __$HistoryAttemptViewCopyWithImpl<$Res>
    implements _$HistoryAttemptViewCopyWith<$Res> {
  __$HistoryAttemptViewCopyWithImpl(this._self, this._then);

  final _HistoryAttemptView _self;
  final $Res Function(_HistoryAttemptView) _then;

/// Create a copy of HistoryAttemptView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceId = null,Object? sourceName = null,Object? outcome = null,Object? status = freezed,Object? detail = null,}) {
  return _then(_HistoryAttemptView(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,sourceName: null == sourceName ? _self.sourceName : sourceName // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as HistoryOutcome,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as int?,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HistoryStationReportView {

 String get station; List<HistoryAttemptView> get attempts; String? get loadedFrom;
/// Create a copy of HistoryStationReportView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryStationReportViewCopyWith<HistoryStationReportView> get copyWith => _$HistoryStationReportViewCopyWithImpl<HistoryStationReportView>(this as HistoryStationReportView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistoryStationReportView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryStationReportView&&(identical(other.station, _this.station) || other.station == _this.station)&&const DeepCollectionEquality().equals(other.attempts, _this.attempts)&&(identical(other.loadedFrom, _this.loadedFrom) || other.loadedFrom == _this.loadedFrom));
}


@override
int get hashCode {
  final _this = this as HistoryStationReportView;
  return Object.hash(runtimeType,_this.station,const DeepCollectionEquality().hash(_this.attempts),_this.loadedFrom);
}

@override
String toString() {
  final _this = this as HistoryStationReportView;
  return 'HistoryStationReportView(station: ${_this.station}, attempts: ${_this.attempts}, loadedFrom: ${_this.loadedFrom})';
}


}

/// @nodoc
abstract mixin class $HistoryStationReportViewCopyWith<$Res>  {
  factory $HistoryStationReportViewCopyWith(HistoryStationReportView value, $Res Function(HistoryStationReportView) _then) = _$HistoryStationReportViewCopyWithImpl;
@useResult
$Res call({
 String station, List<HistoryAttemptView> attempts, String? loadedFrom
});




}
/// @nodoc
class _$HistoryStationReportViewCopyWithImpl<$Res>
    implements $HistoryStationReportViewCopyWith<$Res> {
  _$HistoryStationReportViewCopyWithImpl(this._self, this._then);

  final HistoryStationReportView _self;
  final $Res Function(HistoryStationReportView) _then;

/// Create a copy of HistoryStationReportView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? station = null,Object? attempts = null,Object? loadedFrom = freezed,}) {
  return _then(HistoryStationReportView(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<HistoryAttemptView>,loadedFrom: freezed == loadedFrom ? _self.loadedFrom : loadedFrom // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryStationReportView].
extension HistoryStationReportViewPatterns on HistoryStationReportView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryStationReportView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryStationReportView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryStationReportView value)  $default,){
final _that = this;
switch (_that) {
case _HistoryStationReportView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryStationReportView value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryStationReportView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String station,  List<HistoryAttemptView> attempts,  String? loadedFrom)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryStationReportView() when $default != null:
return $default(_that.station,_that.attempts,_that.loadedFrom);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String station,  List<HistoryAttemptView> attempts,  String? loadedFrom)  $default,) {final _that = this;
switch (_that) {
case _HistoryStationReportView():
return $default(_that.station,_that.attempts,_that.loadedFrom);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String station,  List<HistoryAttemptView> attempts,  String? loadedFrom)?  $default,) {final _that = this;
switch (_that) {
case _HistoryStationReportView() when $default != null:
return $default(_that.station,_that.attempts,_that.loadedFrom);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryStationReportView implements HistoryStationReportView {
  const _HistoryStationReportView({required this.station, required this.attempts, required this.loadedFrom});
  

@override final  String station;
@override final  List<HistoryAttemptView> attempts;
@override final  String? loadedFrom;

/// Create a copy of HistoryStationReportView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryStationReportViewCopyWith<_HistoryStationReportView> get copyWith => __$HistoryStationReportViewCopyWithImpl<_HistoryStationReportView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryStationReportView&&(identical(other.station, station) || other.station == station)&&const DeepCollectionEquality().equals(other.attempts, attempts)&&(identical(other.loadedFrom, loadedFrom) || other.loadedFrom == loadedFrom));
}


@override
int get hashCode {
    return Object.hash(runtimeType,station,const DeepCollectionEquality().hash(attempts),loadedFrom);
}

@override
String toString() {
    return 'HistoryStationReportView(station: $station, attempts: $attempts, loadedFrom: $loadedFrom)';
}


}

/// @nodoc
abstract mixin class _$HistoryStationReportViewCopyWith<$Res> implements $HistoryStationReportViewCopyWith<$Res> {
  factory _$HistoryStationReportViewCopyWith(_HistoryStationReportView value, $Res Function(_HistoryStationReportView) _then) = __$HistoryStationReportViewCopyWithImpl;
@override @useResult
$Res call({
 String station, List<HistoryAttemptView> attempts, String? loadedFrom
});




}
/// @nodoc
class __$HistoryStationReportViewCopyWithImpl<$Res>
    implements _$HistoryStationReportViewCopyWith<$Res> {
  __$HistoryStationReportViewCopyWithImpl(this._self, this._then);

  final _HistoryStationReportView _self;
  final $Res Function(_HistoryStationReportView) _then;

/// Create a copy of HistoryStationReportView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? station = null,Object? attempts = null,Object? loadedFrom = freezed,}) {
  return _then(_HistoryStationReportView(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,attempts: null == attempts ? _self.attempts : attempts // ignore: cast_nullable_to_non_nullable
as List<HistoryAttemptView>,loadedFrom: freezed == loadedFrom ? _self.loadedFrom : loadedFrom // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$HistoryReportView {

 int get requested; int get loaded; int get viaFallback; int get missing; List<HistoryStationReportView> get stations;
/// Create a copy of HistoryReportView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryReportViewCopyWith<HistoryReportView> get copyWith => _$HistoryReportViewCopyWithImpl<HistoryReportView>(this as HistoryReportView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistoryReportView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryReportView&&(identical(other.requested, _this.requested) || other.requested == _this.requested)&&(identical(other.loaded, _this.loaded) || other.loaded == _this.loaded)&&(identical(other.viaFallback, _this.viaFallback) || other.viaFallback == _this.viaFallback)&&(identical(other.missing, _this.missing) || other.missing == _this.missing)&&const DeepCollectionEquality().equals(other.stations, _this.stations));
}


@override
int get hashCode {
  final _this = this as HistoryReportView;
  return Object.hash(runtimeType,_this.requested,_this.loaded,_this.viaFallback,_this.missing,const DeepCollectionEquality().hash(_this.stations));
}

@override
String toString() {
  final _this = this as HistoryReportView;
  return 'HistoryReportView(requested: ${_this.requested}, loaded: ${_this.loaded}, viaFallback: ${_this.viaFallback}, missing: ${_this.missing}, stations: ${_this.stations})';
}


}

/// @nodoc
abstract mixin class $HistoryReportViewCopyWith<$Res>  {
  factory $HistoryReportViewCopyWith(HistoryReportView value, $Res Function(HistoryReportView) _then) = _$HistoryReportViewCopyWithImpl;
@useResult
$Res call({
 int requested, int loaded, int viaFallback, int missing, List<HistoryStationReportView> stations
});




}
/// @nodoc
class _$HistoryReportViewCopyWithImpl<$Res>
    implements $HistoryReportViewCopyWith<$Res> {
  _$HistoryReportViewCopyWithImpl(this._self, this._then);

  final HistoryReportView _self;
  final $Res Function(HistoryReportView) _then;

/// Create a copy of HistoryReportView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requested = null,Object? loaded = null,Object? viaFallback = null,Object? missing = null,Object? stations = null,}) {
  return _then(HistoryReportView(
requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as int,viaFallback: null == viaFallback ? _self.viaFallback : viaFallback // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<HistoryStationReportView>,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryReportView].
extension HistoryReportViewPatterns on HistoryReportView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryReportView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryReportView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryReportView value)  $default,){
final _that = this;
switch (_that) {
case _HistoryReportView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryReportView value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryReportView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int requested,  int loaded,  int viaFallback,  int missing,  List<HistoryStationReportView> stations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryReportView() when $default != null:
return $default(_that.requested,_that.loaded,_that.viaFallback,_that.missing,_that.stations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int requested,  int loaded,  int viaFallback,  int missing,  List<HistoryStationReportView> stations)  $default,) {final _that = this;
switch (_that) {
case _HistoryReportView():
return $default(_that.requested,_that.loaded,_that.viaFallback,_that.missing,_that.stations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int requested,  int loaded,  int viaFallback,  int missing,  List<HistoryStationReportView> stations)?  $default,) {final _that = this;
switch (_that) {
case _HistoryReportView() when $default != null:
return $default(_that.requested,_that.loaded,_that.viaFallback,_that.missing,_that.stations);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryReportView implements HistoryReportView {
  const _HistoryReportView({required this.requested, required this.loaded, required this.viaFallback, required this.missing, required this.stations});
  

@override final  int requested;
@override final  int loaded;
@override final  int viaFallback;
@override final  int missing;
@override final  List<HistoryStationReportView> stations;

/// Create a copy of HistoryReportView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryReportViewCopyWith<_HistoryReportView> get copyWith => __$HistoryReportViewCopyWithImpl<_HistoryReportView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryReportView&&(identical(other.requested, requested) || other.requested == requested)&&(identical(other.loaded, loaded) || other.loaded == loaded)&&(identical(other.viaFallback, viaFallback) || other.viaFallback == viaFallback)&&(identical(other.missing, missing) || other.missing == missing)&&const DeepCollectionEquality().equals(other.stations, stations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,requested,loaded,viaFallback,missing,const DeepCollectionEquality().hash(stations));
}

@override
String toString() {
    return 'HistoryReportView(requested: $requested, loaded: $loaded, viaFallback: $viaFallback, missing: $missing, stations: $stations)';
}


}

/// @nodoc
abstract mixin class _$HistoryReportViewCopyWith<$Res> implements $HistoryReportViewCopyWith<$Res> {
  factory _$HistoryReportViewCopyWith(_HistoryReportView value, $Res Function(_HistoryReportView) _then) = __$HistoryReportViewCopyWithImpl;
@override @useResult
$Res call({
 int requested, int loaded, int viaFallback, int missing, List<HistoryStationReportView> stations
});




}
/// @nodoc
class __$HistoryReportViewCopyWithImpl<$Res>
    implements _$HistoryReportViewCopyWith<$Res> {
  __$HistoryReportViewCopyWithImpl(this._self, this._then);

  final _HistoryReportView _self;
  final $Res Function(_HistoryReportView) _then;

/// Create a copy of HistoryReportView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requested = null,Object? loaded = null,Object? viaFallback = null,Object? missing = null,Object? stations = null,}) {
  return _then(_HistoryReportView(
requested: null == requested ? _self.requested : requested // ignore: cast_nullable_to_non_nullable
as int,loaded: null == loaded ? _self.loaded : loaded // ignore: cast_nullable_to_non_nullable
as int,viaFallback: null == viaFallback ? _self.viaFallback : viaFallback // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<HistoryStationReportView>,
  ));
}


}

/// @nodoc
mixin _$HistoryView {

 HistoryState get state; double? get t0; double? get t1; List<Nslc> get channels; int get traces; String? get error; HistoryProgressView? get progress; bool get merged; HistoryReportView? get report;
/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryViewCopyWith<HistoryView> get copyWith => _$HistoryViewCopyWithImpl<HistoryView>(this as HistoryView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistoryView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryView&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.t0, _this.t0) || other.t0 == _this.t0)&&(identical(other.t1, _this.t1) || other.t1 == _this.t1)&&const DeepCollectionEquality().equals(other.channels, _this.channels)&&(identical(other.traces, _this.traces) || other.traces == _this.traces)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.progress, _this.progress) || other.progress == _this.progress)&&(identical(other.merged, _this.merged) || other.merged == _this.merged)&&(identical(other.report, _this.report) || other.report == _this.report));
}


@override
int get hashCode {
  final _this = this as HistoryView;
  return Object.hash(runtimeType,_this.state,_this.t0,_this.t1,const DeepCollectionEquality().hash(_this.channels),_this.traces,_this.error,_this.progress,_this.merged,_this.report);
}

@override
String toString() {
  final _this = this as HistoryView;
  return 'HistoryView(state: ${_this.state}, t0: ${_this.t0}, t1: ${_this.t1}, channels: ${_this.channels}, traces: ${_this.traces}, error: ${_this.error}, progress: ${_this.progress}, merged: ${_this.merged}, report: ${_this.report})';
}


}

/// @nodoc
abstract mixin class $HistoryViewCopyWith<$Res>  {
  factory $HistoryViewCopyWith(HistoryView value, $Res Function(HistoryView) _then) = _$HistoryViewCopyWithImpl;
@useResult
$Res call({
 HistoryState state, double? t0, double? t1, List<Nslc> channels, int traces, String? error, HistoryProgressView? progress, bool merged, HistoryReportView? report
});


$HistoryProgressViewCopyWith<$Res>? get progress;$HistoryReportViewCopyWith<$Res>? get report;

}
/// @nodoc
class _$HistoryViewCopyWithImpl<$Res>
    implements $HistoryViewCopyWith<$Res> {
  _$HistoryViewCopyWithImpl(this._self, this._then);

  final HistoryView _self;
  final $Res Function(HistoryView) _then;

/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? t0 = freezed,Object? t1 = freezed,Object? channels = null,Object? traces = null,Object? error = freezed,Object? progress = freezed,Object? merged = null,Object? report = freezed,}) {
  return _then(HistoryView(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as HistoryState,t0: freezed == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double?,t1: freezed == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double?,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<Nslc>,traces: null == traces ? _self.traces : traces // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as HistoryProgressView?,merged: null == merged ? _self.merged : merged // ignore: cast_nullable_to_non_nullable
as bool,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as HistoryReportView?,
  ));
}
/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryProgressViewCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $HistoryProgressViewCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryReportViewCopyWith<$Res>? get report {
    if (_self.report == null) {
    return null;
  }

  return $HistoryReportViewCopyWith<$Res>(_self.report!, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}


/// Adds pattern-matching-related methods to [HistoryView].
extension HistoryViewPatterns on HistoryView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryView value)  $default,){
final _that = this;
switch (_that) {
case _HistoryView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryView value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( HistoryState state,  double? t0,  double? t1,  List<Nslc> channels,  int traces,  String? error,  HistoryProgressView? progress,  bool merged,  HistoryReportView? report)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryView() when $default != null:
return $default(_that.state,_that.t0,_that.t1,_that.channels,_that.traces,_that.error,_that.progress,_that.merged,_that.report);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( HistoryState state,  double? t0,  double? t1,  List<Nslc> channels,  int traces,  String? error,  HistoryProgressView? progress,  bool merged,  HistoryReportView? report)  $default,) {final _that = this;
switch (_that) {
case _HistoryView():
return $default(_that.state,_that.t0,_that.t1,_that.channels,_that.traces,_that.error,_that.progress,_that.merged,_that.report);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( HistoryState state,  double? t0,  double? t1,  List<Nslc> channels,  int traces,  String? error,  HistoryProgressView? progress,  bool merged,  HistoryReportView? report)?  $default,) {final _that = this;
switch (_that) {
case _HistoryView() when $default != null:
return $default(_that.state,_that.t0,_that.t1,_that.channels,_that.traces,_that.error,_that.progress,_that.merged,_that.report);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryView extends HistoryView {
  const _HistoryView({required this.state, this.t0, this.t1, this.channels = const <Nslc>[], this.traces = 0, this.error, this.progress, this.merged = false, this.report}): super._();
  

@override final  HistoryState state;
@override final  double? t0;
@override final  double? t1;
@override@JsonKey() final  List<Nslc> channels;
@override@JsonKey() final  int traces;
@override final  String? error;
@override final  HistoryProgressView? progress;
@override@JsonKey() final  bool merged;
@override final  HistoryReportView? report;

/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryViewCopyWith<_HistoryView> get copyWith => __$HistoryViewCopyWithImpl<_HistoryView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryView&&(identical(other.state, state) || other.state == state)&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1)&&const DeepCollectionEquality().equals(other.channels, channels)&&(identical(other.traces, traces) || other.traces == traces)&&(identical(other.error, error) || other.error == error)&&(identical(other.progress, progress) || other.progress == progress)&&(identical(other.merged, merged) || other.merged == merged)&&(identical(other.report, report) || other.report == report));
}


@override
int get hashCode {
    return Object.hash(runtimeType,state,t0,t1,const DeepCollectionEquality().hash(channels),traces,error,progress,merged,report);
}

@override
String toString() {
    return 'HistoryView(state: $state, t0: $t0, t1: $t1, channels: $channels, traces: $traces, error: $error, progress: $progress, merged: $merged, report: $report)';
}


}

/// @nodoc
abstract mixin class _$HistoryViewCopyWith<$Res> implements $HistoryViewCopyWith<$Res> {
  factory _$HistoryViewCopyWith(_HistoryView value, $Res Function(_HistoryView) _then) = __$HistoryViewCopyWithImpl;
@override @useResult
$Res call({
 HistoryState state, double? t0, double? t1, List<Nslc> channels, int traces, String? error, HistoryProgressView? progress, bool merged, HistoryReportView? report
});


@override $HistoryProgressViewCopyWith<$Res>? get progress;@override $HistoryReportViewCopyWith<$Res>? get report;

}
/// @nodoc
class __$HistoryViewCopyWithImpl<$Res>
    implements _$HistoryViewCopyWith<$Res> {
  __$HistoryViewCopyWithImpl(this._self, this._then);

  final _HistoryView _self;
  final $Res Function(_HistoryView) _then;

/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? t0 = freezed,Object? t1 = freezed,Object? channels = null,Object? traces = null,Object? error = freezed,Object? progress = freezed,Object? merged = null,Object? report = freezed,}) {
  return _then(_HistoryView(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as HistoryState,t0: freezed == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double?,t1: freezed == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double?,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<Nslc>,traces: null == traces ? _self.traces : traces // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,progress: freezed == progress ? _self.progress : progress // ignore: cast_nullable_to_non_nullable
as HistoryProgressView?,merged: null == merged ? _self.merged : merged // ignore: cast_nullable_to_non_nullable
as bool,report: freezed == report ? _self.report : report // ignore: cast_nullable_to_non_nullable
as HistoryReportView?,
  ));
}

/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryProgressViewCopyWith<$Res>? get progress {
    if (_self.progress == null) {
    return null;
  }

  return $HistoryProgressViewCopyWith<$Res>(_self.progress!, (value) {
    return _then(_self.copyWith(progress: value));
  });
}/// Create a copy of HistoryView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HistoryReportViewCopyWith<$Res>? get report {
    if (_self.report == null) {
    return null;
  }

  return $HistoryReportViewCopyWith<$Res>(_self.report!, (value) {
    return _then(_self.copyWith(report: value));
  });
}
}

/// @nodoc
mixin _$HistoryFetchTarget {

 String get sourceId; List<String> get channels;
/// Create a copy of HistoryFetchTarget
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryFetchTargetCopyWith<HistoryFetchTarget> get copyWith => _$HistoryFetchTargetCopyWithImpl<HistoryFetchTarget>(this as HistoryFetchTarget, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistoryFetchTarget;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryFetchTarget&&(identical(other.sourceId, _this.sourceId) || other.sourceId == _this.sourceId)&&const DeepCollectionEquality().equals(other.channels, _this.channels));
}


@override
int get hashCode {
  final _this = this as HistoryFetchTarget;
  return Object.hash(runtimeType,_this.sourceId,const DeepCollectionEquality().hash(_this.channels));
}

@override
String toString() {
  final _this = this as HistoryFetchTarget;
  return 'HistoryFetchTarget(sourceId: ${_this.sourceId}, channels: ${_this.channels})';
}


}

/// @nodoc
abstract mixin class $HistoryFetchTargetCopyWith<$Res>  {
  factory $HistoryFetchTargetCopyWith(HistoryFetchTarget value, $Res Function(HistoryFetchTarget) _then) = _$HistoryFetchTargetCopyWithImpl;
@useResult
$Res call({
 String sourceId, List<String> channels
});




}
/// @nodoc
class _$HistoryFetchTargetCopyWithImpl<$Res>
    implements $HistoryFetchTargetCopyWith<$Res> {
  _$HistoryFetchTargetCopyWithImpl(this._self, this._then);

  final HistoryFetchTarget _self;
  final $Res Function(HistoryFetchTarget) _then;

/// Create a copy of HistoryFetchTarget
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceId = null,Object? channels = null,}) {
  return _then(HistoryFetchTarget(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryFetchTarget].
extension HistoryFetchTargetPatterns on HistoryFetchTarget {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryFetchTarget value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryFetchTarget() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryFetchTarget value)  $default,){
final _that = this;
switch (_that) {
case _HistoryFetchTarget():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryFetchTarget value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryFetchTarget() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sourceId,  List<String> channels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryFetchTarget() when $default != null:
return $default(_that.sourceId,_that.channels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sourceId,  List<String> channels)  $default,) {final _that = this;
switch (_that) {
case _HistoryFetchTarget():
return $default(_that.sourceId,_that.channels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sourceId,  List<String> channels)?  $default,) {final _that = this;
switch (_that) {
case _HistoryFetchTarget() when $default != null:
return $default(_that.sourceId,_that.channels);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryFetchTarget extends HistoryFetchTarget {
  const _HistoryFetchTarget({required this.sourceId, required this.channels}): super._();
  

@override final  String sourceId;
@override final  List<String> channels;

/// Create a copy of HistoryFetchTarget
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryFetchTargetCopyWith<_HistoryFetchTarget> get copyWith => __$HistoryFetchTargetCopyWithImpl<_HistoryFetchTarget>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryFetchTarget&&(identical(other.sourceId, sourceId) || other.sourceId == sourceId)&&const DeepCollectionEquality().equals(other.channels, channels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,sourceId,const DeepCollectionEquality().hash(channels));
}

@override
String toString() {
    return 'HistoryFetchTarget(sourceId: $sourceId, channels: $channels)';
}


}

/// @nodoc
abstract mixin class _$HistoryFetchTargetCopyWith<$Res> implements $HistoryFetchTargetCopyWith<$Res> {
  factory _$HistoryFetchTargetCopyWith(_HistoryFetchTarget value, $Res Function(_HistoryFetchTarget) _then) = __$HistoryFetchTargetCopyWithImpl;
@override @useResult
$Res call({
 String sourceId, List<String> channels
});




}
/// @nodoc
class __$HistoryFetchTargetCopyWithImpl<$Res>
    implements _$HistoryFetchTargetCopyWith<$Res> {
  __$HistoryFetchTargetCopyWithImpl(this._self, this._then);

  final _HistoryFetchTarget _self;
  final $Res Function(_HistoryFetchTarget) _then;

/// Create a copy of HistoryFetchTarget
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceId = null,Object? channels = null,}) {
  return _then(_HistoryFetchTarget(
sourceId: null == sourceId ? _self.sourceId : sourceId // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$HistoryRegionProbe {

 List<String> get sourceIds; double get minLat; double get maxLat; double get minLon; double get maxLon; double get t0; double get t1;
/// Create a copy of HistoryRegionProbe
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistoryRegionProbeCopyWith<HistoryRegionProbe> get copyWith => _$HistoryRegionProbeCopyWithImpl<HistoryRegionProbe>(this as HistoryRegionProbe, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistoryRegionProbe;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistoryRegionProbe&&const DeepCollectionEquality().equals(other.sourceIds, _this.sourceIds)&&(identical(other.minLat, _this.minLat) || other.minLat == _this.minLat)&&(identical(other.maxLat, _this.maxLat) || other.maxLat == _this.maxLat)&&(identical(other.minLon, _this.minLon) || other.minLon == _this.minLon)&&(identical(other.maxLon, _this.maxLon) || other.maxLon == _this.maxLon)&&(identical(other.t0, _this.t0) || other.t0 == _this.t0)&&(identical(other.t1, _this.t1) || other.t1 == _this.t1));
}


@override
int get hashCode {
  final _this = this as HistoryRegionProbe;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.sourceIds),_this.minLat,_this.maxLat,_this.minLon,_this.maxLon,_this.t0,_this.t1);
}

@override
String toString() {
  final _this = this as HistoryRegionProbe;
  return 'HistoryRegionProbe(sourceIds: ${_this.sourceIds}, minLat: ${_this.minLat}, maxLat: ${_this.maxLat}, minLon: ${_this.minLon}, maxLon: ${_this.maxLon}, t0: ${_this.t0}, t1: ${_this.t1})';
}


}

/// @nodoc
abstract mixin class $HistoryRegionProbeCopyWith<$Res>  {
  factory $HistoryRegionProbeCopyWith(HistoryRegionProbe value, $Res Function(HistoryRegionProbe) _then) = _$HistoryRegionProbeCopyWithImpl;
@useResult
$Res call({
 List<String> sourceIds, double minLat, double maxLat, double minLon, double maxLon, double t0, double t1
});




}
/// @nodoc
class _$HistoryRegionProbeCopyWithImpl<$Res>
    implements $HistoryRegionProbeCopyWith<$Res> {
  _$HistoryRegionProbeCopyWithImpl(this._self, this._then);

  final HistoryRegionProbe _self;
  final $Res Function(HistoryRegionProbe) _then;

/// Create a copy of HistoryRegionProbe
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sourceIds = null,Object? minLat = null,Object? maxLat = null,Object? minLon = null,Object? maxLon = null,Object? t0 = null,Object? t1 = null,}) {
  return _then(HistoryRegionProbe(
sourceIds: null == sourceIds ? _self.sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,minLat: null == minLat ? _self.minLat : minLat // ignore: cast_nullable_to_non_nullable
as double,maxLat: null == maxLat ? _self.maxLat : maxLat // ignore: cast_nullable_to_non_nullable
as double,minLon: null == minLon ? _self.minLon : minLon // ignore: cast_nullable_to_non_nullable
as double,maxLon: null == maxLon ? _self.maxLon : maxLon // ignore: cast_nullable_to_non_nullable
as double,t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [HistoryRegionProbe].
extension HistoryRegionProbePatterns on HistoryRegionProbe {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistoryRegionProbe value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistoryRegionProbe() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistoryRegionProbe value)  $default,){
final _that = this;
switch (_that) {
case _HistoryRegionProbe():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistoryRegionProbe value)?  $default,){
final _that = this;
switch (_that) {
case _HistoryRegionProbe() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> sourceIds,  double minLat,  double maxLat,  double minLon,  double maxLon,  double t0,  double t1)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistoryRegionProbe() when $default != null:
return $default(_that.sourceIds,_that.minLat,_that.maxLat,_that.minLon,_that.maxLon,_that.t0,_that.t1);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> sourceIds,  double minLat,  double maxLat,  double minLon,  double maxLon,  double t0,  double t1)  $default,) {final _that = this;
switch (_that) {
case _HistoryRegionProbe():
return $default(_that.sourceIds,_that.minLat,_that.maxLat,_that.minLon,_that.maxLon,_that.t0,_that.t1);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> sourceIds,  double minLat,  double maxLat,  double minLon,  double maxLon,  double t0,  double t1)?  $default,) {final _that = this;
switch (_that) {
case _HistoryRegionProbe() when $default != null:
return $default(_that.sourceIds,_that.minLat,_that.maxLat,_that.minLon,_that.maxLon,_that.t0,_that.t1);case _:
  return null;

}
}

}

/// @nodoc


class _HistoryRegionProbe extends HistoryRegionProbe {
  const _HistoryRegionProbe({required this.sourceIds, required this.minLat, required this.maxLat, required this.minLon, required this.maxLon, required this.t0, required this.t1}): super._();
  

@override final  List<String> sourceIds;
@override final  double minLat;
@override final  double maxLat;
@override final  double minLon;
@override final  double maxLon;
@override final  double t0;
@override final  double t1;

/// Create a copy of HistoryRegionProbe
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistoryRegionProbeCopyWith<_HistoryRegionProbe> get copyWith => __$HistoryRegionProbeCopyWithImpl<_HistoryRegionProbe>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistoryRegionProbe&&const DeepCollectionEquality().equals(other.sourceIds, sourceIds)&&(identical(other.minLat, minLat) || other.minLat == minLat)&&(identical(other.maxLat, maxLat) || other.maxLat == maxLat)&&(identical(other.minLon, minLon) || other.minLon == minLon)&&(identical(other.maxLon, maxLon) || other.maxLon == maxLon)&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(sourceIds),minLat,maxLat,minLon,maxLon,t0,t1);
}

@override
String toString() {
    return 'HistoryRegionProbe(sourceIds: $sourceIds, minLat: $minLat, maxLat: $maxLat, minLon: $minLon, maxLon: $maxLon, t0: $t0, t1: $t1)';
}


}

/// @nodoc
abstract mixin class _$HistoryRegionProbeCopyWith<$Res> implements $HistoryRegionProbeCopyWith<$Res> {
  factory _$HistoryRegionProbeCopyWith(_HistoryRegionProbe value, $Res Function(_HistoryRegionProbe) _then) = __$HistoryRegionProbeCopyWithImpl;
@override @useResult
$Res call({
 List<String> sourceIds, double minLat, double maxLat, double minLon, double maxLon, double t0, double t1
});




}
/// @nodoc
class __$HistoryRegionProbeCopyWithImpl<$Res>
    implements _$HistoryRegionProbeCopyWith<$Res> {
  __$HistoryRegionProbeCopyWithImpl(this._self, this._then);

  final _HistoryRegionProbe _self;
  final $Res Function(_HistoryRegionProbe) _then;

/// Create a copy of HistoryRegionProbe
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sourceIds = null,Object? minLat = null,Object? maxLat = null,Object? minLon = null,Object? maxLon = null,Object? t0 = null,Object? t1 = null,}) {
  return _then(_HistoryRegionProbe(
sourceIds: null == sourceIds ? _self.sourceIds : sourceIds // ignore: cast_nullable_to_non_nullable
as List<String>,minLat: null == minLat ? _self.minLat : minLat // ignore: cast_nullable_to_non_nullable
as double,maxLat: null == maxLat ? _self.maxLat : maxLat // ignore: cast_nullable_to_non_nullable
as double,minLon: null == minLon ? _self.minLon : minLon // ignore: cast_nullable_to_non_nullable
as double,maxLon: null == maxLon ? _self.maxLon : maxLon // ignore: cast_nullable_to_non_nullable
as double,t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
