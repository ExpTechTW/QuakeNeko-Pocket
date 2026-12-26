// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WorkspaceEvent {

 String get id; int get number; double? get time; double? get lat; double? get lon; double? get depthKm; bool get depthFixed; DepthSource get depthSource; HeadlineMagnitude? get magnitude; String? get quality; int get nPicks; int get nStations; bool get located; bool get unreliable; bool get originStale; bool get dirty; bool get edited; String? get reference; String? get autoId; String? get path;
/// Create a copy of WorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceEventCopyWith<WorkspaceEvent> get copyWith => _$WorkspaceEventCopyWithImpl<WorkspaceEvent>(this as WorkspaceEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WorkspaceEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceEvent&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.number, _this.number) || other.number == _this.number)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.depthFixed, _this.depthFixed) || other.depthFixed == _this.depthFixed)&&(identical(other.depthSource, _this.depthSource) || other.depthSource == _this.depthSource)&&(identical(other.magnitude, _this.magnitude) || other.magnitude == _this.magnitude)&&(identical(other.quality, _this.quality) || other.quality == _this.quality)&&(identical(other.nPicks, _this.nPicks) || other.nPicks == _this.nPicks)&&(identical(other.nStations, _this.nStations) || other.nStations == _this.nStations)&&(identical(other.located, _this.located) || other.located == _this.located)&&(identical(other.unreliable, _this.unreliable) || other.unreliable == _this.unreliable)&&(identical(other.originStale, _this.originStale) || other.originStale == _this.originStale)&&(identical(other.dirty, _this.dirty) || other.dirty == _this.dirty)&&(identical(other.edited, _this.edited) || other.edited == _this.edited)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.autoId, _this.autoId) || other.autoId == _this.autoId)&&(identical(other.path, _this.path) || other.path == _this.path));
}


@override
int get hashCode {
  final _this = this as WorkspaceEvent;
  return Object.hashAll([runtimeType,_this.id,_this.number,_this.time,_this.lat,_this.lon,_this.depthKm,_this.depthFixed,_this.depthSource,_this.magnitude,_this.quality,_this.nPicks,_this.nStations,_this.located,_this.unreliable,_this.originStale,_this.dirty,_this.edited,_this.reference,_this.autoId,_this.path]);
}

@override
String toString() {
  final _this = this as WorkspaceEvent;
  return 'WorkspaceEvent(id: ${_this.id}, number: ${_this.number}, time: ${_this.time}, lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, depthFixed: ${_this.depthFixed}, depthSource: ${_this.depthSource}, magnitude: ${_this.magnitude}, quality: ${_this.quality}, nPicks: ${_this.nPicks}, nStations: ${_this.nStations}, located: ${_this.located}, unreliable: ${_this.unreliable}, originStale: ${_this.originStale}, dirty: ${_this.dirty}, edited: ${_this.edited}, reference: ${_this.reference}, autoId: ${_this.autoId}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $WorkspaceEventCopyWith<$Res>  {
  factory $WorkspaceEventCopyWith(WorkspaceEvent value, $Res Function(WorkspaceEvent) _then) = _$WorkspaceEventCopyWithImpl;
@useResult
$Res call({
 String id, int number, double? time, double? lat, double? lon, double? depthKm, bool depthFixed, DepthSource depthSource, HeadlineMagnitude? magnitude, String? quality, int nPicks, int nStations, bool located, bool unreliable, bool originStale, bool dirty, bool edited, String? reference, String? autoId, String? path
});


$HeadlineMagnitudeCopyWith<$Res>? get magnitude;

}
/// @nodoc
class _$WorkspaceEventCopyWithImpl<$Res>
    implements $WorkspaceEventCopyWith<$Res> {
  _$WorkspaceEventCopyWithImpl(this._self, this._then);

  final WorkspaceEvent _self;
  final $Res Function(WorkspaceEvent) _then;

/// Create a copy of WorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? number = null,Object? time = freezed,Object? lat = freezed,Object? lon = freezed,Object? depthKm = freezed,Object? depthFixed = null,Object? depthSource = null,Object? magnitude = freezed,Object? quality = freezed,Object? nPicks = null,Object? nStations = null,Object? located = null,Object? unreliable = null,Object? originStale = null,Object? dirty = null,Object? edited = null,Object? reference = freezed,Object? autoId = freezed,Object? path = freezed,}) {
  return _then(WorkspaceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,depthKm: freezed == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double?,depthFixed: null == depthFixed ? _self.depthFixed : depthFixed // ignore: cast_nullable_to_non_nullable
as bool,depthSource: null == depthSource ? _self.depthSource : depthSource // ignore: cast_nullable_to_non_nullable
as DepthSource,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as HeadlineMagnitude?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String?,nPicks: null == nPicks ? _self.nPicks : nPicks // ignore: cast_nullable_to_non_nullable
as int,nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,located: null == located ? _self.located : located // ignore: cast_nullable_to_non_nullable
as bool,unreliable: null == unreliable ? _self.unreliable : unreliable // ignore: cast_nullable_to_non_nullable
as bool,originStale: null == originStale ? _self.originStale : originStale // ignore: cast_nullable_to_non_nullable
as bool,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,edited: null == edited ? _self.edited : edited // ignore: cast_nullable_to_non_nullable
as bool,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,autoId: freezed == autoId ? _self.autoId : autoId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of WorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HeadlineMagnitudeCopyWith<$Res>? get magnitude {
    if (_self.magnitude == null) {
    return null;
  }

  return $HeadlineMagnitudeCopyWith<$Res>(_self.magnitude!, (value) {
    return _then(_self.copyWith(magnitude: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkspaceEvent].
extension WorkspaceEventPatterns on WorkspaceEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceEvent value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceEvent value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  int number,  double? time,  double? lat,  double? lon,  double? depthKm,  bool depthFixed,  DepthSource depthSource,  HeadlineMagnitude? magnitude,  String? quality,  int nPicks,  int nStations,  bool located,  bool unreliable,  bool originStale,  bool dirty,  bool edited,  String? reference,  String? autoId,  String? path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceEvent() when $default != null:
return $default(_that.id,_that.number,_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.magnitude,_that.quality,_that.nPicks,_that.nStations,_that.located,_that.unreliable,_that.originStale,_that.dirty,_that.edited,_that.reference,_that.autoId,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  int number,  double? time,  double? lat,  double? lon,  double? depthKm,  bool depthFixed,  DepthSource depthSource,  HeadlineMagnitude? magnitude,  String? quality,  int nPicks,  int nStations,  bool located,  bool unreliable,  bool originStale,  bool dirty,  bool edited,  String? reference,  String? autoId,  String? path)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceEvent():
return $default(_that.id,_that.number,_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.magnitude,_that.quality,_that.nPicks,_that.nStations,_that.located,_that.unreliable,_that.originStale,_that.dirty,_that.edited,_that.reference,_that.autoId,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  int number,  double? time,  double? lat,  double? lon,  double? depthKm,  bool depthFixed,  DepthSource depthSource,  HeadlineMagnitude? magnitude,  String? quality,  int nPicks,  int nStations,  bool located,  bool unreliable,  bool originStale,  bool dirty,  bool edited,  String? reference,  String? autoId,  String? path)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceEvent() when $default != null:
return $default(_that.id,_that.number,_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.magnitude,_that.quality,_that.nPicks,_that.nStations,_that.located,_that.unreliable,_that.originStale,_that.dirty,_that.edited,_that.reference,_that.autoId,_that.path);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceEvent implements WorkspaceEvent {
  const _WorkspaceEvent({required this.id, required this.number, this.time, this.lat, this.lon, this.depthKm, this.depthFixed = false, this.depthSource = DepthSource.free, this.magnitude, this.quality, this.nPicks = 0, this.nStations = 0, this.located = false, this.unreliable = false, this.originStale = false, this.dirty = false, this.edited = false, this.reference, this.autoId, this.path});
  

@override final  String id;
@override final  int number;
@override final  double? time;
@override final  double? lat;
@override final  double? lon;
@override final  double? depthKm;
@override@JsonKey() final  bool depthFixed;
@override@JsonKey() final  DepthSource depthSource;
@override final  HeadlineMagnitude? magnitude;
@override final  String? quality;
@override@JsonKey() final  int nPicks;
@override@JsonKey() final  int nStations;
@override@JsonKey() final  bool located;
@override@JsonKey() final  bool unreliable;
@override@JsonKey() final  bool originStale;
@override@JsonKey() final  bool dirty;
@override@JsonKey() final  bool edited;
@override final  String? reference;
@override final  String? autoId;
@override final  String? path;

/// Create a copy of WorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceEventCopyWith<_WorkspaceEvent> get copyWith => __$WorkspaceEventCopyWithImpl<_WorkspaceEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WorkspaceEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.number, number) || other.number == number)&&(identical(other.time, time) || other.time == time)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.depthFixed, depthFixed) || other.depthFixed == depthFixed)&&(identical(other.depthSource, depthSource) || other.depthSource == depthSource)&&(identical(other.magnitude, magnitude) || other.magnitude == magnitude)&&(identical(other.quality, quality) || other.quality == quality)&&(identical(other.nPicks, nPicks) || other.nPicks == nPicks)&&(identical(other.nStations, nStations) || other.nStations == nStations)&&(identical(other.located, located) || other.located == located)&&(identical(other.unreliable, unreliable) || other.unreliable == unreliable)&&(identical(other.originStale, originStale) || other.originStale == originStale)&&(identical(other.dirty, dirty) || other.dirty == dirty)&&(identical(other.edited, edited) || other.edited == edited)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.autoId, autoId) || other.autoId == autoId)&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,number,time,lat,lon,depthKm,depthFixed,depthSource,magnitude,quality,nPicks,nStations,located,unreliable,originStale,dirty,edited,reference,autoId,path]);
}

@override
String toString() {
    return 'WorkspaceEvent(id: $id, number: $number, time: $time, lat: $lat, lon: $lon, depthKm: $depthKm, depthFixed: $depthFixed, depthSource: $depthSource, magnitude: $magnitude, quality: $quality, nPicks: $nPicks, nStations: $nStations, located: $located, unreliable: $unreliable, originStale: $originStale, dirty: $dirty, edited: $edited, reference: $reference, autoId: $autoId, path: $path)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceEventCopyWith<$Res> implements $WorkspaceEventCopyWith<$Res> {
  factory _$WorkspaceEventCopyWith(_WorkspaceEvent value, $Res Function(_WorkspaceEvent) _then) = __$WorkspaceEventCopyWithImpl;
@override @useResult
$Res call({
 String id, int number, double? time, double? lat, double? lon, double? depthKm, bool depthFixed, DepthSource depthSource, HeadlineMagnitude? magnitude, String? quality, int nPicks, int nStations, bool located, bool unreliable, bool originStale, bool dirty, bool edited, String? reference, String? autoId, String? path
});


@override $HeadlineMagnitudeCopyWith<$Res>? get magnitude;

}
/// @nodoc
class __$WorkspaceEventCopyWithImpl<$Res>
    implements _$WorkspaceEventCopyWith<$Res> {
  __$WorkspaceEventCopyWithImpl(this._self, this._then);

  final _WorkspaceEvent _self;
  final $Res Function(_WorkspaceEvent) _then;

/// Create a copy of WorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? number = null,Object? time = freezed,Object? lat = freezed,Object? lon = freezed,Object? depthKm = freezed,Object? depthFixed = null,Object? depthSource = null,Object? magnitude = freezed,Object? quality = freezed,Object? nPicks = null,Object? nStations = null,Object? located = null,Object? unreliable = null,Object? originStale = null,Object? dirty = null,Object? edited = null,Object? reference = freezed,Object? autoId = freezed,Object? path = freezed,}) {
  return _then(_WorkspaceEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,number: null == number ? _self.number : number // ignore: cast_nullable_to_non_nullable
as int,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,depthKm: freezed == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double?,depthFixed: null == depthFixed ? _self.depthFixed : depthFixed // ignore: cast_nullable_to_non_nullable
as bool,depthSource: null == depthSource ? _self.depthSource : depthSource // ignore: cast_nullable_to_non_nullable
as DepthSource,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as HeadlineMagnitude?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String?,nPicks: null == nPicks ? _self.nPicks : nPicks // ignore: cast_nullable_to_non_nullable
as int,nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,located: null == located ? _self.located : located // ignore: cast_nullable_to_non_nullable
as bool,unreliable: null == unreliable ? _self.unreliable : unreliable // ignore: cast_nullable_to_non_nullable
as bool,originStale: null == originStale ? _self.originStale : originStale // ignore: cast_nullable_to_non_nullable
as bool,dirty: null == dirty ? _self.dirty : dirty // ignore: cast_nullable_to_non_nullable
as bool,edited: null == edited ? _self.edited : edited // ignore: cast_nullable_to_non_nullable
as bool,reference: freezed == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String?,autoId: freezed == autoId ? _self.autoId : autoId // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of WorkspaceEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HeadlineMagnitudeCopyWith<$Res>? get magnitude {
    if (_self.magnitude == null) {
    return null;
  }

  return $HeadlineMagnitudeCopyWith<$Res>(_self.magnitude!, (value) {
    return _then(_self.copyWith(magnitude: value));
  });
}
}

// dart format on
