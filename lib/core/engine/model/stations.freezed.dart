// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stations.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StationChannel {

 String get loc; String get cha; double? get rate; double? get azimuth; double? get dip; double? get depthM; double? get start; double? get end; double? get sensitivity; double? get sensitivityFreq; String get units; bool get hasPaz;
/// Create a copy of StationChannel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationChannelCopyWith<StationChannel> get copyWith => _$StationChannelCopyWithImpl<StationChannel>(this as StationChannel, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StationChannel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StationChannel&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&(identical(other.cha, _this.cha) || other.cha == _this.cha)&&(identical(other.rate, _this.rate) || other.rate == _this.rate)&&(identical(other.azimuth, _this.azimuth) || other.azimuth == _this.azimuth)&&(identical(other.dip, _this.dip) || other.dip == _this.dip)&&(identical(other.depthM, _this.depthM) || other.depthM == _this.depthM)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.sensitivity, _this.sensitivity) || other.sensitivity == _this.sensitivity)&&(identical(other.sensitivityFreq, _this.sensitivityFreq) || other.sensitivityFreq == _this.sensitivityFreq)&&(identical(other.units, _this.units) || other.units == _this.units)&&(identical(other.hasPaz, _this.hasPaz) || other.hasPaz == _this.hasPaz));
}


@override
int get hashCode {
  final _this = this as StationChannel;
  return Object.hash(runtimeType,_this.loc,_this.cha,_this.rate,_this.azimuth,_this.dip,_this.depthM,_this.start,_this.end,_this.sensitivity,_this.sensitivityFreq,_this.units,_this.hasPaz);
}

@override
String toString() {
  final _this = this as StationChannel;
  return 'StationChannel(loc: ${_this.loc}, cha: ${_this.cha}, rate: ${_this.rate}, azimuth: ${_this.azimuth}, dip: ${_this.dip}, depthM: ${_this.depthM}, start: ${_this.start}, end: ${_this.end}, sensitivity: ${_this.sensitivity}, sensitivityFreq: ${_this.sensitivityFreq}, units: ${_this.units}, hasPaz: ${_this.hasPaz})';
}


}

/// @nodoc
abstract mixin class $StationChannelCopyWith<$Res>  {
  factory $StationChannelCopyWith(StationChannel value, $Res Function(StationChannel) _then) = _$StationChannelCopyWithImpl;
@useResult
$Res call({
 String loc, String cha, double? rate, double? azimuth, double? dip, double? depthM, double? start, double? end, double? sensitivity, double? sensitivityFreq, String units, bool hasPaz
});




}
/// @nodoc
class _$StationChannelCopyWithImpl<$Res>
    implements $StationChannelCopyWith<$Res> {
  _$StationChannelCopyWithImpl(this._self, this._then);

  final StationChannel _self;
  final $Res Function(StationChannel) _then;

/// Create a copy of StationChannel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loc = null,Object? cha = null,Object? rate = freezed,Object? azimuth = freezed,Object? dip = freezed,Object? depthM = freezed,Object? start = freezed,Object? end = freezed,Object? sensitivity = freezed,Object? sensitivityFreq = freezed,Object? units = null,Object? hasPaz = null,}) {
  return _then(StationChannel(
loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double?,azimuth: freezed == azimuth ? _self.azimuth : azimuth // ignore: cast_nullable_to_non_nullable
as double?,dip: freezed == dip ? _self.dip : dip // ignore: cast_nullable_to_non_nullable
as double?,depthM: freezed == depthM ? _self.depthM : depthM // ignore: cast_nullable_to_non_nullable
as double?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,sensitivityFreq: freezed == sensitivityFreq ? _self.sensitivityFreq : sensitivityFreq // ignore: cast_nullable_to_non_nullable
as double?,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as String,hasPaz: null == hasPaz ? _self.hasPaz : hasPaz // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [StationChannel].
extension StationChannelPatterns on StationChannel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StationChannel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StationChannel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StationChannel value)  $default,){
final _that = this;
switch (_that) {
case _StationChannel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StationChannel value)?  $default,){
final _that = this;
switch (_that) {
case _StationChannel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String loc,  String cha,  double? rate,  double? azimuth,  double? dip,  double? depthM,  double? start,  double? end,  double? sensitivity,  double? sensitivityFreq,  String units,  bool hasPaz)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StationChannel() when $default != null:
return $default(_that.loc,_that.cha,_that.rate,_that.azimuth,_that.dip,_that.depthM,_that.start,_that.end,_that.sensitivity,_that.sensitivityFreq,_that.units,_that.hasPaz);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String loc,  String cha,  double? rate,  double? azimuth,  double? dip,  double? depthM,  double? start,  double? end,  double? sensitivity,  double? sensitivityFreq,  String units,  bool hasPaz)  $default,) {final _that = this;
switch (_that) {
case _StationChannel():
return $default(_that.loc,_that.cha,_that.rate,_that.azimuth,_that.dip,_that.depthM,_that.start,_that.end,_that.sensitivity,_that.sensitivityFreq,_that.units,_that.hasPaz);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String loc,  String cha,  double? rate,  double? azimuth,  double? dip,  double? depthM,  double? start,  double? end,  double? sensitivity,  double? sensitivityFreq,  String units,  bool hasPaz)?  $default,) {final _that = this;
switch (_that) {
case _StationChannel() when $default != null:
return $default(_that.loc,_that.cha,_that.rate,_that.azimuth,_that.dip,_that.depthM,_that.start,_that.end,_that.sensitivity,_that.sensitivityFreq,_that.units,_that.hasPaz);case _:
  return null;

}
}

}

/// @nodoc


class _StationChannel implements StationChannel {
  const _StationChannel({required this.loc, required this.cha, this.rate, this.azimuth, this.dip, this.depthM, this.start, this.end, this.sensitivity, this.sensitivityFreq, this.units = '', this.hasPaz = false});
  

@override final  String loc;
@override final  String cha;
@override final  double? rate;
@override final  double? azimuth;
@override final  double? dip;
@override final  double? depthM;
@override final  double? start;
@override final  double? end;
@override final  double? sensitivity;
@override final  double? sensitivityFreq;
@override@JsonKey() final  String units;
@override@JsonKey() final  bool hasPaz;

/// Create a copy of StationChannel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationChannelCopyWith<_StationChannel> get copyWith => __$StationChannelCopyWithImpl<_StationChannel>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StationChannel&&(identical(other.loc, loc) || other.loc == loc)&&(identical(other.cha, cha) || other.cha == cha)&&(identical(other.rate, rate) || other.rate == rate)&&(identical(other.azimuth, azimuth) || other.azimuth == azimuth)&&(identical(other.dip, dip) || other.dip == dip)&&(identical(other.depthM, depthM) || other.depthM == depthM)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.sensitivity, sensitivity) || other.sensitivity == sensitivity)&&(identical(other.sensitivityFreq, sensitivityFreq) || other.sensitivityFreq == sensitivityFreq)&&(identical(other.units, units) || other.units == units)&&(identical(other.hasPaz, hasPaz) || other.hasPaz == hasPaz));
}


@override
int get hashCode {
    return Object.hash(runtimeType,loc,cha,rate,azimuth,dip,depthM,start,end,sensitivity,sensitivityFreq,units,hasPaz);
}

@override
String toString() {
    return 'StationChannel(loc: $loc, cha: $cha, rate: $rate, azimuth: $azimuth, dip: $dip, depthM: $depthM, start: $start, end: $end, sensitivity: $sensitivity, sensitivityFreq: $sensitivityFreq, units: $units, hasPaz: $hasPaz)';
}


}

/// @nodoc
abstract mixin class _$StationChannelCopyWith<$Res> implements $StationChannelCopyWith<$Res> {
  factory _$StationChannelCopyWith(_StationChannel value, $Res Function(_StationChannel) _then) = __$StationChannelCopyWithImpl;
@override @useResult
$Res call({
 String loc, String cha, double? rate, double? azimuth, double? dip, double? depthM, double? start, double? end, double? sensitivity, double? sensitivityFreq, String units, bool hasPaz
});




}
/// @nodoc
class __$StationChannelCopyWithImpl<$Res>
    implements _$StationChannelCopyWith<$Res> {
  __$StationChannelCopyWithImpl(this._self, this._then);

  final _StationChannel _self;
  final $Res Function(_StationChannel) _then;

/// Create a copy of StationChannel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loc = null,Object? cha = null,Object? rate = freezed,Object? azimuth = freezed,Object? dip = freezed,Object? depthM = freezed,Object? start = freezed,Object? end = freezed,Object? sensitivity = freezed,Object? sensitivityFreq = freezed,Object? units = null,Object? hasPaz = null,}) {
  return _then(_StationChannel(
loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,rate: freezed == rate ? _self.rate : rate // ignore: cast_nullable_to_non_nullable
as double?,azimuth: freezed == azimuth ? _self.azimuth : azimuth // ignore: cast_nullable_to_non_nullable
as double?,dip: freezed == dip ? _self.dip : dip // ignore: cast_nullable_to_non_nullable
as double?,depthM: freezed == depthM ? _self.depthM : depthM // ignore: cast_nullable_to_non_nullable
as double?,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,sensitivityFreq: freezed == sensitivityFreq ? _self.sensitivityFreq : sensitivityFreq // ignore: cast_nullable_to_non_nullable
as double?,units: null == units ? _self.units : units // ignore: cast_nullable_to_non_nullable
as String,hasPaz: null == hasPaz ? _self.hasPaz : hasPaz // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$Station {

 String get net; String get sta; String get name; double? get lat; double? get lon; double? get elevM; List<StationChannel> get channels;
/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationCopyWith<Station> get copyWith => _$StationCopyWithImpl<Station>(this as Station, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Station;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Station&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.sta, _this.sta) || other.sta == _this.sta)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.elevM, _this.elevM) || other.elevM == _this.elevM)&&const DeepCollectionEquality().equals(other.channels, _this.channels));
}


@override
int get hashCode {
  final _this = this as Station;
  return Object.hash(runtimeType,_this.net,_this.sta,_this.name,_this.lat,_this.lon,_this.elevM,const DeepCollectionEquality().hash(_this.channels));
}

@override
String toString() {
  final _this = this as Station;
  return 'Station(net: ${_this.net}, sta: ${_this.sta}, name: ${_this.name}, lat: ${_this.lat}, lon: ${_this.lon}, elevM: ${_this.elevM}, channels: ${_this.channels})';
}


}

/// @nodoc
abstract mixin class $StationCopyWith<$Res>  {
  factory $StationCopyWith(Station value, $Res Function(Station) _then) = _$StationCopyWithImpl;
@useResult
$Res call({
 String net, String sta, String name, double? lat, double? lon, double? elevM, List<StationChannel> channels
});




}
/// @nodoc
class _$StationCopyWithImpl<$Res>
    implements $StationCopyWith<$Res> {
  _$StationCopyWithImpl(this._self, this._then);

  final Station _self;
  final $Res Function(Station) _then;

/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? net = null,Object? sta = null,Object? name = null,Object? lat = freezed,Object? lon = freezed,Object? elevM = freezed,Object? channels = null,}) {
  return _then(Station(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,elevM: freezed == elevM ? _self.elevM : elevM // ignore: cast_nullable_to_non_nullable
as double?,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<StationChannel>,
  ));
}

}


/// Adds pattern-matching-related methods to [Station].
extension StationPatterns on Station {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Station value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Station() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Station value)  $default,){
final _that = this;
switch (_that) {
case _Station():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Station value)?  $default,){
final _that = this;
switch (_that) {
case _Station() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String net,  String sta,  String name,  double? lat,  double? lon,  double? elevM,  List<StationChannel> channels)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Station() when $default != null:
return $default(_that.net,_that.sta,_that.name,_that.lat,_that.lon,_that.elevM,_that.channels);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String net,  String sta,  String name,  double? lat,  double? lon,  double? elevM,  List<StationChannel> channels)  $default,) {final _that = this;
switch (_that) {
case _Station():
return $default(_that.net,_that.sta,_that.name,_that.lat,_that.lon,_that.elevM,_that.channels);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String net,  String sta,  String name,  double? lat,  double? lon,  double? elevM,  List<StationChannel> channels)?  $default,) {final _that = this;
switch (_that) {
case _Station() when $default != null:
return $default(_that.net,_that.sta,_that.name,_that.lat,_that.lon,_that.elevM,_that.channels);case _:
  return null;

}
}

}

/// @nodoc


class _Station extends Station {
  const _Station({required this.net, required this.sta, required this.name, this.lat, this.lon, this.elevM, this.channels = const <StationChannel>[]}): super._();
  

@override final  String net;
@override final  String sta;
@override final  String name;
@override final  double? lat;
@override final  double? lon;
@override final  double? elevM;
@override@JsonKey() final  List<StationChannel> channels;

/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationCopyWith<_Station> get copyWith => __$StationCopyWithImpl<_Station>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Station&&(identical(other.net, net) || other.net == net)&&(identical(other.sta, sta) || other.sta == sta)&&(identical(other.name, name) || other.name == name)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.elevM, elevM) || other.elevM == elevM)&&const DeepCollectionEquality().equals(other.channels, channels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,net,sta,name,lat,lon,elevM,const DeepCollectionEquality().hash(channels));
}

@override
String toString() {
    return 'Station(net: $net, sta: $sta, name: $name, lat: $lat, lon: $lon, elevM: $elevM, channels: $channels)';
}


}

/// @nodoc
abstract mixin class _$StationCopyWith<$Res> implements $StationCopyWith<$Res> {
  factory _$StationCopyWith(_Station value, $Res Function(_Station) _then) = __$StationCopyWithImpl;
@override @useResult
$Res call({
 String net, String sta, String name, double? lat, double? lon, double? elevM, List<StationChannel> channels
});




}
/// @nodoc
class __$StationCopyWithImpl<$Res>
    implements _$StationCopyWith<$Res> {
  __$StationCopyWithImpl(this._self, this._then);

  final _Station _self;
  final $Res Function(_Station) _then;

/// Create a copy of Station
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? net = null,Object? sta = null,Object? name = null,Object? lat = freezed,Object? lon = freezed,Object? elevM = freezed,Object? channels = null,}) {
  return _then(_Station(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,elevM: freezed == elevM ? _self.elevM : elevM // ignore: cast_nullable_to_non_nullable
as double?,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<StationChannel>,
  ));
}


}

/// @nodoc
mixin _$AvailableServerStation {

 String get net; String get sta; String get name; double? get lat; double? get lon; List<String> get channels; bool get subscribed;
/// Create a copy of AvailableServerStation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvailableServerStationCopyWith<AvailableServerStation> get copyWith => _$AvailableServerStationCopyWithImpl<AvailableServerStation>(this as AvailableServerStation, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AvailableServerStation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvailableServerStation&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.sta, _this.sta) || other.sta == _this.sta)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&const DeepCollectionEquality().equals(other.channels, _this.channels)&&(identical(other.subscribed, _this.subscribed) || other.subscribed == _this.subscribed));
}


@override
int get hashCode {
  final _this = this as AvailableServerStation;
  return Object.hash(runtimeType,_this.net,_this.sta,_this.name,_this.lat,_this.lon,const DeepCollectionEquality().hash(_this.channels),_this.subscribed);
}

@override
String toString() {
  final _this = this as AvailableServerStation;
  return 'AvailableServerStation(net: ${_this.net}, sta: ${_this.sta}, name: ${_this.name}, lat: ${_this.lat}, lon: ${_this.lon}, channels: ${_this.channels}, subscribed: ${_this.subscribed})';
}


}

/// @nodoc
abstract mixin class $AvailableServerStationCopyWith<$Res>  {
  factory $AvailableServerStationCopyWith(AvailableServerStation value, $Res Function(AvailableServerStation) _then) = _$AvailableServerStationCopyWithImpl;
@useResult
$Res call({
 String net, String sta, String name, double? lat, double? lon, List<String> channels, bool subscribed
});




}
/// @nodoc
class _$AvailableServerStationCopyWithImpl<$Res>
    implements $AvailableServerStationCopyWith<$Res> {
  _$AvailableServerStationCopyWithImpl(this._self, this._then);

  final AvailableServerStation _self;
  final $Res Function(AvailableServerStation) _then;

/// Create a copy of AvailableServerStation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? net = null,Object? sta = null,Object? name = null,Object? lat = freezed,Object? lon = freezed,Object? channels = null,Object? subscribed = null,}) {
  return _then(AvailableServerStation(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<String>,subscribed: null == subscribed ? _self.subscribed : subscribed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AvailableServerStation].
extension AvailableServerStationPatterns on AvailableServerStation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvailableServerStation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvailableServerStation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvailableServerStation value)  $default,){
final _that = this;
switch (_that) {
case _AvailableServerStation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvailableServerStation value)?  $default,){
final _that = this;
switch (_that) {
case _AvailableServerStation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String net,  String sta,  String name,  double? lat,  double? lon,  List<String> channels,  bool subscribed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvailableServerStation() when $default != null:
return $default(_that.net,_that.sta,_that.name,_that.lat,_that.lon,_that.channels,_that.subscribed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String net,  String sta,  String name,  double? lat,  double? lon,  List<String> channels,  bool subscribed)  $default,) {final _that = this;
switch (_that) {
case _AvailableServerStation():
return $default(_that.net,_that.sta,_that.name,_that.lat,_that.lon,_that.channels,_that.subscribed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String net,  String sta,  String name,  double? lat,  double? lon,  List<String> channels,  bool subscribed)?  $default,) {final _that = this;
switch (_that) {
case _AvailableServerStation() when $default != null:
return $default(_that.net,_that.sta,_that.name,_that.lat,_that.lon,_that.channels,_that.subscribed);case _:
  return null;

}
}

}

/// @nodoc


class _AvailableServerStation extends AvailableServerStation {
  const _AvailableServerStation({required this.net, required this.sta, required this.name, required this.lat, required this.lon, required this.channels, required this.subscribed}): super._();
  

@override final  String net;
@override final  String sta;
@override final  String name;
@override final  double? lat;
@override final  double? lon;
@override final  List<String> channels;
@override final  bool subscribed;

/// Create a copy of AvailableServerStation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvailableServerStationCopyWith<_AvailableServerStation> get copyWith => __$AvailableServerStationCopyWithImpl<_AvailableServerStation>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvailableServerStation&&(identical(other.net, net) || other.net == net)&&(identical(other.sta, sta) || other.sta == sta)&&(identical(other.name, name) || other.name == name)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&const DeepCollectionEquality().equals(other.channels, channels)&&(identical(other.subscribed, subscribed) || other.subscribed == subscribed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,net,sta,name,lat,lon,const DeepCollectionEquality().hash(channels),subscribed);
}

@override
String toString() {
    return 'AvailableServerStation(net: $net, sta: $sta, name: $name, lat: $lat, lon: $lon, channels: $channels, subscribed: $subscribed)';
}


}

/// @nodoc
abstract mixin class _$AvailableServerStationCopyWith<$Res> implements $AvailableServerStationCopyWith<$Res> {
  factory _$AvailableServerStationCopyWith(_AvailableServerStation value, $Res Function(_AvailableServerStation) _then) = __$AvailableServerStationCopyWithImpl;
@override @useResult
$Res call({
 String net, String sta, String name, double? lat, double? lon, List<String> channels, bool subscribed
});




}
/// @nodoc
class __$AvailableServerStationCopyWithImpl<$Res>
    implements _$AvailableServerStationCopyWith<$Res> {
  __$AvailableServerStationCopyWithImpl(this._self, this._then);

  final _AvailableServerStation _self;
  final $Res Function(_AvailableServerStation) _then;

/// Create a copy of AvailableServerStation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? net = null,Object? sta = null,Object? name = null,Object? lat = freezed,Object? lon = freezed,Object? channels = null,Object? subscribed = null,}) {
  return _then(_AvailableServerStation(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as List<String>,subscribed: null == subscribed ? _self.subscribed : subscribed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$GlobalStationEntry {

 String get net; String get sta; double get lat; double get lon; double get elevM; String get name; bool get active; int? get endYear;
/// Create a copy of GlobalStationEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GlobalStationEntryCopyWith<GlobalStationEntry> get copyWith => _$GlobalStationEntryCopyWithImpl<GlobalStationEntry>(this as GlobalStationEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GlobalStationEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GlobalStationEntry&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.sta, _this.sta) || other.sta == _this.sta)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.elevM, _this.elevM) || other.elevM == _this.elevM)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.active, _this.active) || other.active == _this.active)&&(identical(other.endYear, _this.endYear) || other.endYear == _this.endYear));
}


@override
int get hashCode {
  final _this = this as GlobalStationEntry;
  return Object.hash(runtimeType,_this.net,_this.sta,_this.lat,_this.lon,_this.elevM,_this.name,_this.active,_this.endYear);
}

@override
String toString() {
  final _this = this as GlobalStationEntry;
  return 'GlobalStationEntry(net: ${_this.net}, sta: ${_this.sta}, lat: ${_this.lat}, lon: ${_this.lon}, elevM: ${_this.elevM}, name: ${_this.name}, active: ${_this.active}, endYear: ${_this.endYear})';
}


}

/// @nodoc
abstract mixin class $GlobalStationEntryCopyWith<$Res>  {
  factory $GlobalStationEntryCopyWith(GlobalStationEntry value, $Res Function(GlobalStationEntry) _then) = _$GlobalStationEntryCopyWithImpl;
@useResult
$Res call({
 String net, String sta, double lat, double lon, double elevM, String name, bool active, int? endYear
});




}
/// @nodoc
class _$GlobalStationEntryCopyWithImpl<$Res>
    implements $GlobalStationEntryCopyWith<$Res> {
  _$GlobalStationEntryCopyWithImpl(this._self, this._then);

  final GlobalStationEntry _self;
  final $Res Function(GlobalStationEntry) _then;

/// Create a copy of GlobalStationEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? net = null,Object? sta = null,Object? lat = null,Object? lon = null,Object? elevM = null,Object? name = null,Object? active = null,Object? endYear = freezed,}) {
  return _then(GlobalStationEntry(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,elevM: null == elevM ? _self.elevM : elevM // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [GlobalStationEntry].
extension GlobalStationEntryPatterns on GlobalStationEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GlobalStationEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GlobalStationEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GlobalStationEntry value)  $default,){
final _that = this;
switch (_that) {
case _GlobalStationEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GlobalStationEntry value)?  $default,){
final _that = this;
switch (_that) {
case _GlobalStationEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String net,  String sta,  double lat,  double lon,  double elevM,  String name,  bool active,  int? endYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GlobalStationEntry() when $default != null:
return $default(_that.net,_that.sta,_that.lat,_that.lon,_that.elevM,_that.name,_that.active,_that.endYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String net,  String sta,  double lat,  double lon,  double elevM,  String name,  bool active,  int? endYear)  $default,) {final _that = this;
switch (_that) {
case _GlobalStationEntry():
return $default(_that.net,_that.sta,_that.lat,_that.lon,_that.elevM,_that.name,_that.active,_that.endYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String net,  String sta,  double lat,  double lon,  double elevM,  String name,  bool active,  int? endYear)?  $default,) {final _that = this;
switch (_that) {
case _GlobalStationEntry() when $default != null:
return $default(_that.net,_that.sta,_that.lat,_that.lon,_that.elevM,_that.name,_that.active,_that.endYear);case _:
  return null;

}
}

}

/// @nodoc


class _GlobalStationEntry extends GlobalStationEntry {
  const _GlobalStationEntry({required this.net, required this.sta, required this.lat, required this.lon, required this.elevM, required this.name, required this.active, required this.endYear}): super._();
  

@override final  String net;
@override final  String sta;
@override final  double lat;
@override final  double lon;
@override final  double elevM;
@override final  String name;
@override final  bool active;
@override final  int? endYear;

/// Create a copy of GlobalStationEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GlobalStationEntryCopyWith<_GlobalStationEntry> get copyWith => __$GlobalStationEntryCopyWithImpl<_GlobalStationEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GlobalStationEntry&&(identical(other.net, net) || other.net == net)&&(identical(other.sta, sta) || other.sta == sta)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.elevM, elevM) || other.elevM == elevM)&&(identical(other.name, name) || other.name == name)&&(identical(other.active, active) || other.active == active)&&(identical(other.endYear, endYear) || other.endYear == endYear));
}


@override
int get hashCode {
    return Object.hash(runtimeType,net,sta,lat,lon,elevM,name,active,endYear);
}

@override
String toString() {
    return 'GlobalStationEntry(net: $net, sta: $sta, lat: $lat, lon: $lon, elevM: $elevM, name: $name, active: $active, endYear: $endYear)';
}


}

/// @nodoc
abstract mixin class _$GlobalStationEntryCopyWith<$Res> implements $GlobalStationEntryCopyWith<$Res> {
  factory _$GlobalStationEntryCopyWith(_GlobalStationEntry value, $Res Function(_GlobalStationEntry) _then) = __$GlobalStationEntryCopyWithImpl;
@override @useResult
$Res call({
 String net, String sta, double lat, double lon, double elevM, String name, bool active, int? endYear
});




}
/// @nodoc
class __$GlobalStationEntryCopyWithImpl<$Res>
    implements _$GlobalStationEntryCopyWith<$Res> {
  __$GlobalStationEntryCopyWithImpl(this._self, this._then);

  final _GlobalStationEntry _self;
  final $Res Function(_GlobalStationEntry) _then;

/// Create a copy of GlobalStationEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? net = null,Object? sta = null,Object? lat = null,Object? lon = null,Object? elevM = null,Object? name = null,Object? active = null,Object? endYear = freezed,}) {
  return _then(_GlobalStationEntry(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,elevM: null == elevM ? _self.elevM : elevM // ignore: cast_nullable_to_non_nullable
as double,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,endYear: freezed == endYear ? _self.endYear : endYear // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

/// @nodoc
mixin _$HistorySourceCatalog {

 String get id; List<Station> get stations; String? get error;
/// Create a copy of HistorySourceCatalog
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistorySourceCatalogCopyWith<HistorySourceCatalog> get copyWith => _$HistorySourceCatalogCopyWithImpl<HistorySourceCatalog>(this as HistorySourceCatalog, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistorySourceCatalog;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistorySourceCatalog&&(identical(other.id, _this.id) || other.id == _this.id)&&const DeepCollectionEquality().equals(other.stations, _this.stations)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as HistorySourceCatalog;
  return Object.hash(runtimeType,_this.id,const DeepCollectionEquality().hash(_this.stations),_this.error);
}

@override
String toString() {
  final _this = this as HistorySourceCatalog;
  return 'HistorySourceCatalog(id: ${_this.id}, stations: ${_this.stations}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $HistorySourceCatalogCopyWith<$Res>  {
  factory $HistorySourceCatalogCopyWith(HistorySourceCatalog value, $Res Function(HistorySourceCatalog) _then) = _$HistorySourceCatalogCopyWithImpl;
@useResult
$Res call({
 String id, List<Station> stations, String? error
});




}
/// @nodoc
class _$HistorySourceCatalogCopyWithImpl<$Res>
    implements $HistorySourceCatalogCopyWith<$Res> {
  _$HistorySourceCatalogCopyWithImpl(this._self, this._then);

  final HistorySourceCatalog _self;
  final $Res Function(HistorySourceCatalog) _then;

/// Create a copy of HistorySourceCatalog
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? stations = null,Object? error = freezed,}) {
  return _then(HistorySourceCatalog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<Station>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [HistorySourceCatalog].
extension HistorySourceCatalogPatterns on HistorySourceCatalog {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistorySourceCatalog value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistorySourceCatalog() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistorySourceCatalog value)  $default,){
final _that = this;
switch (_that) {
case _HistorySourceCatalog():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistorySourceCatalog value)?  $default,){
final _that = this;
switch (_that) {
case _HistorySourceCatalog() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  List<Station> stations,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistorySourceCatalog() when $default != null:
return $default(_that.id,_that.stations,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  List<Station> stations,  String? error)  $default,) {final _that = this;
switch (_that) {
case _HistorySourceCatalog():
return $default(_that.id,_that.stations,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  List<Station> stations,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _HistorySourceCatalog() when $default != null:
return $default(_that.id,_that.stations,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _HistorySourceCatalog implements HistorySourceCatalog {
  const _HistorySourceCatalog({required this.id, required this.stations, required this.error});
  

@override final  String id;
@override final  List<Station> stations;
@override final  String? error;

/// Create a copy of HistorySourceCatalog
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistorySourceCatalogCopyWith<_HistorySourceCatalog> get copyWith => __$HistorySourceCatalogCopyWithImpl<_HistorySourceCatalog>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistorySourceCatalog&&(identical(other.id, id) || other.id == id)&&const DeepCollectionEquality().equals(other.stations, stations)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,const DeepCollectionEquality().hash(stations),error);
}

@override
String toString() {
    return 'HistorySourceCatalog(id: $id, stations: $stations, error: $error)';
}


}

/// @nodoc
abstract mixin class _$HistorySourceCatalogCopyWith<$Res> implements $HistorySourceCatalogCopyWith<$Res> {
  factory _$HistorySourceCatalogCopyWith(_HistorySourceCatalog value, $Res Function(_HistorySourceCatalog) _then) = __$HistorySourceCatalogCopyWithImpl;
@override @useResult
$Res call({
 String id, List<Station> stations, String? error
});




}
/// @nodoc
class __$HistorySourceCatalogCopyWithImpl<$Res>
    implements _$HistorySourceCatalogCopyWith<$Res> {
  __$HistorySourceCatalogCopyWithImpl(this._self, this._then);

  final _HistorySourceCatalog _self;
  final $Res Function(_HistorySourceCatalog) _then;

/// Create a copy of HistorySourceCatalog
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? stations = null,Object? error = freezed,}) {
  return _then(_HistorySourceCatalog(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<Station>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
