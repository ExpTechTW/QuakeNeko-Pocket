// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'monitor.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MonitorSettings {

 double get stepS; double get windowS; double get notifyMagnitude; bool get sound; bool get popup; bool get autostart; List<String> get exclude;
/// Create a copy of MonitorSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorSettingsCopyWith<MonitorSettings> get copyWith => _$MonitorSettingsCopyWithImpl<MonitorSettings>(this as MonitorSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonitorSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorSettings&&(identical(other.stepS, _this.stepS) || other.stepS == _this.stepS)&&(identical(other.windowS, _this.windowS) || other.windowS == _this.windowS)&&(identical(other.notifyMagnitude, _this.notifyMagnitude) || other.notifyMagnitude == _this.notifyMagnitude)&&(identical(other.sound, _this.sound) || other.sound == _this.sound)&&(identical(other.popup, _this.popup) || other.popup == _this.popup)&&(identical(other.autostart, _this.autostart) || other.autostart == _this.autostart)&&const DeepCollectionEquality().equals(other.exclude, _this.exclude));
}


@override
int get hashCode {
  final _this = this as MonitorSettings;
  return Object.hash(runtimeType,_this.stepS,_this.windowS,_this.notifyMagnitude,_this.sound,_this.popup,_this.autostart,const DeepCollectionEquality().hash(_this.exclude));
}

@override
String toString() {
  final _this = this as MonitorSettings;
  return 'MonitorSettings(stepS: ${_this.stepS}, windowS: ${_this.windowS}, notifyMagnitude: ${_this.notifyMagnitude}, sound: ${_this.sound}, popup: ${_this.popup}, autostart: ${_this.autostart}, exclude: ${_this.exclude})';
}


}

/// @nodoc
abstract mixin class $MonitorSettingsCopyWith<$Res>  {
  factory $MonitorSettingsCopyWith(MonitorSettings value, $Res Function(MonitorSettings) _then) = _$MonitorSettingsCopyWithImpl;
@useResult
$Res call({
 double stepS, double windowS, double notifyMagnitude, bool sound, bool popup, bool autostart, List<String> exclude
});




}
/// @nodoc
class _$MonitorSettingsCopyWithImpl<$Res>
    implements $MonitorSettingsCopyWith<$Res> {
  _$MonitorSettingsCopyWithImpl(this._self, this._then);

  final MonitorSettings _self;
  final $Res Function(MonitorSettings) _then;

/// Create a copy of MonitorSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepS = null,Object? windowS = null,Object? notifyMagnitude = null,Object? sound = null,Object? popup = null,Object? autostart = null,Object? exclude = null,}) {
  return _then(MonitorSettings(
stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as double,windowS: null == windowS ? _self.windowS : windowS // ignore: cast_nullable_to_non_nullable
as double,notifyMagnitude: null == notifyMagnitude ? _self.notifyMagnitude : notifyMagnitude // ignore: cast_nullable_to_non_nullable
as double,sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,popup: null == popup ? _self.popup : popup // ignore: cast_nullable_to_non_nullable
as bool,autostart: null == autostart ? _self.autostart : autostart // ignore: cast_nullable_to_non_nullable
as bool,exclude: null == exclude ? _self.exclude : exclude // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MonitorSettings].
extension MonitorSettingsPatterns on MonitorSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorSettings value)  $default,){
final _that = this;
switch (_that) {
case _MonitorSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorSettings value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double stepS,  double windowS,  double notifyMagnitude,  bool sound,  bool popup,  bool autostart,  List<String> exclude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorSettings() when $default != null:
return $default(_that.stepS,_that.windowS,_that.notifyMagnitude,_that.sound,_that.popup,_that.autostart,_that.exclude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double stepS,  double windowS,  double notifyMagnitude,  bool sound,  bool popup,  bool autostart,  List<String> exclude)  $default,) {final _that = this;
switch (_that) {
case _MonitorSettings():
return $default(_that.stepS,_that.windowS,_that.notifyMagnitude,_that.sound,_that.popup,_that.autostart,_that.exclude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double stepS,  double windowS,  double notifyMagnitude,  bool sound,  bool popup,  bool autostart,  List<String> exclude)?  $default,) {final _that = this;
switch (_that) {
case _MonitorSettings() when $default != null:
return $default(_that.stepS,_that.windowS,_that.notifyMagnitude,_that.sound,_that.popup,_that.autostart,_that.exclude);case _:
  return null;

}
}

}

/// @nodoc


class _MonitorSettings extends MonitorSettings {
  const _MonitorSettings({this.stepS = 30, this.windowS = 300, this.notifyMagnitude = 3, this.sound = true, this.popup = true, this.autostart = true, this.exclude = const <String>[]}): super._();
  

@override@JsonKey() final  double stepS;
@override@JsonKey() final  double windowS;
@override@JsonKey() final  double notifyMagnitude;
@override@JsonKey() final  bool sound;
@override@JsonKey() final  bool popup;
@override@JsonKey() final  bool autostart;
@override@JsonKey() final  List<String> exclude;

/// Create a copy of MonitorSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorSettingsCopyWith<_MonitorSettings> get copyWith => __$MonitorSettingsCopyWithImpl<_MonitorSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorSettings&&(identical(other.stepS, stepS) || other.stepS == stepS)&&(identical(other.windowS, windowS) || other.windowS == windowS)&&(identical(other.notifyMagnitude, notifyMagnitude) || other.notifyMagnitude == notifyMagnitude)&&(identical(other.sound, sound) || other.sound == sound)&&(identical(other.popup, popup) || other.popup == popup)&&(identical(other.autostart, autostart) || other.autostart == autostart)&&const DeepCollectionEquality().equals(other.exclude, exclude));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stepS,windowS,notifyMagnitude,sound,popup,autostart,const DeepCollectionEquality().hash(exclude));
}

@override
String toString() {
    return 'MonitorSettings(stepS: $stepS, windowS: $windowS, notifyMagnitude: $notifyMagnitude, sound: $sound, popup: $popup, autostart: $autostart, exclude: $exclude)';
}


}

/// @nodoc
abstract mixin class _$MonitorSettingsCopyWith<$Res> implements $MonitorSettingsCopyWith<$Res> {
  factory _$MonitorSettingsCopyWith(_MonitorSettings value, $Res Function(_MonitorSettings) _then) = __$MonitorSettingsCopyWithImpl;
@override @useResult
$Res call({
 double stepS, double windowS, double notifyMagnitude, bool sound, bool popup, bool autostart, List<String> exclude
});




}
/// @nodoc
class __$MonitorSettingsCopyWithImpl<$Res>
    implements _$MonitorSettingsCopyWith<$Res> {
  __$MonitorSettingsCopyWithImpl(this._self, this._then);

  final _MonitorSettings _self;
  final $Res Function(_MonitorSettings) _then;

/// Create a copy of MonitorSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepS = null,Object? windowS = null,Object? notifyMagnitude = null,Object? sound = null,Object? popup = null,Object? autostart = null,Object? exclude = null,}) {
  return _then(_MonitorSettings(
stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as double,windowS: null == windowS ? _self.windowS : windowS // ignore: cast_nullable_to_non_nullable
as double,notifyMagnitude: null == notifyMagnitude ? _self.notifyMagnitude : notifyMagnitude // ignore: cast_nullable_to_non_nullable
as double,sound: null == sound ? _self.sound : sound // ignore: cast_nullable_to_non_nullable
as bool,popup: null == popup ? _self.popup : popup // ignore: cast_nullable_to_non_nullable
as bool,autostart: null == autostart ? _self.autostart : autostart // ignore: cast_nullable_to_non_nullable
as bool,exclude: null == exclude ? _self.exclude : exclude // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$MonitorReplay {

 double get t0; double get t1; double get now;
/// Create a copy of MonitorReplay
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorReplayCopyWith<MonitorReplay> get copyWith => _$MonitorReplayCopyWithImpl<MonitorReplay>(this as MonitorReplay, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonitorReplay;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorReplay&&(identical(other.t0, _this.t0) || other.t0 == _this.t0)&&(identical(other.t1, _this.t1) || other.t1 == _this.t1)&&(identical(other.now, _this.now) || other.now == _this.now));
}


@override
int get hashCode {
  final _this = this as MonitorReplay;
  return Object.hash(runtimeType,_this.t0,_this.t1,_this.now);
}

@override
String toString() {
  final _this = this as MonitorReplay;
  return 'MonitorReplay(t0: ${_this.t0}, t1: ${_this.t1}, now: ${_this.now})';
}


}

/// @nodoc
abstract mixin class $MonitorReplayCopyWith<$Res>  {
  factory $MonitorReplayCopyWith(MonitorReplay value, $Res Function(MonitorReplay) _then) = _$MonitorReplayCopyWithImpl;
@useResult
$Res call({
 double t0, double t1, double now
});




}
/// @nodoc
class _$MonitorReplayCopyWithImpl<$Res>
    implements $MonitorReplayCopyWith<$Res> {
  _$MonitorReplayCopyWithImpl(this._self, this._then);

  final MonitorReplay _self;
  final $Res Function(MonitorReplay) _then;

/// Create a copy of MonitorReplay
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? t0 = null,Object? t1 = null,Object? now = null,}) {
  return _then(MonitorReplay(
t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MonitorReplay].
extension MonitorReplayPatterns on MonitorReplay {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorReplay value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorReplay() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorReplay value)  $default,){
final _that = this;
switch (_that) {
case _MonitorReplay():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorReplay value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorReplay() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double t0,  double t1,  double now)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorReplay() when $default != null:
return $default(_that.t0,_that.t1,_that.now);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double t0,  double t1,  double now)  $default,) {final _that = this;
switch (_that) {
case _MonitorReplay():
return $default(_that.t0,_that.t1,_that.now);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double t0,  double t1,  double now)?  $default,) {final _that = this;
switch (_that) {
case _MonitorReplay() when $default != null:
return $default(_that.t0,_that.t1,_that.now);case _:
  return null;

}
}

}

/// @nodoc


class _MonitorReplay implements MonitorReplay {
  const _MonitorReplay({required this.t0, required this.t1, required this.now});
  

@override final  double t0;
@override final  double t1;
@override final  double now;

/// Create a copy of MonitorReplay
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorReplayCopyWith<_MonitorReplay> get copyWith => __$MonitorReplayCopyWithImpl<_MonitorReplay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorReplay&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1)&&(identical(other.now, now) || other.now == now));
}


@override
int get hashCode {
    return Object.hash(runtimeType,t0,t1,now);
}

@override
String toString() {
    return 'MonitorReplay(t0: $t0, t1: $t1, now: $now)';
}


}

/// @nodoc
abstract mixin class _$MonitorReplayCopyWith<$Res> implements $MonitorReplayCopyWith<$Res> {
  factory _$MonitorReplayCopyWith(_MonitorReplay value, $Res Function(_MonitorReplay) _then) = __$MonitorReplayCopyWithImpl;
@override @useResult
$Res call({
 double t0, double t1, double now
});




}
/// @nodoc
class __$MonitorReplayCopyWithImpl<$Res>
    implements _$MonitorReplayCopyWith<$Res> {
  __$MonitorReplayCopyWithImpl(this._self, this._then);

  final _MonitorReplay _self;
  final $Res Function(_MonitorReplay) _then;

/// Create a copy of MonitorReplay
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? t0 = null,Object? t1 = null,Object? now = null,}) {
  return _then(_MonitorReplay(
t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,now: null == now ? _self.now : now // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$TeleseismItem {

 int get id; double get originTime; double get lat; double get lon; double get depthKm; double get distanceKm; int get nStations; double get rmsS; double? get pAtNetwork; double? get sAtNetwork; double get detectedAt; double get activeUntil;
/// Create a copy of TeleseismItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeleseismItemCopyWith<TeleseismItem> get copyWith => _$TeleseismItemCopyWithImpl<TeleseismItem>(this as TeleseismItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TeleseismItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeleseismItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.originTime, _this.originTime) || other.originTime == _this.originTime)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&(identical(other.nStations, _this.nStations) || other.nStations == _this.nStations)&&(identical(other.rmsS, _this.rmsS) || other.rmsS == _this.rmsS)&&(identical(other.pAtNetwork, _this.pAtNetwork) || other.pAtNetwork == _this.pAtNetwork)&&(identical(other.sAtNetwork, _this.sAtNetwork) || other.sAtNetwork == _this.sAtNetwork)&&(identical(other.detectedAt, _this.detectedAt) || other.detectedAt == _this.detectedAt)&&(identical(other.activeUntil, _this.activeUntil) || other.activeUntil == _this.activeUntil));
}


@override
int get hashCode {
  final _this = this as TeleseismItem;
  return Object.hash(runtimeType,_this.id,_this.originTime,_this.lat,_this.lon,_this.depthKm,_this.distanceKm,_this.nStations,_this.rmsS,_this.pAtNetwork,_this.sAtNetwork,_this.detectedAt,_this.activeUntil);
}

@override
String toString() {
  final _this = this as TeleseismItem;
  return 'TeleseismItem(id: ${_this.id}, originTime: ${_this.originTime}, lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, distanceKm: ${_this.distanceKm}, nStations: ${_this.nStations}, rmsS: ${_this.rmsS}, pAtNetwork: ${_this.pAtNetwork}, sAtNetwork: ${_this.sAtNetwork}, detectedAt: ${_this.detectedAt}, activeUntil: ${_this.activeUntil})';
}


}

/// @nodoc
abstract mixin class $TeleseismItemCopyWith<$Res>  {
  factory $TeleseismItemCopyWith(TeleseismItem value, $Res Function(TeleseismItem) _then) = _$TeleseismItemCopyWithImpl;
@useResult
$Res call({
 int id, double originTime, double lat, double lon, double depthKm, double distanceKm, int nStations, double rmsS, double? pAtNetwork, double? sAtNetwork, double detectedAt, double activeUntil
});




}
/// @nodoc
class _$TeleseismItemCopyWithImpl<$Res>
    implements $TeleseismItemCopyWith<$Res> {
  _$TeleseismItemCopyWithImpl(this._self, this._then);

  final TeleseismItem _self;
  final $Res Function(TeleseismItem) _then;

/// Create a copy of TeleseismItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? originTime = null,Object? lat = null,Object? lon = null,Object? depthKm = null,Object? distanceKm = null,Object? nStations = null,Object? rmsS = null,Object? pAtNetwork = freezed,Object? sAtNetwork = freezed,Object? detectedAt = null,Object? activeUntil = null,}) {
  return _then(TeleseismItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,originTime: null == originTime ? _self.originTime : originTime // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,rmsS: null == rmsS ? _self.rmsS : rmsS // ignore: cast_nullable_to_non_nullable
as double,pAtNetwork: freezed == pAtNetwork ? _self.pAtNetwork : pAtNetwork // ignore: cast_nullable_to_non_nullable
as double?,sAtNetwork: freezed == sAtNetwork ? _self.sAtNetwork : sAtNetwork // ignore: cast_nullable_to_non_nullable
as double?,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as double,activeUntil: null == activeUntil ? _self.activeUntil : activeUntil // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TeleseismItem].
extension TeleseismItemPatterns on TeleseismItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeleseismItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeleseismItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeleseismItem value)  $default,){
final _that = this;
switch (_that) {
case _TeleseismItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeleseismItem value)?  $default,){
final _that = this;
switch (_that) {
case _TeleseismItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  double originTime,  double lat,  double lon,  double depthKm,  double distanceKm,  int nStations,  double rmsS,  double? pAtNetwork,  double? sAtNetwork,  double detectedAt,  double activeUntil)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeleseismItem() when $default != null:
return $default(_that.id,_that.originTime,_that.lat,_that.lon,_that.depthKm,_that.distanceKm,_that.nStations,_that.rmsS,_that.pAtNetwork,_that.sAtNetwork,_that.detectedAt,_that.activeUntil);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  double originTime,  double lat,  double lon,  double depthKm,  double distanceKm,  int nStations,  double rmsS,  double? pAtNetwork,  double? sAtNetwork,  double detectedAt,  double activeUntil)  $default,) {final _that = this;
switch (_that) {
case _TeleseismItem():
return $default(_that.id,_that.originTime,_that.lat,_that.lon,_that.depthKm,_that.distanceKm,_that.nStations,_that.rmsS,_that.pAtNetwork,_that.sAtNetwork,_that.detectedAt,_that.activeUntil);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  double originTime,  double lat,  double lon,  double depthKm,  double distanceKm,  int nStations,  double rmsS,  double? pAtNetwork,  double? sAtNetwork,  double detectedAt,  double activeUntil)?  $default,) {final _that = this;
switch (_that) {
case _TeleseismItem() when $default != null:
return $default(_that.id,_that.originTime,_that.lat,_that.lon,_that.depthKm,_that.distanceKm,_that.nStations,_that.rmsS,_that.pAtNetwork,_that.sAtNetwork,_that.detectedAt,_that.activeUntil);case _:
  return null;

}
}

}

/// @nodoc


class _TeleseismItem implements TeleseismItem {
  const _TeleseismItem({required this.id, required this.originTime, required this.lat, required this.lon, required this.depthKm, required this.distanceKm, required this.nStations, required this.rmsS, required this.pAtNetwork, required this.sAtNetwork, required this.detectedAt, required this.activeUntil});
  

@override final  int id;
@override final  double originTime;
@override final  double lat;
@override final  double lon;
@override final  double depthKm;
@override final  double distanceKm;
@override final  int nStations;
@override final  double rmsS;
@override final  double? pAtNetwork;
@override final  double? sAtNetwork;
@override final  double detectedAt;
@override final  double activeUntil;

/// Create a copy of TeleseismItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeleseismItemCopyWith<_TeleseismItem> get copyWith => __$TeleseismItemCopyWithImpl<_TeleseismItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeleseismItem&&(identical(other.id, id) || other.id == id)&&(identical(other.originTime, originTime) || other.originTime == originTime)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.nStations, nStations) || other.nStations == nStations)&&(identical(other.rmsS, rmsS) || other.rmsS == rmsS)&&(identical(other.pAtNetwork, pAtNetwork) || other.pAtNetwork == pAtNetwork)&&(identical(other.sAtNetwork, sAtNetwork) || other.sAtNetwork == sAtNetwork)&&(identical(other.detectedAt, detectedAt) || other.detectedAt == detectedAt)&&(identical(other.activeUntil, activeUntil) || other.activeUntil == activeUntil));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,originTime,lat,lon,depthKm,distanceKm,nStations,rmsS,pAtNetwork,sAtNetwork,detectedAt,activeUntil);
}

@override
String toString() {
    return 'TeleseismItem(id: $id, originTime: $originTime, lat: $lat, lon: $lon, depthKm: $depthKm, distanceKm: $distanceKm, nStations: $nStations, rmsS: $rmsS, pAtNetwork: $pAtNetwork, sAtNetwork: $sAtNetwork, detectedAt: $detectedAt, activeUntil: $activeUntil)';
}


}

/// @nodoc
abstract mixin class _$TeleseismItemCopyWith<$Res> implements $TeleseismItemCopyWith<$Res> {
  factory _$TeleseismItemCopyWith(_TeleseismItem value, $Res Function(_TeleseismItem) _then) = __$TeleseismItemCopyWithImpl;
@override @useResult
$Res call({
 int id, double originTime, double lat, double lon, double depthKm, double distanceKm, int nStations, double rmsS, double? pAtNetwork, double? sAtNetwork, double detectedAt, double activeUntil
});




}
/// @nodoc
class __$TeleseismItemCopyWithImpl<$Res>
    implements _$TeleseismItemCopyWith<$Res> {
  __$TeleseismItemCopyWithImpl(this._self, this._then);

  final _TeleseismItem _self;
  final $Res Function(_TeleseismItem) _then;

/// Create a copy of TeleseismItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? originTime = null,Object? lat = null,Object? lon = null,Object? depthKm = null,Object? distanceKm = null,Object? nStations = null,Object? rmsS = null,Object? pAtNetwork = freezed,Object? sAtNetwork = freezed,Object? detectedAt = null,Object? activeUntil = null,}) {
  return _then(_TeleseismItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,originTime: null == originTime ? _self.originTime : originTime // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,nStations: null == nStations ? _self.nStations : nStations // ignore: cast_nullable_to_non_nullable
as int,rmsS: null == rmsS ? _self.rmsS : rmsS // ignore: cast_nullable_to_non_nullable
as double,pAtNetwork: freezed == pAtNetwork ? _self.pAtNetwork : pAtNetwork // ignore: cast_nullable_to_non_nullable
as double?,sAtNetwork: freezed == sAtNetwork ? _self.sAtNetwork : sAtNetwork // ignore: cast_nullable_to_non_nullable
as double?,detectedAt: null == detectedAt ? _self.detectedAt : detectedAt // ignore: cast_nullable_to_non_nullable
as double,activeUntil: null == activeUntil ? _self.activeUntil : activeUntil // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$MonitorView {

 MonitorState get state; bool get busy; int get stationsLive; int get stationsTotal; double? get lastCycleAt; double? get cycleMs; double? get lagS; int get picks10m; int get eventsToday; String? get error; MonitorReplay? get replay; List<TeleseismItem> get teleseisms;
/// Create a copy of MonitorView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorViewCopyWith<MonitorView> get copyWith => _$MonitorViewCopyWithImpl<MonitorView>(this as MonitorView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonitorView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorView&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.stationsLive, _this.stationsLive) || other.stationsLive == _this.stationsLive)&&(identical(other.stationsTotal, _this.stationsTotal) || other.stationsTotal == _this.stationsTotal)&&(identical(other.lastCycleAt, _this.lastCycleAt) || other.lastCycleAt == _this.lastCycleAt)&&(identical(other.cycleMs, _this.cycleMs) || other.cycleMs == _this.cycleMs)&&(identical(other.lagS, _this.lagS) || other.lagS == _this.lagS)&&(identical(other.picks10m, _this.picks10m) || other.picks10m == _this.picks10m)&&(identical(other.eventsToday, _this.eventsToday) || other.eventsToday == _this.eventsToday)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.replay, _this.replay) || other.replay == _this.replay)&&const DeepCollectionEquality().equals(other.teleseisms, _this.teleseisms));
}


@override
int get hashCode {
  final _this = this as MonitorView;
  return Object.hash(runtimeType,_this.state,_this.busy,_this.stationsLive,_this.stationsTotal,_this.lastCycleAt,_this.cycleMs,_this.lagS,_this.picks10m,_this.eventsToday,_this.error,_this.replay,const DeepCollectionEquality().hash(_this.teleseisms));
}

@override
String toString() {
  final _this = this as MonitorView;
  return 'MonitorView(state: ${_this.state}, busy: ${_this.busy}, stationsLive: ${_this.stationsLive}, stationsTotal: ${_this.stationsTotal}, lastCycleAt: ${_this.lastCycleAt}, cycleMs: ${_this.cycleMs}, lagS: ${_this.lagS}, picks10m: ${_this.picks10m}, eventsToday: ${_this.eventsToday}, error: ${_this.error}, replay: ${_this.replay}, teleseisms: ${_this.teleseisms})';
}


}

/// @nodoc
abstract mixin class $MonitorViewCopyWith<$Res>  {
  factory $MonitorViewCopyWith(MonitorView value, $Res Function(MonitorView) _then) = _$MonitorViewCopyWithImpl;
@useResult
$Res call({
 MonitorState state, bool busy, int stationsLive, int stationsTotal, double? lastCycleAt, double? cycleMs, double? lagS, int picks10m, int eventsToday, String? error, MonitorReplay? replay, List<TeleseismItem> teleseisms
});


$MonitorReplayCopyWith<$Res>? get replay;

}
/// @nodoc
class _$MonitorViewCopyWithImpl<$Res>
    implements $MonitorViewCopyWith<$Res> {
  _$MonitorViewCopyWithImpl(this._self, this._then);

  final MonitorView _self;
  final $Res Function(MonitorView) _then;

/// Create a copy of MonitorView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? busy = null,Object? stationsLive = null,Object? stationsTotal = null,Object? lastCycleAt = freezed,Object? cycleMs = freezed,Object? lagS = freezed,Object? picks10m = null,Object? eventsToday = null,Object? error = freezed,Object? replay = freezed,Object? teleseisms = null,}) {
  return _then(MonitorView(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MonitorState,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,stationsLive: null == stationsLive ? _self.stationsLive : stationsLive // ignore: cast_nullable_to_non_nullable
as int,stationsTotal: null == stationsTotal ? _self.stationsTotal : stationsTotal // ignore: cast_nullable_to_non_nullable
as int,lastCycleAt: freezed == lastCycleAt ? _self.lastCycleAt : lastCycleAt // ignore: cast_nullable_to_non_nullable
as double?,cycleMs: freezed == cycleMs ? _self.cycleMs : cycleMs // ignore: cast_nullable_to_non_nullable
as double?,lagS: freezed == lagS ? _self.lagS : lagS // ignore: cast_nullable_to_non_nullable
as double?,picks10m: null == picks10m ? _self.picks10m : picks10m // ignore: cast_nullable_to_non_nullable
as int,eventsToday: null == eventsToday ? _self.eventsToday : eventsToday // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,replay: freezed == replay ? _self.replay : replay // ignore: cast_nullable_to_non_nullable
as MonitorReplay?,teleseisms: null == teleseisms ? _self.teleseisms : teleseisms // ignore: cast_nullable_to_non_nullable
as List<TeleseismItem>,
  ));
}
/// Create a copy of MonitorView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorReplayCopyWith<$Res>? get replay {
    if (_self.replay == null) {
    return null;
  }

  return $MonitorReplayCopyWith<$Res>(_self.replay!, (value) {
    return _then(_self.copyWith(replay: value));
  });
}
}


/// Adds pattern-matching-related methods to [MonitorView].
extension MonitorViewPatterns on MonitorView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorView value)  $default,){
final _that = this;
switch (_that) {
case _MonitorView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorView value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MonitorState state,  bool busy,  int stationsLive,  int stationsTotal,  double? lastCycleAt,  double? cycleMs,  double? lagS,  int picks10m,  int eventsToday,  String? error,  MonitorReplay? replay,  List<TeleseismItem> teleseisms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorView() when $default != null:
return $default(_that.state,_that.busy,_that.stationsLive,_that.stationsTotal,_that.lastCycleAt,_that.cycleMs,_that.lagS,_that.picks10m,_that.eventsToday,_that.error,_that.replay,_that.teleseisms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MonitorState state,  bool busy,  int stationsLive,  int stationsTotal,  double? lastCycleAt,  double? cycleMs,  double? lagS,  int picks10m,  int eventsToday,  String? error,  MonitorReplay? replay,  List<TeleseismItem> teleseisms)  $default,) {final _that = this;
switch (_that) {
case _MonitorView():
return $default(_that.state,_that.busy,_that.stationsLive,_that.stationsTotal,_that.lastCycleAt,_that.cycleMs,_that.lagS,_that.picks10m,_that.eventsToday,_that.error,_that.replay,_that.teleseisms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MonitorState state,  bool busy,  int stationsLive,  int stationsTotal,  double? lastCycleAt,  double? cycleMs,  double? lagS,  int picks10m,  int eventsToday,  String? error,  MonitorReplay? replay,  List<TeleseismItem> teleseisms)?  $default,) {final _that = this;
switch (_that) {
case _MonitorView() when $default != null:
return $default(_that.state,_that.busy,_that.stationsLive,_that.stationsTotal,_that.lastCycleAt,_that.cycleMs,_that.lagS,_that.picks10m,_that.eventsToday,_that.error,_that.replay,_that.teleseisms);case _:
  return null;

}
}

}

/// @nodoc


class _MonitorView implements MonitorView {
  const _MonitorView({required this.state, required this.busy, required this.stationsLive, required this.stationsTotal, required this.lastCycleAt, required this.cycleMs, required this.lagS, required this.picks10m, required this.eventsToday, required this.error, required this.replay, required this.teleseisms});
  

@override final  MonitorState state;
@override final  bool busy;
@override final  int stationsLive;
@override final  int stationsTotal;
@override final  double? lastCycleAt;
@override final  double? cycleMs;
@override final  double? lagS;
@override final  int picks10m;
@override final  int eventsToday;
@override final  String? error;
@override final  MonitorReplay? replay;
@override final  List<TeleseismItem> teleseisms;

/// Create a copy of MonitorView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorViewCopyWith<_MonitorView> get copyWith => __$MonitorViewCopyWithImpl<_MonitorView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorView&&(identical(other.state, state) || other.state == state)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.stationsLive, stationsLive) || other.stationsLive == stationsLive)&&(identical(other.stationsTotal, stationsTotal) || other.stationsTotal == stationsTotal)&&(identical(other.lastCycleAt, lastCycleAt) || other.lastCycleAt == lastCycleAt)&&(identical(other.cycleMs, cycleMs) || other.cycleMs == cycleMs)&&(identical(other.lagS, lagS) || other.lagS == lagS)&&(identical(other.picks10m, picks10m) || other.picks10m == picks10m)&&(identical(other.eventsToday, eventsToday) || other.eventsToday == eventsToday)&&(identical(other.error, error) || other.error == error)&&(identical(other.replay, replay) || other.replay == replay)&&const DeepCollectionEquality().equals(other.teleseisms, teleseisms));
}


@override
int get hashCode {
    return Object.hash(runtimeType,state,busy,stationsLive,stationsTotal,lastCycleAt,cycleMs,lagS,picks10m,eventsToday,error,replay,const DeepCollectionEquality().hash(teleseisms));
}

@override
String toString() {
    return 'MonitorView(state: $state, busy: $busy, stationsLive: $stationsLive, stationsTotal: $stationsTotal, lastCycleAt: $lastCycleAt, cycleMs: $cycleMs, lagS: $lagS, picks10m: $picks10m, eventsToday: $eventsToday, error: $error, replay: $replay, teleseisms: $teleseisms)';
}


}

/// @nodoc
abstract mixin class _$MonitorViewCopyWith<$Res> implements $MonitorViewCopyWith<$Res> {
  factory _$MonitorViewCopyWith(_MonitorView value, $Res Function(_MonitorView) _then) = __$MonitorViewCopyWithImpl;
@override @useResult
$Res call({
 MonitorState state, bool busy, int stationsLive, int stationsTotal, double? lastCycleAt, double? cycleMs, double? lagS, int picks10m, int eventsToday, String? error, MonitorReplay? replay, List<TeleseismItem> teleseisms
});


@override $MonitorReplayCopyWith<$Res>? get replay;

}
/// @nodoc
class __$MonitorViewCopyWithImpl<$Res>
    implements _$MonitorViewCopyWith<$Res> {
  __$MonitorViewCopyWithImpl(this._self, this._then);

  final _MonitorView _self;
  final $Res Function(_MonitorView) _then;

/// Create a copy of MonitorView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? busy = null,Object? stationsLive = null,Object? stationsTotal = null,Object? lastCycleAt = freezed,Object? cycleMs = freezed,Object? lagS = freezed,Object? picks10m = null,Object? eventsToday = null,Object? error = freezed,Object? replay = freezed,Object? teleseisms = null,}) {
  return _then(_MonitorView(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as MonitorState,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,stationsLive: null == stationsLive ? _self.stationsLive : stationsLive // ignore: cast_nullable_to_non_nullable
as int,stationsTotal: null == stationsTotal ? _self.stationsTotal : stationsTotal // ignore: cast_nullable_to_non_nullable
as int,lastCycleAt: freezed == lastCycleAt ? _self.lastCycleAt : lastCycleAt // ignore: cast_nullable_to_non_nullable
as double?,cycleMs: freezed == cycleMs ? _self.cycleMs : cycleMs // ignore: cast_nullable_to_non_nullable
as double?,lagS: freezed == lagS ? _self.lagS : lagS // ignore: cast_nullable_to_non_nullable
as double?,picks10m: null == picks10m ? _self.picks10m : picks10m // ignore: cast_nullable_to_non_nullable
as int,eventsToday: null == eventsToday ? _self.eventsToday : eventsToday // ignore: cast_nullable_to_non_nullable
as int,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,replay: freezed == replay ? _self.replay : replay // ignore: cast_nullable_to_non_nullable
as MonitorReplay?,teleseisms: null == teleseisms ? _self.teleseisms : teleseisms // ignore: cast_nullable_to_non_nullable
as List<TeleseismItem>,
  ));
}

/// Create a copy of MonitorView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorReplayCopyWith<$Res>? get replay {
    if (_self.replay == null) {
    return null;
  }

  return $MonitorReplayCopyWith<$Res>(_self.replay!, (value) {
    return _then(_self.copyWith(replay: value));
  });
}
}

/// @nodoc
mixin _$MonitorScanView {

 double get t0; double get t1; List<ProgressRow> get rows;
/// Create a copy of MonitorScanView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorScanViewCopyWith<MonitorScanView> get copyWith => _$MonitorScanViewCopyWithImpl<MonitorScanView>(this as MonitorScanView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonitorScanView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorScanView&&(identical(other.t0, _this.t0) || other.t0 == _this.t0)&&(identical(other.t1, _this.t1) || other.t1 == _this.t1)&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}


@override
int get hashCode {
  final _this = this as MonitorScanView;
  return Object.hash(runtimeType,_this.t0,_this.t1,const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as MonitorScanView;
  return 'MonitorScanView(t0: ${_this.t0}, t1: ${_this.t1}, rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $MonitorScanViewCopyWith<$Res>  {
  factory $MonitorScanViewCopyWith(MonitorScanView value, $Res Function(MonitorScanView) _then) = _$MonitorScanViewCopyWithImpl;
@useResult
$Res call({
 double t0, double t1, List<ProgressRow> rows
});




}
/// @nodoc
class _$MonitorScanViewCopyWithImpl<$Res>
    implements $MonitorScanViewCopyWith<$Res> {
  _$MonitorScanViewCopyWithImpl(this._self, this._then);

  final MonitorScanView _self;
  final $Res Function(MonitorScanView) _then;

/// Create a copy of MonitorScanView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? t0 = null,Object? t1 = null,Object? rows = null,}) {
  return _then(MonitorScanView(
t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProgressRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [MonitorScanView].
extension MonitorScanViewPatterns on MonitorScanView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorScanView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorScanView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorScanView value)  $default,){
final _that = this;
switch (_that) {
case _MonitorScanView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorScanView value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorScanView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double t0,  double t1,  List<ProgressRow> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorScanView() when $default != null:
return $default(_that.t0,_that.t1,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double t0,  double t1,  List<ProgressRow> rows)  $default,) {final _that = this;
switch (_that) {
case _MonitorScanView():
return $default(_that.t0,_that.t1,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double t0,  double t1,  List<ProgressRow> rows)?  $default,) {final _that = this;
switch (_that) {
case _MonitorScanView() when $default != null:
return $default(_that.t0,_that.t1,_that.rows);case _:
  return null;

}
}

}

/// @nodoc


class _MonitorScanView implements MonitorScanView {
  const _MonitorScanView({required this.t0, required this.t1, required this.rows});
  

@override final  double t0;
@override final  double t1;
@override final  List<ProgressRow> rows;

/// Create a copy of MonitorScanView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorScanViewCopyWith<_MonitorScanView> get copyWith => __$MonitorScanViewCopyWithImpl<_MonitorScanView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorScanView&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1)&&const DeepCollectionEquality().equals(other.rows, rows));
}


@override
int get hashCode {
    return Object.hash(runtimeType,t0,t1,const DeepCollectionEquality().hash(rows));
}

@override
String toString() {
    return 'MonitorScanView(t0: $t0, t1: $t1, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$MonitorScanViewCopyWith<$Res> implements $MonitorScanViewCopyWith<$Res> {
  factory _$MonitorScanViewCopyWith(_MonitorScanView value, $Res Function(_MonitorScanView) _then) = __$MonitorScanViewCopyWithImpl;
@override @useResult
$Res call({
 double t0, double t1, List<ProgressRow> rows
});




}
/// @nodoc
class __$MonitorScanViewCopyWithImpl<$Res>
    implements _$MonitorScanViewCopyWith<$Res> {
  __$MonitorScanViewCopyWithImpl(this._self, this._then);

  final _MonitorScanView _self;
  final $Res Function(_MonitorScanView) _then;

/// Create a copy of MonitorScanView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? t0 = null,Object? t1 = null,Object? rows = null,}) {
  return _then(_MonitorScanView(
t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProgressRow>,
  ));
}


}

/// @nodoc
mixin _$MonitorPickItem {

 String get id; String get nslc; String get phase; double get time; double? get probability; String get method; String? get autoId;
/// Create a copy of MonitorPickItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorPickItemCopyWith<MonitorPickItem> get copyWith => _$MonitorPickItemCopyWithImpl<MonitorPickItem>(this as MonitorPickItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonitorPickItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorPickItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.probability, _this.probability) || other.probability == _this.probability)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.autoId, _this.autoId) || other.autoId == _this.autoId));
}


@override
int get hashCode {
  final _this = this as MonitorPickItem;
  return Object.hash(runtimeType,_this.id,_this.nslc,_this.phase,_this.time,_this.probability,_this.method,_this.autoId);
}

@override
String toString() {
  final _this = this as MonitorPickItem;
  return 'MonitorPickItem(id: ${_this.id}, nslc: ${_this.nslc}, phase: ${_this.phase}, time: ${_this.time}, probability: ${_this.probability}, method: ${_this.method}, autoId: ${_this.autoId})';
}


}

/// @nodoc
abstract mixin class $MonitorPickItemCopyWith<$Res>  {
  factory $MonitorPickItemCopyWith(MonitorPickItem value, $Res Function(MonitorPickItem) _then) = _$MonitorPickItemCopyWithImpl;
@useResult
$Res call({
 String id, String nslc, String phase, double time, double? probability, String method, String? autoId
});




}
/// @nodoc
class _$MonitorPickItemCopyWithImpl<$Res>
    implements $MonitorPickItemCopyWith<$Res> {
  _$MonitorPickItemCopyWithImpl(this._self, this._then);

  final MonitorPickItem _self;
  final $Res Function(MonitorPickItem) _then;

/// Create a copy of MonitorPickItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? nslc = null,Object? phase = null,Object? time = null,Object? probability = freezed,Object? method = null,Object? autoId = freezed,}) {
  return _then(MonitorPickItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,probability: freezed == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as double?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,autoId: freezed == autoId ? _self.autoId : autoId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MonitorPickItem].
extension MonitorPickItemPatterns on MonitorPickItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorPickItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorPickItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorPickItem value)  $default,){
final _that = this;
switch (_that) {
case _MonitorPickItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorPickItem value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorPickItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String nslc,  String phase,  double time,  double? probability,  String method,  String? autoId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorPickItem() when $default != null:
return $default(_that.id,_that.nslc,_that.phase,_that.time,_that.probability,_that.method,_that.autoId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String nslc,  String phase,  double time,  double? probability,  String method,  String? autoId)  $default,) {final _that = this;
switch (_that) {
case _MonitorPickItem():
return $default(_that.id,_that.nslc,_that.phase,_that.time,_that.probability,_that.method,_that.autoId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String nslc,  String phase,  double time,  double? probability,  String method,  String? autoId)?  $default,) {final _that = this;
switch (_that) {
case _MonitorPickItem() when $default != null:
return $default(_that.id,_that.nslc,_that.phase,_that.time,_that.probability,_that.method,_that.autoId);case _:
  return null;

}
}

}

/// @nodoc


class _MonitorPickItem implements MonitorPickItem {
  const _MonitorPickItem({required this.id, required this.nslc, required this.phase, required this.time, required this.probability, required this.method, required this.autoId});
  

@override final  String id;
@override final  String nslc;
@override final  String phase;
@override final  double time;
@override final  double? probability;
@override final  String method;
@override final  String? autoId;

/// Create a copy of MonitorPickItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorPickItemCopyWith<_MonitorPickItem> get copyWith => __$MonitorPickItemCopyWithImpl<_MonitorPickItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorPickItem&&(identical(other.id, id) || other.id == id)&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.time, time) || other.time == time)&&(identical(other.probability, probability) || other.probability == probability)&&(identical(other.method, method) || other.method == method)&&(identical(other.autoId, autoId) || other.autoId == autoId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,nslc,phase,time,probability,method,autoId);
}

@override
String toString() {
    return 'MonitorPickItem(id: $id, nslc: $nslc, phase: $phase, time: $time, probability: $probability, method: $method, autoId: $autoId)';
}


}

/// @nodoc
abstract mixin class _$MonitorPickItemCopyWith<$Res> implements $MonitorPickItemCopyWith<$Res> {
  factory _$MonitorPickItemCopyWith(_MonitorPickItem value, $Res Function(_MonitorPickItem) _then) = __$MonitorPickItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String nslc, String phase, double time, double? probability, String method, String? autoId
});




}
/// @nodoc
class __$MonitorPickItemCopyWithImpl<$Res>
    implements _$MonitorPickItemCopyWith<$Res> {
  __$MonitorPickItemCopyWithImpl(this._self, this._then);

  final _MonitorPickItem _self;
  final $Res Function(_MonitorPickItem) _then;

/// Create a copy of MonitorPickItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? nslc = null,Object? phase = null,Object? time = null,Object? probability = freezed,Object? method = null,Object? autoId = freezed,}) {
  return _then(_MonitorPickItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,probability: freezed == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as double?,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,autoId: freezed == autoId ? _self.autoId : autoId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ArrivalCircleItem {

 String get station; double get lat; double get lon; String get phase; double get distanceKm; double? get residual; double get radiusKm;
/// Create a copy of ArrivalCircleItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArrivalCircleItemCopyWith<ArrivalCircleItem> get copyWith => _$ArrivalCircleItemCopyWithImpl<ArrivalCircleItem>(this as ArrivalCircleItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ArrivalCircleItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArrivalCircleItem&&(identical(other.station, _this.station) || other.station == _this.station)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.distanceKm, _this.distanceKm) || other.distanceKm == _this.distanceKm)&&(identical(other.residual, _this.residual) || other.residual == _this.residual)&&(identical(other.radiusKm, _this.radiusKm) || other.radiusKm == _this.radiusKm));
}


@override
int get hashCode {
  final _this = this as ArrivalCircleItem;
  return Object.hash(runtimeType,_this.station,_this.lat,_this.lon,_this.phase,_this.distanceKm,_this.residual,_this.radiusKm);
}

@override
String toString() {
  final _this = this as ArrivalCircleItem;
  return 'ArrivalCircleItem(station: ${_this.station}, lat: ${_this.lat}, lon: ${_this.lon}, phase: ${_this.phase}, distanceKm: ${_this.distanceKm}, residual: ${_this.residual}, radiusKm: ${_this.radiusKm})';
}


}

/// @nodoc
abstract mixin class $ArrivalCircleItemCopyWith<$Res>  {
  factory $ArrivalCircleItemCopyWith(ArrivalCircleItem value, $Res Function(ArrivalCircleItem) _then) = _$ArrivalCircleItemCopyWithImpl;
@useResult
$Res call({
 String station, double lat, double lon, String phase, double distanceKm, double? residual, double radiusKm
});




}
/// @nodoc
class _$ArrivalCircleItemCopyWithImpl<$Res>
    implements $ArrivalCircleItemCopyWith<$Res> {
  _$ArrivalCircleItemCopyWithImpl(this._self, this._then);

  final ArrivalCircleItem _self;
  final $Res Function(ArrivalCircleItem) _then;

/// Create a copy of ArrivalCircleItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? station = null,Object? lat = null,Object? lon = null,Object? phase = null,Object? distanceKm = null,Object? residual = freezed,Object? radiusKm = null,}) {
  return _then(ArrivalCircleItem(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,residual: freezed == residual ? _self.residual : residual // ignore: cast_nullable_to_non_nullable
as double?,radiusKm: null == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ArrivalCircleItem].
extension ArrivalCircleItemPatterns on ArrivalCircleItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArrivalCircleItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArrivalCircleItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArrivalCircleItem value)  $default,){
final _that = this;
switch (_that) {
case _ArrivalCircleItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArrivalCircleItem value)?  $default,){
final _that = this;
switch (_that) {
case _ArrivalCircleItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String station,  double lat,  double lon,  String phase,  double distanceKm,  double? residual,  double radiusKm)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArrivalCircleItem() when $default != null:
return $default(_that.station,_that.lat,_that.lon,_that.phase,_that.distanceKm,_that.residual,_that.radiusKm);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String station,  double lat,  double lon,  String phase,  double distanceKm,  double? residual,  double radiusKm)  $default,) {final _that = this;
switch (_that) {
case _ArrivalCircleItem():
return $default(_that.station,_that.lat,_that.lon,_that.phase,_that.distanceKm,_that.residual,_that.radiusKm);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String station,  double lat,  double lon,  String phase,  double distanceKm,  double? residual,  double radiusKm)?  $default,) {final _that = this;
switch (_that) {
case _ArrivalCircleItem() when $default != null:
return $default(_that.station,_that.lat,_that.lon,_that.phase,_that.distanceKm,_that.residual,_that.radiusKm);case _:
  return null;

}
}

}

/// @nodoc


class _ArrivalCircleItem implements ArrivalCircleItem {
  const _ArrivalCircleItem({required this.station, required this.lat, required this.lon, required this.phase, required this.distanceKm, required this.residual, required this.radiusKm});
  

@override final  String station;
@override final  double lat;
@override final  double lon;
@override final  String phase;
@override final  double distanceKm;
@override final  double? residual;
@override final  double radiusKm;

/// Create a copy of ArrivalCircleItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArrivalCircleItemCopyWith<_ArrivalCircleItem> get copyWith => __$ArrivalCircleItemCopyWithImpl<_ArrivalCircleItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArrivalCircleItem&&(identical(other.station, station) || other.station == station)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.distanceKm, distanceKm) || other.distanceKm == distanceKm)&&(identical(other.residual, residual) || other.residual == residual)&&(identical(other.radiusKm, radiusKm) || other.radiusKm == radiusKm));
}


@override
int get hashCode {
    return Object.hash(runtimeType,station,lat,lon,phase,distanceKm,residual,radiusKm);
}

@override
String toString() {
    return 'ArrivalCircleItem(station: $station, lat: $lat, lon: $lon, phase: $phase, distanceKm: $distanceKm, residual: $residual, radiusKm: $radiusKm)';
}


}

/// @nodoc
abstract mixin class _$ArrivalCircleItemCopyWith<$Res> implements $ArrivalCircleItemCopyWith<$Res> {
  factory _$ArrivalCircleItemCopyWith(_ArrivalCircleItem value, $Res Function(_ArrivalCircleItem) _then) = __$ArrivalCircleItemCopyWithImpl;
@override @useResult
$Res call({
 String station, double lat, double lon, String phase, double distanceKm, double? residual, double radiusKm
});




}
/// @nodoc
class __$ArrivalCircleItemCopyWithImpl<$Res>
    implements _$ArrivalCircleItemCopyWith<$Res> {
  __$ArrivalCircleItemCopyWithImpl(this._self, this._then);

  final _ArrivalCircleItem _self;
  final $Res Function(_ArrivalCircleItem) _then;

/// Create a copy of ArrivalCircleItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? station = null,Object? lat = null,Object? lon = null,Object? phase = null,Object? distanceKm = null,Object? residual = freezed,Object? radiusKm = null,}) {
  return _then(_ArrivalCircleItem(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,distanceKm: null == distanceKm ? _self.distanceKm : distanceKm // ignore: cast_nullable_to_non_nullable
as double,residual: freezed == residual ? _self.residual : residual // ignore: cast_nullable_to_non_nullable
as double?,radiusKm: null == radiusKm ? _self.radiusKm : radiusKm // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$MonitorCirclesView {

 String get eventId; double get lat; double get lon; double get depthKm; double? get erhKm; List<ArrivalCircleItem> get circles; List<String> get magnitudeStations;
/// Create a copy of MonitorCirclesView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorCirclesViewCopyWith<MonitorCirclesView> get copyWith => _$MonitorCirclesViewCopyWithImpl<MonitorCirclesView>(this as MonitorCirclesView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonitorCirclesView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorCirclesView&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.erhKm, _this.erhKm) || other.erhKm == _this.erhKm)&&const DeepCollectionEquality().equals(other.circles, _this.circles)&&const DeepCollectionEquality().equals(other.magnitudeStations, _this.magnitudeStations));
}


@override
int get hashCode {
  final _this = this as MonitorCirclesView;
  return Object.hash(runtimeType,_this.eventId,_this.lat,_this.lon,_this.depthKm,_this.erhKm,const DeepCollectionEquality().hash(_this.circles),const DeepCollectionEquality().hash(_this.magnitudeStations));
}

@override
String toString() {
  final _this = this as MonitorCirclesView;
  return 'MonitorCirclesView(eventId: ${_this.eventId}, lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, erhKm: ${_this.erhKm}, circles: ${_this.circles}, magnitudeStations: ${_this.magnitudeStations})';
}


}

/// @nodoc
abstract mixin class $MonitorCirclesViewCopyWith<$Res>  {
  factory $MonitorCirclesViewCopyWith(MonitorCirclesView value, $Res Function(MonitorCirclesView) _then) = _$MonitorCirclesViewCopyWithImpl;
@useResult
$Res call({
 String eventId, double lat, double lon, double depthKm, double? erhKm, List<ArrivalCircleItem> circles, List<String> magnitudeStations
});




}
/// @nodoc
class _$MonitorCirclesViewCopyWithImpl<$Res>
    implements $MonitorCirclesViewCopyWith<$Res> {
  _$MonitorCirclesViewCopyWithImpl(this._self, this._then);

  final MonitorCirclesView _self;
  final $Res Function(MonitorCirclesView) _then;

/// Create a copy of MonitorCirclesView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? eventId = null,Object? lat = null,Object? lon = null,Object? depthKm = null,Object? erhKm = freezed,Object? circles = null,Object? magnitudeStations = null,}) {
  return _then(MonitorCirclesView(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,erhKm: freezed == erhKm ? _self.erhKm : erhKm // ignore: cast_nullable_to_non_nullable
as double?,circles: null == circles ? _self.circles : circles // ignore: cast_nullable_to_non_nullable
as List<ArrivalCircleItem>,magnitudeStations: null == magnitudeStations ? _self.magnitudeStations : magnitudeStations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MonitorCirclesView].
extension MonitorCirclesViewPatterns on MonitorCirclesView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorCirclesView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorCirclesView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorCirclesView value)  $default,){
final _that = this;
switch (_that) {
case _MonitorCirclesView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorCirclesView value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorCirclesView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String eventId,  double lat,  double lon,  double depthKm,  double? erhKm,  List<ArrivalCircleItem> circles,  List<String> magnitudeStations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorCirclesView() when $default != null:
return $default(_that.eventId,_that.lat,_that.lon,_that.depthKm,_that.erhKm,_that.circles,_that.magnitudeStations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String eventId,  double lat,  double lon,  double depthKm,  double? erhKm,  List<ArrivalCircleItem> circles,  List<String> magnitudeStations)  $default,) {final _that = this;
switch (_that) {
case _MonitorCirclesView():
return $default(_that.eventId,_that.lat,_that.lon,_that.depthKm,_that.erhKm,_that.circles,_that.magnitudeStations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String eventId,  double lat,  double lon,  double depthKm,  double? erhKm,  List<ArrivalCircleItem> circles,  List<String> magnitudeStations)?  $default,) {final _that = this;
switch (_that) {
case _MonitorCirclesView() when $default != null:
return $default(_that.eventId,_that.lat,_that.lon,_that.depthKm,_that.erhKm,_that.circles,_that.magnitudeStations);case _:
  return null;

}
}

}

/// @nodoc


class _MonitorCirclesView implements MonitorCirclesView {
  const _MonitorCirclesView({required this.eventId, required this.lat, required this.lon, required this.depthKm, required this.erhKm, required this.circles, this.magnitudeStations = const <String>[]});
  

@override final  String eventId;
@override final  double lat;
@override final  double lon;
@override final  double depthKm;
@override final  double? erhKm;
@override final  List<ArrivalCircleItem> circles;
@override@JsonKey() final  List<String> magnitudeStations;

/// Create a copy of MonitorCirclesView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorCirclesViewCopyWith<_MonitorCirclesView> get copyWith => __$MonitorCirclesViewCopyWithImpl<_MonitorCirclesView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorCirclesView&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.erhKm, erhKm) || other.erhKm == erhKm)&&const DeepCollectionEquality().equals(other.circles, circles)&&const DeepCollectionEquality().equals(other.magnitudeStations, magnitudeStations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,eventId,lat,lon,depthKm,erhKm,const DeepCollectionEquality().hash(circles),const DeepCollectionEquality().hash(magnitudeStations));
}

@override
String toString() {
    return 'MonitorCirclesView(eventId: $eventId, lat: $lat, lon: $lon, depthKm: $depthKm, erhKm: $erhKm, circles: $circles, magnitudeStations: $magnitudeStations)';
}


}

/// @nodoc
abstract mixin class _$MonitorCirclesViewCopyWith<$Res> implements $MonitorCirclesViewCopyWith<$Res> {
  factory _$MonitorCirclesViewCopyWith(_MonitorCirclesView value, $Res Function(_MonitorCirclesView) _then) = __$MonitorCirclesViewCopyWithImpl;
@override @useResult
$Res call({
 String eventId, double lat, double lon, double depthKm, double? erhKm, List<ArrivalCircleItem> circles, List<String> magnitudeStations
});




}
/// @nodoc
class __$MonitorCirclesViewCopyWithImpl<$Res>
    implements _$MonitorCirclesViewCopyWith<$Res> {
  __$MonitorCirclesViewCopyWithImpl(this._self, this._then);

  final _MonitorCirclesView _self;
  final $Res Function(_MonitorCirclesView) _then;

/// Create a copy of MonitorCirclesView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? eventId = null,Object? lat = null,Object? lon = null,Object? depthKm = null,Object? erhKm = freezed,Object? circles = null,Object? magnitudeStations = null,}) {
  return _then(_MonitorCirclesView(
eventId: null == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,erhKm: freezed == erhKm ? _self.erhKm : erhKm // ignore: cast_nullable_to_non_nullable
as double?,circles: null == circles ? _self.circles : circles // ignore: cast_nullable_to_non_nullable
as List<ArrivalCircleItem>,magnitudeStations: null == magnitudeStations ? _self.magnitudeStations : magnitudeStations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$AutoOrigin {

 double get time; double get lat; double get lon; double get depthKm; bool get depthFixed; DepthSource get depthSource; double? get rms; String? get quality;
/// Create a copy of AutoOrigin
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoOriginCopyWith<AutoOrigin> get copyWith => _$AutoOriginCopyWithImpl<AutoOrigin>(this as AutoOrigin, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AutoOrigin;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoOrigin&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.depthFixed, _this.depthFixed) || other.depthFixed == _this.depthFixed)&&(identical(other.depthSource, _this.depthSource) || other.depthSource == _this.depthSource)&&(identical(other.rms, _this.rms) || other.rms == _this.rms)&&(identical(other.quality, _this.quality) || other.quality == _this.quality));
}


@override
int get hashCode {
  final _this = this as AutoOrigin;
  return Object.hash(runtimeType,_this.time,_this.lat,_this.lon,_this.depthKm,_this.depthFixed,_this.depthSource,_this.rms,_this.quality);
}

@override
String toString() {
  final _this = this as AutoOrigin;
  return 'AutoOrigin(time: ${_this.time}, lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, depthFixed: ${_this.depthFixed}, depthSource: ${_this.depthSource}, rms: ${_this.rms}, quality: ${_this.quality})';
}


}

/// @nodoc
abstract mixin class $AutoOriginCopyWith<$Res>  {
  factory $AutoOriginCopyWith(AutoOrigin value, $Res Function(AutoOrigin) _then) = _$AutoOriginCopyWithImpl;
@useResult
$Res call({
 double time, double lat, double lon, double depthKm, bool depthFixed, DepthSource depthSource, double? rms, String? quality
});




}
/// @nodoc
class _$AutoOriginCopyWithImpl<$Res>
    implements $AutoOriginCopyWith<$Res> {
  _$AutoOriginCopyWithImpl(this._self, this._then);

  final AutoOrigin _self;
  final $Res Function(AutoOrigin) _then;

/// Create a copy of AutoOrigin
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? time = null,Object? lat = null,Object? lon = null,Object? depthKm = null,Object? depthFixed = null,Object? depthSource = null,Object? rms = freezed,Object? quality = freezed,}) {
  return _then(AutoOrigin(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,depthFixed: null == depthFixed ? _self.depthFixed : depthFixed // ignore: cast_nullable_to_non_nullable
as bool,depthSource: null == depthSource ? _self.depthSource : depthSource // ignore: cast_nullable_to_non_nullable
as DepthSource,rms: freezed == rms ? _self.rms : rms // ignore: cast_nullable_to_non_nullable
as double?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AutoOrigin].
extension AutoOriginPatterns on AutoOrigin {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoOrigin value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoOrigin() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoOrigin value)  $default,){
final _that = this;
switch (_that) {
case _AutoOrigin():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoOrigin value)?  $default,){
final _that = this;
switch (_that) {
case _AutoOrigin() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double time,  double lat,  double lon,  double depthKm,  bool depthFixed,  DepthSource depthSource,  double? rms,  String? quality)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoOrigin() when $default != null:
return $default(_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.rms,_that.quality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double time,  double lat,  double lon,  double depthKm,  bool depthFixed,  DepthSource depthSource,  double? rms,  String? quality)  $default,) {final _that = this;
switch (_that) {
case _AutoOrigin():
return $default(_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.rms,_that.quality);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double time,  double lat,  double lon,  double depthKm,  bool depthFixed,  DepthSource depthSource,  double? rms,  String? quality)?  $default,) {final _that = this;
switch (_that) {
case _AutoOrigin() when $default != null:
return $default(_that.time,_that.lat,_that.lon,_that.depthKm,_that.depthFixed,_that.depthSource,_that.rms,_that.quality);case _:
  return null;

}
}

}

/// @nodoc


class _AutoOrigin implements AutoOrigin {
  const _AutoOrigin({required this.time, required this.lat, required this.lon, required this.depthKm, required this.depthFixed, required this.depthSource, required this.rms, required this.quality});
  

@override final  double time;
@override final  double lat;
@override final  double lon;
@override final  double depthKm;
@override final  bool depthFixed;
@override final  DepthSource depthSource;
@override final  double? rms;
@override final  String? quality;

/// Create a copy of AutoOrigin
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoOriginCopyWith<_AutoOrigin> get copyWith => __$AutoOriginCopyWithImpl<_AutoOrigin>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoOrigin&&(identical(other.time, time) || other.time == time)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.depthFixed, depthFixed) || other.depthFixed == depthFixed)&&(identical(other.depthSource, depthSource) || other.depthSource == depthSource)&&(identical(other.rms, rms) || other.rms == rms)&&(identical(other.quality, quality) || other.quality == quality));
}


@override
int get hashCode {
    return Object.hash(runtimeType,time,lat,lon,depthKm,depthFixed,depthSource,rms,quality);
}

@override
String toString() {
    return 'AutoOrigin(time: $time, lat: $lat, lon: $lon, depthKm: $depthKm, depthFixed: $depthFixed, depthSource: $depthSource, rms: $rms, quality: $quality)';
}


}

/// @nodoc
abstract mixin class _$AutoOriginCopyWith<$Res> implements $AutoOriginCopyWith<$Res> {
  factory _$AutoOriginCopyWith(_AutoOrigin value, $Res Function(_AutoOrigin) _then) = __$AutoOriginCopyWithImpl;
@override @useResult
$Res call({
 double time, double lat, double lon, double depthKm, bool depthFixed, DepthSource depthSource, double? rms, String? quality
});




}
/// @nodoc
class __$AutoOriginCopyWithImpl<$Res>
    implements _$AutoOriginCopyWith<$Res> {
  __$AutoOriginCopyWithImpl(this._self, this._then);

  final _AutoOrigin _self;
  final $Res Function(_AutoOrigin) _then;

/// Create a copy of AutoOrigin
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? time = null,Object? lat = null,Object? lon = null,Object? depthKm = null,Object? depthFixed = null,Object? depthSource = null,Object? rms = freezed,Object? quality = freezed,}) {
  return _then(_AutoOrigin(
time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,depthKm: null == depthKm ? _self.depthKm : depthKm // ignore: cast_nullable_to_non_nullable
as double,depthFixed: null == depthFixed ? _self.depthFixed : depthFixed // ignore: cast_nullable_to_non_nullable
as bool,depthSource: null == depthSource ? _self.depthSource : depthSource // ignore: cast_nullable_to_non_nullable
as DepthSource,rms: freezed == rms ? _self.rms : rms // ignore: cast_nullable_to_non_nullable
as double?,quality: freezed == quality ? _self.quality : quality // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$AutoEventItem {

 String get id; AutoEventStatus get status; int get revision; double get createdAt; double get updatedAt; AutoOrigin get origin; HeadlineMagnitude? get magnitude; int get picks; int get stations; String? get place; String? get path;
/// Create a copy of AutoEventItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AutoEventItemCopyWith<AutoEventItem> get copyWith => _$AutoEventItemCopyWithImpl<AutoEventItem>(this as AutoEventItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AutoEventItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AutoEventItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.revision, _this.revision) || other.revision == _this.revision)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.magnitude, _this.magnitude) || other.magnitude == _this.magnitude)&&(identical(other.picks, _this.picks) || other.picks == _this.picks)&&(identical(other.stations, _this.stations) || other.stations == _this.stations)&&(identical(other.place, _this.place) || other.place == _this.place)&&(identical(other.path, _this.path) || other.path == _this.path));
}


@override
int get hashCode {
  final _this = this as AutoEventItem;
  return Object.hash(runtimeType,_this.id,_this.status,_this.revision,_this.createdAt,_this.updatedAt,_this.origin,_this.magnitude,_this.picks,_this.stations,_this.place,_this.path);
}

@override
String toString() {
  final _this = this as AutoEventItem;
  return 'AutoEventItem(id: ${_this.id}, status: ${_this.status}, revision: ${_this.revision}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, origin: ${_this.origin}, magnitude: ${_this.magnitude}, picks: ${_this.picks}, stations: ${_this.stations}, place: ${_this.place}, path: ${_this.path})';
}


}

/// @nodoc
abstract mixin class $AutoEventItemCopyWith<$Res>  {
  factory $AutoEventItemCopyWith(AutoEventItem value, $Res Function(AutoEventItem) _then) = _$AutoEventItemCopyWithImpl;
@useResult
$Res call({
 String id, AutoEventStatus status, int revision, double createdAt, double updatedAt, AutoOrigin origin, HeadlineMagnitude? magnitude, int picks, int stations, String? place, String? path
});


$AutoOriginCopyWith<$Res> get origin;$HeadlineMagnitudeCopyWith<$Res>? get magnitude;

}
/// @nodoc
class _$AutoEventItemCopyWithImpl<$Res>
    implements $AutoEventItemCopyWith<$Res> {
  _$AutoEventItemCopyWithImpl(this._self, this._then);

  final AutoEventItem _self;
  final $Res Function(AutoEventItem) _then;

/// Create a copy of AutoEventItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? status = null,Object? revision = null,Object? createdAt = null,Object? updatedAt = null,Object? origin = null,Object? magnitude = freezed,Object? picks = null,Object? stations = null,Object? place = freezed,Object? path = freezed,}) {
  return _then(AutoEventItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AutoEventStatus,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as double,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as double,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as AutoOrigin,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as HeadlineMagnitude?,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as int,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AutoEventItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoOriginCopyWith<$Res> get origin {
  
  return $AutoOriginCopyWith<$Res>(_self.origin, (value) {
    return _then(_self.copyWith(origin: value));
  });
}/// Create a copy of AutoEventItem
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


/// Adds pattern-matching-related methods to [AutoEventItem].
extension AutoEventItemPatterns on AutoEventItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AutoEventItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AutoEventItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AutoEventItem value)  $default,){
final _that = this;
switch (_that) {
case _AutoEventItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AutoEventItem value)?  $default,){
final _that = this;
switch (_that) {
case _AutoEventItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  AutoEventStatus status,  int revision,  double createdAt,  double updatedAt,  AutoOrigin origin,  HeadlineMagnitude? magnitude,  int picks,  int stations,  String? place,  String? path)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AutoEventItem() when $default != null:
return $default(_that.id,_that.status,_that.revision,_that.createdAt,_that.updatedAt,_that.origin,_that.magnitude,_that.picks,_that.stations,_that.place,_that.path);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  AutoEventStatus status,  int revision,  double createdAt,  double updatedAt,  AutoOrigin origin,  HeadlineMagnitude? magnitude,  int picks,  int stations,  String? place,  String? path)  $default,) {final _that = this;
switch (_that) {
case _AutoEventItem():
return $default(_that.id,_that.status,_that.revision,_that.createdAt,_that.updatedAt,_that.origin,_that.magnitude,_that.picks,_that.stations,_that.place,_that.path);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  AutoEventStatus status,  int revision,  double createdAt,  double updatedAt,  AutoOrigin origin,  HeadlineMagnitude? magnitude,  int picks,  int stations,  String? place,  String? path)?  $default,) {final _that = this;
switch (_that) {
case _AutoEventItem() when $default != null:
return $default(_that.id,_that.status,_that.revision,_that.createdAt,_that.updatedAt,_that.origin,_that.magnitude,_that.picks,_that.stations,_that.place,_that.path);case _:
  return null;

}
}

}

/// @nodoc


class _AutoEventItem implements AutoEventItem {
  const _AutoEventItem({required this.id, required this.status, required this.revision, required this.createdAt, required this.updatedAt, required this.origin, required this.magnitude, required this.picks, required this.stations, required this.place, required this.path});
  

@override final  String id;
@override final  AutoEventStatus status;
@override final  int revision;
@override final  double createdAt;
@override final  double updatedAt;
@override final  AutoOrigin origin;
@override final  HeadlineMagnitude? magnitude;
@override final  int picks;
@override final  int stations;
@override final  String? place;
@override final  String? path;

/// Create a copy of AutoEventItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AutoEventItemCopyWith<_AutoEventItem> get copyWith => __$AutoEventItemCopyWithImpl<_AutoEventItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AutoEventItem&&(identical(other.id, id) || other.id == id)&&(identical(other.status, status) || other.status == status)&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.magnitude, magnitude) || other.magnitude == magnitude)&&(identical(other.picks, picks) || other.picks == picks)&&(identical(other.stations, stations) || other.stations == stations)&&(identical(other.place, place) || other.place == place)&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,status,revision,createdAt,updatedAt,origin,magnitude,picks,stations,place,path);
}

@override
String toString() {
    return 'AutoEventItem(id: $id, status: $status, revision: $revision, createdAt: $createdAt, updatedAt: $updatedAt, origin: $origin, magnitude: $magnitude, picks: $picks, stations: $stations, place: $place, path: $path)';
}


}

/// @nodoc
abstract mixin class _$AutoEventItemCopyWith<$Res> implements $AutoEventItemCopyWith<$Res> {
  factory _$AutoEventItemCopyWith(_AutoEventItem value, $Res Function(_AutoEventItem) _then) = __$AutoEventItemCopyWithImpl;
@override @useResult
$Res call({
 String id, AutoEventStatus status, int revision, double createdAt, double updatedAt, AutoOrigin origin, HeadlineMagnitude? magnitude, int picks, int stations, String? place, String? path
});


@override $AutoOriginCopyWith<$Res> get origin;@override $HeadlineMagnitudeCopyWith<$Res>? get magnitude;

}
/// @nodoc
class __$AutoEventItemCopyWithImpl<$Res>
    implements _$AutoEventItemCopyWith<$Res> {
  __$AutoEventItemCopyWithImpl(this._self, this._then);

  final _AutoEventItem _self;
  final $Res Function(_AutoEventItem) _then;

/// Create a copy of AutoEventItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? status = null,Object? revision = null,Object? createdAt = null,Object? updatedAt = null,Object? origin = null,Object? magnitude = freezed,Object? picks = null,Object? stations = null,Object? place = freezed,Object? path = freezed,}) {
  return _then(_AutoEventItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AutoEventStatus,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as double,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as double,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as AutoOrigin,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as HeadlineMagnitude?,picks: null == picks ? _self.picks : picks // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as int,place: freezed == place ? _self.place : place // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AutoEventItem
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AutoOriginCopyWith<$Res> get origin {
  
  return $AutoOriginCopyWith<$Res>(_self.origin, (value) {
    return _then(_self.copyWith(origin: value));
  });
}/// Create a copy of AutoEventItem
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
