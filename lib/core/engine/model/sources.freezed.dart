// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sources.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DataSourceConfig {

 String get id; String get name; SourceProtocol get protocol; bool get enabled; bool get autoConnect; String get endpoint; String get fdsn; bool get discoverTaiwan; String get filter; int get pollSecs; bool get useSeedlink; bool get useFdsn; List<String> get streams;
/// Create a copy of DataSourceConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DataSourceConfigCopyWith<DataSourceConfig> get copyWith => _$DataSourceConfigCopyWithImpl<DataSourceConfig>(this as DataSourceConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DataSourceConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DataSourceConfig&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.protocol, _this.protocol) || other.protocol == _this.protocol)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.autoConnect, _this.autoConnect) || other.autoConnect == _this.autoConnect)&&(identical(other.endpoint, _this.endpoint) || other.endpoint == _this.endpoint)&&(identical(other.fdsn, _this.fdsn) || other.fdsn == _this.fdsn)&&(identical(other.discoverTaiwan, _this.discoverTaiwan) || other.discoverTaiwan == _this.discoverTaiwan)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.pollSecs, _this.pollSecs) || other.pollSecs == _this.pollSecs)&&(identical(other.useSeedlink, _this.useSeedlink) || other.useSeedlink == _this.useSeedlink)&&(identical(other.useFdsn, _this.useFdsn) || other.useFdsn == _this.useFdsn)&&const DeepCollectionEquality().equals(other.streams, _this.streams));
}


@override
int get hashCode {
  final _this = this as DataSourceConfig;
  return Object.hash(runtimeType,_this.id,_this.name,_this.protocol,_this.enabled,_this.autoConnect,_this.endpoint,_this.fdsn,_this.discoverTaiwan,_this.filter,_this.pollSecs,_this.useSeedlink,_this.useFdsn,const DeepCollectionEquality().hash(_this.streams));
}

@override
String toString() {
  final _this = this as DataSourceConfig;
  return 'DataSourceConfig(id: ${_this.id}, name: ${_this.name}, protocol: ${_this.protocol}, enabled: ${_this.enabled}, autoConnect: ${_this.autoConnect}, endpoint: ${_this.endpoint}, fdsn: ${_this.fdsn}, discoverTaiwan: ${_this.discoverTaiwan}, filter: ${_this.filter}, pollSecs: ${_this.pollSecs}, useSeedlink: ${_this.useSeedlink}, useFdsn: ${_this.useFdsn}, streams: ${_this.streams})';
}


}

/// @nodoc
abstract mixin class $DataSourceConfigCopyWith<$Res>  {
  factory $DataSourceConfigCopyWith(DataSourceConfig value, $Res Function(DataSourceConfig) _then) = _$DataSourceConfigCopyWithImpl;
@useResult
$Res call({
 String id, String name, SourceProtocol protocol, bool enabled, bool autoConnect, String endpoint, String fdsn, bool discoverTaiwan, String filter, int pollSecs, bool useSeedlink, bool useFdsn, List<String> streams
});




}
/// @nodoc
class _$DataSourceConfigCopyWithImpl<$Res>
    implements $DataSourceConfigCopyWith<$Res> {
  _$DataSourceConfigCopyWithImpl(this._self, this._then);

  final DataSourceConfig _self;
  final $Res Function(DataSourceConfig) _then;

/// Create a copy of DataSourceConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? protocol = null,Object? enabled = null,Object? autoConnect = null,Object? endpoint = null,Object? fdsn = null,Object? discoverTaiwan = null,Object? filter = null,Object? pollSecs = null,Object? useSeedlink = null,Object? useFdsn = null,Object? streams = null,}) {
  return _then(DataSourceConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,autoConnect: null == autoConnect ? _self.autoConnect : autoConnect // ignore: cast_nullable_to_non_nullable
as bool,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,fdsn: null == fdsn ? _self.fdsn : fdsn // ignore: cast_nullable_to_non_nullable
as String,discoverTaiwan: null == discoverTaiwan ? _self.discoverTaiwan : discoverTaiwan // ignore: cast_nullable_to_non_nullable
as bool,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,pollSecs: null == pollSecs ? _self.pollSecs : pollSecs // ignore: cast_nullable_to_non_nullable
as int,useSeedlink: null == useSeedlink ? _self.useSeedlink : useSeedlink // ignore: cast_nullable_to_non_nullable
as bool,useFdsn: null == useFdsn ? _self.useFdsn : useFdsn // ignore: cast_nullable_to_non_nullable
as bool,streams: null == streams ? _self.streams : streams // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DataSourceConfig].
extension DataSourceConfigPatterns on DataSourceConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DataSourceConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DataSourceConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DataSourceConfig value)  $default,){
final _that = this;
switch (_that) {
case _DataSourceConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DataSourceConfig value)?  $default,){
final _that = this;
switch (_that) {
case _DataSourceConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  SourceProtocol protocol,  bool enabled,  bool autoConnect,  String endpoint,  String fdsn,  bool discoverTaiwan,  String filter,  int pollSecs,  bool useSeedlink,  bool useFdsn,  List<String> streams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DataSourceConfig() when $default != null:
return $default(_that.id,_that.name,_that.protocol,_that.enabled,_that.autoConnect,_that.endpoint,_that.fdsn,_that.discoverTaiwan,_that.filter,_that.pollSecs,_that.useSeedlink,_that.useFdsn,_that.streams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  SourceProtocol protocol,  bool enabled,  bool autoConnect,  String endpoint,  String fdsn,  bool discoverTaiwan,  String filter,  int pollSecs,  bool useSeedlink,  bool useFdsn,  List<String> streams)  $default,) {final _that = this;
switch (_that) {
case _DataSourceConfig():
return $default(_that.id,_that.name,_that.protocol,_that.enabled,_that.autoConnect,_that.endpoint,_that.fdsn,_that.discoverTaiwan,_that.filter,_that.pollSecs,_that.useSeedlink,_that.useFdsn,_that.streams);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  SourceProtocol protocol,  bool enabled,  bool autoConnect,  String endpoint,  String fdsn,  bool discoverTaiwan,  String filter,  int pollSecs,  bool useSeedlink,  bool useFdsn,  List<String> streams)?  $default,) {final _that = this;
switch (_that) {
case _DataSourceConfig() when $default != null:
return $default(_that.id,_that.name,_that.protocol,_that.enabled,_that.autoConnect,_that.endpoint,_that.fdsn,_that.discoverTaiwan,_that.filter,_that.pollSecs,_that.useSeedlink,_that.useFdsn,_that.streams);case _:
  return null;

}
}

}

/// @nodoc


class _DataSourceConfig extends DataSourceConfig {
  const _DataSourceConfig({required this.id, required this.name, this.protocol = SourceProtocol.seedlink, this.enabled = true, this.autoConnect = true, required this.endpoint, this.fdsn = '', this.discoverTaiwan = false, this.filter = '', this.pollSecs = 10, this.useSeedlink = true, this.useFdsn = false, this.streams = const <String>[]}): super._();
  

@override final  String id;
@override final  String name;
@override@JsonKey() final  SourceProtocol protocol;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  bool autoConnect;
@override final  String endpoint;
@override@JsonKey() final  String fdsn;
@override@JsonKey() final  bool discoverTaiwan;
@override@JsonKey() final  String filter;
@override@JsonKey() final  int pollSecs;
@override@JsonKey() final  bool useSeedlink;
@override@JsonKey() final  bool useFdsn;
@override@JsonKey() final  List<String> streams;

/// Create a copy of DataSourceConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DataSourceConfigCopyWith<_DataSourceConfig> get copyWith => __$DataSourceConfigCopyWithImpl<_DataSourceConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DataSourceConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.protocol, protocol) || other.protocol == protocol)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.autoConnect, autoConnect) || other.autoConnect == autoConnect)&&(identical(other.endpoint, endpoint) || other.endpoint == endpoint)&&(identical(other.fdsn, fdsn) || other.fdsn == fdsn)&&(identical(other.discoverTaiwan, discoverTaiwan) || other.discoverTaiwan == discoverTaiwan)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.pollSecs, pollSecs) || other.pollSecs == pollSecs)&&(identical(other.useSeedlink, useSeedlink) || other.useSeedlink == useSeedlink)&&(identical(other.useFdsn, useFdsn) || other.useFdsn == useFdsn)&&const DeepCollectionEquality().equals(other.streams, streams));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,protocol,enabled,autoConnect,endpoint,fdsn,discoverTaiwan,filter,pollSecs,useSeedlink,useFdsn,const DeepCollectionEquality().hash(streams));
}

@override
String toString() {
    return 'DataSourceConfig(id: $id, name: $name, protocol: $protocol, enabled: $enabled, autoConnect: $autoConnect, endpoint: $endpoint, fdsn: $fdsn, discoverTaiwan: $discoverTaiwan, filter: $filter, pollSecs: $pollSecs, useSeedlink: $useSeedlink, useFdsn: $useFdsn, streams: $streams)';
}


}

/// @nodoc
abstract mixin class _$DataSourceConfigCopyWith<$Res> implements $DataSourceConfigCopyWith<$Res> {
  factory _$DataSourceConfigCopyWith(_DataSourceConfig value, $Res Function(_DataSourceConfig) _then) = __$DataSourceConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, SourceProtocol protocol, bool enabled, bool autoConnect, String endpoint, String fdsn, bool discoverTaiwan, String filter, int pollSecs, bool useSeedlink, bool useFdsn, List<String> streams
});




}
/// @nodoc
class __$DataSourceConfigCopyWithImpl<$Res>
    implements _$DataSourceConfigCopyWith<$Res> {
  __$DataSourceConfigCopyWithImpl(this._self, this._then);

  final _DataSourceConfig _self;
  final $Res Function(_DataSourceConfig) _then;

/// Create a copy of DataSourceConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? protocol = null,Object? enabled = null,Object? autoConnect = null,Object? endpoint = null,Object? fdsn = null,Object? discoverTaiwan = null,Object? filter = null,Object? pollSecs = null,Object? useSeedlink = null,Object? useFdsn = null,Object? streams = null,}) {
  return _then(_DataSourceConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,autoConnect: null == autoConnect ? _self.autoConnect : autoConnect // ignore: cast_nullable_to_non_nullable
as bool,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,fdsn: null == fdsn ? _self.fdsn : fdsn // ignore: cast_nullable_to_non_nullable
as String,discoverTaiwan: null == discoverTaiwan ? _self.discoverTaiwan : discoverTaiwan // ignore: cast_nullable_to_non_nullable
as bool,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,pollSecs: null == pollSecs ? _self.pollSecs : pollSecs // ignore: cast_nullable_to_non_nullable
as int,useSeedlink: null == useSeedlink ? _self.useSeedlink : useSeedlink // ignore: cast_nullable_to_non_nullable
as bool,useFdsn: null == useFdsn ? _self.useFdsn : useFdsn // ignore: cast_nullable_to_non_nullable
as bool,streams: null == streams ? _self.streams : streams // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$SourceStatusView {

 String get id; String get name; SourceProtocol get protocol; String get endpoint; LinkPhase get phase; String get detail; int get channels; List<String> get streams; int get availableStations;
/// Create a copy of SourceStatusView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceStatusViewCopyWith<SourceStatusView> get copyWith => _$SourceStatusViewCopyWithImpl<SourceStatusView>(this as SourceStatusView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceStatusView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceStatusView&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.protocol, _this.protocol) || other.protocol == _this.protocol)&&(identical(other.endpoint, _this.endpoint) || other.endpoint == _this.endpoint)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&(identical(other.channels, _this.channels) || other.channels == _this.channels)&&const DeepCollectionEquality().equals(other.streams, _this.streams)&&(identical(other.availableStations, _this.availableStations) || other.availableStations == _this.availableStations));
}


@override
int get hashCode {
  final _this = this as SourceStatusView;
  return Object.hash(runtimeType,_this.id,_this.name,_this.protocol,_this.endpoint,_this.phase,_this.detail,_this.channels,const DeepCollectionEquality().hash(_this.streams),_this.availableStations);
}

@override
String toString() {
  final _this = this as SourceStatusView;
  return 'SourceStatusView(id: ${_this.id}, name: ${_this.name}, protocol: ${_this.protocol}, endpoint: ${_this.endpoint}, phase: ${_this.phase}, detail: ${_this.detail}, channels: ${_this.channels}, streams: ${_this.streams}, availableStations: ${_this.availableStations})';
}


}

/// @nodoc
abstract mixin class $SourceStatusViewCopyWith<$Res>  {
  factory $SourceStatusViewCopyWith(SourceStatusView value, $Res Function(SourceStatusView) _then) = _$SourceStatusViewCopyWithImpl;
@useResult
$Res call({
 String id, String name, SourceProtocol protocol, String endpoint, LinkPhase phase, String detail, int channels, List<String> streams, int availableStations
});




}
/// @nodoc
class _$SourceStatusViewCopyWithImpl<$Res>
    implements $SourceStatusViewCopyWith<$Res> {
  _$SourceStatusViewCopyWithImpl(this._self, this._then);

  final SourceStatusView _self;
  final $Res Function(SourceStatusView) _then;

/// Create a copy of SourceStatusView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? protocol = null,Object? endpoint = null,Object? phase = null,Object? detail = null,Object? channels = null,Object? streams = null,Object? availableStations = null,}) {
  return _then(SourceStatusView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LinkPhase,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as int,streams: null == streams ? _self.streams : streams // ignore: cast_nullable_to_non_nullable
as List<String>,availableStations: null == availableStations ? _self.availableStations : availableStations // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceStatusView].
extension SourceStatusViewPatterns on SourceStatusView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceStatusView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceStatusView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceStatusView value)  $default,){
final _that = this;
switch (_that) {
case _SourceStatusView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceStatusView value)?  $default,){
final _that = this;
switch (_that) {
case _SourceStatusView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  SourceProtocol protocol,  String endpoint,  LinkPhase phase,  String detail,  int channels,  List<String> streams,  int availableStations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceStatusView() when $default != null:
return $default(_that.id,_that.name,_that.protocol,_that.endpoint,_that.phase,_that.detail,_that.channels,_that.streams,_that.availableStations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  SourceProtocol protocol,  String endpoint,  LinkPhase phase,  String detail,  int channels,  List<String> streams,  int availableStations)  $default,) {final _that = this;
switch (_that) {
case _SourceStatusView():
return $default(_that.id,_that.name,_that.protocol,_that.endpoint,_that.phase,_that.detail,_that.channels,_that.streams,_that.availableStations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  SourceProtocol protocol,  String endpoint,  LinkPhase phase,  String detail,  int channels,  List<String> streams,  int availableStations)?  $default,) {final _that = this;
switch (_that) {
case _SourceStatusView() when $default != null:
return $default(_that.id,_that.name,_that.protocol,_that.endpoint,_that.phase,_that.detail,_that.channels,_that.streams,_that.availableStations);case _:
  return null;

}
}

}

/// @nodoc


class _SourceStatusView implements SourceStatusView {
  const _SourceStatusView({required this.id, required this.name, required this.protocol, required this.endpoint, required this.phase, required this.detail, required this.channels, this.streams = const <String>[], this.availableStations = 0});
  

@override final  String id;
@override final  String name;
@override final  SourceProtocol protocol;
@override final  String endpoint;
@override final  LinkPhase phase;
@override final  String detail;
@override final  int channels;
@override@JsonKey() final  List<String> streams;
@override@JsonKey() final  int availableStations;

/// Create a copy of SourceStatusView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceStatusViewCopyWith<_SourceStatusView> get copyWith => __$SourceStatusViewCopyWithImpl<_SourceStatusView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceStatusView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.protocol, protocol) || other.protocol == protocol)&&(identical(other.endpoint, endpoint) || other.endpoint == endpoint)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.channels, channels) || other.channels == channels)&&const DeepCollectionEquality().equals(other.streams, streams)&&(identical(other.availableStations, availableStations) || other.availableStations == availableStations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,protocol,endpoint,phase,detail,channels,const DeepCollectionEquality().hash(streams),availableStations);
}

@override
String toString() {
    return 'SourceStatusView(id: $id, name: $name, protocol: $protocol, endpoint: $endpoint, phase: $phase, detail: $detail, channels: $channels, streams: $streams, availableStations: $availableStations)';
}


}

/// @nodoc
abstract mixin class _$SourceStatusViewCopyWith<$Res> implements $SourceStatusViewCopyWith<$Res> {
  factory _$SourceStatusViewCopyWith(_SourceStatusView value, $Res Function(_SourceStatusView) _then) = __$SourceStatusViewCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, SourceProtocol protocol, String endpoint, LinkPhase phase, String detail, int channels, List<String> streams, int availableStations
});




}
/// @nodoc
class __$SourceStatusViewCopyWithImpl<$Res>
    implements _$SourceStatusViewCopyWith<$Res> {
  __$SourceStatusViewCopyWithImpl(this._self, this._then);

  final _SourceStatusView _self;
  final $Res Function(_SourceStatusView) _then;

/// Create a copy of SourceStatusView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? protocol = null,Object? endpoint = null,Object? phase = null,Object? detail = null,Object? channels = null,Object? streams = null,Object? availableStations = null,}) {
  return _then(_SourceStatusView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as LinkPhase,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as int,streams: null == streams ? _self.streams : streams // ignore: cast_nullable_to_non_nullable
as List<String>,availableStations: null == availableStations ? _self.availableStations : availableStations // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$SourceTestResult {

 bool get ok; SourceProtocol get protocol; String get endpoint; int get channels; int get stations; String get detail;
/// Create a copy of SourceTestResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceTestResultCopyWith<SourceTestResult> get copyWith => _$SourceTestResultCopyWithImpl<SourceTestResult>(this as SourceTestResult, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceTestResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceTestResult&&(identical(other.ok, _this.ok) || other.ok == _this.ok)&&(identical(other.protocol, _this.protocol) || other.protocol == _this.protocol)&&(identical(other.endpoint, _this.endpoint) || other.endpoint == _this.endpoint)&&(identical(other.channels, _this.channels) || other.channels == _this.channels)&&(identical(other.stations, _this.stations) || other.stations == _this.stations)&&(identical(other.detail, _this.detail) || other.detail == _this.detail));
}


@override
int get hashCode {
  final _this = this as SourceTestResult;
  return Object.hash(runtimeType,_this.ok,_this.protocol,_this.endpoint,_this.channels,_this.stations,_this.detail);
}

@override
String toString() {
  final _this = this as SourceTestResult;
  return 'SourceTestResult(ok: ${_this.ok}, protocol: ${_this.protocol}, endpoint: ${_this.endpoint}, channels: ${_this.channels}, stations: ${_this.stations}, detail: ${_this.detail})';
}


}

/// @nodoc
abstract mixin class $SourceTestResultCopyWith<$Res>  {
  factory $SourceTestResultCopyWith(SourceTestResult value, $Res Function(SourceTestResult) _then) = _$SourceTestResultCopyWithImpl;
@useResult
$Res call({
 bool ok, SourceProtocol protocol, String endpoint, int channels, int stations, String detail
});




}
/// @nodoc
class _$SourceTestResultCopyWithImpl<$Res>
    implements $SourceTestResultCopyWith<$Res> {
  _$SourceTestResultCopyWithImpl(this._self, this._then);

  final SourceTestResult _self;
  final $Res Function(SourceTestResult) _then;

/// Create a copy of SourceTestResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ok = null,Object? protocol = null,Object? endpoint = null,Object? channels = null,Object? stations = null,Object? detail = null,}) {
  return _then(SourceTestResult(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as int,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SourceTestResult].
extension SourceTestResultPatterns on SourceTestResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceTestResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceTestResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceTestResult value)  $default,){
final _that = this;
switch (_that) {
case _SourceTestResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceTestResult value)?  $default,){
final _that = this;
switch (_that) {
case _SourceTestResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ok,  SourceProtocol protocol,  String endpoint,  int channels,  int stations,  String detail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceTestResult() when $default != null:
return $default(_that.ok,_that.protocol,_that.endpoint,_that.channels,_that.stations,_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ok,  SourceProtocol protocol,  String endpoint,  int channels,  int stations,  String detail)  $default,) {final _that = this;
switch (_that) {
case _SourceTestResult():
return $default(_that.ok,_that.protocol,_that.endpoint,_that.channels,_that.stations,_that.detail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ok,  SourceProtocol protocol,  String endpoint,  int channels,  int stations,  String detail)?  $default,) {final _that = this;
switch (_that) {
case _SourceTestResult() when $default != null:
return $default(_that.ok,_that.protocol,_that.endpoint,_that.channels,_that.stations,_that.detail);case _:
  return null;

}
}

}

/// @nodoc


class _SourceTestResult implements SourceTestResult {
  const _SourceTestResult({required this.ok, required this.protocol, required this.endpoint, required this.channels, required this.stations, required this.detail});
  

@override final  bool ok;
@override final  SourceProtocol protocol;
@override final  String endpoint;
@override final  int channels;
@override final  int stations;
@override final  String detail;

/// Create a copy of SourceTestResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceTestResultCopyWith<_SourceTestResult> get copyWith => __$SourceTestResultCopyWithImpl<_SourceTestResult>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceTestResult&&(identical(other.ok, ok) || other.ok == ok)&&(identical(other.protocol, protocol) || other.protocol == protocol)&&(identical(other.endpoint, endpoint) || other.endpoint == endpoint)&&(identical(other.channels, channels) || other.channels == channels)&&(identical(other.stations, stations) || other.stations == stations)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ok,protocol,endpoint,channels,stations,detail);
}

@override
String toString() {
    return 'SourceTestResult(ok: $ok, protocol: $protocol, endpoint: $endpoint, channels: $channels, stations: $stations, detail: $detail)';
}


}

/// @nodoc
abstract mixin class _$SourceTestResultCopyWith<$Res> implements $SourceTestResultCopyWith<$Res> {
  factory _$SourceTestResultCopyWith(_SourceTestResult value, $Res Function(_SourceTestResult) _then) = __$SourceTestResultCopyWithImpl;
@override @useResult
$Res call({
 bool ok, SourceProtocol protocol, String endpoint, int channels, int stations, String detail
});




}
/// @nodoc
class __$SourceTestResultCopyWithImpl<$Res>
    implements _$SourceTestResultCopyWith<$Res> {
  __$SourceTestResultCopyWithImpl(this._self, this._then);

  final _SourceTestResult _self;
  final $Res Function(_SourceTestResult) _then;

/// Create a copy of SourceTestResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ok = null,Object? protocol = null,Object? endpoint = null,Object? channels = null,Object? stations = null,Object? detail = null,}) {
  return _then(_SourceTestResult(
ok: null == ok ? _self.ok : ok // ignore: cast_nullable_to_non_nullable
as bool,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as int,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$HistorySourceOption {

 String get id; String get name; SourceProtocol get protocol; String get endpoint; String get filter;
/// Create a copy of HistorySourceOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HistorySourceOptionCopyWith<HistorySourceOption> get copyWith => _$HistorySourceOptionCopyWithImpl<HistorySourceOption>(this as HistorySourceOption, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HistorySourceOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HistorySourceOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.protocol, _this.protocol) || other.protocol == _this.protocol)&&(identical(other.endpoint, _this.endpoint) || other.endpoint == _this.endpoint)&&(identical(other.filter, _this.filter) || other.filter == _this.filter));
}


@override
int get hashCode {
  final _this = this as HistorySourceOption;
  return Object.hash(runtimeType,_this.id,_this.name,_this.protocol,_this.endpoint,_this.filter);
}

@override
String toString() {
  final _this = this as HistorySourceOption;
  return 'HistorySourceOption(id: ${_this.id}, name: ${_this.name}, protocol: ${_this.protocol}, endpoint: ${_this.endpoint}, filter: ${_this.filter})';
}


}

/// @nodoc
abstract mixin class $HistorySourceOptionCopyWith<$Res>  {
  factory $HistorySourceOptionCopyWith(HistorySourceOption value, $Res Function(HistorySourceOption) _then) = _$HistorySourceOptionCopyWithImpl;
@useResult
$Res call({
 String id, String name, SourceProtocol protocol, String endpoint, String filter
});




}
/// @nodoc
class _$HistorySourceOptionCopyWithImpl<$Res>
    implements $HistorySourceOptionCopyWith<$Res> {
  _$HistorySourceOptionCopyWithImpl(this._self, this._then);

  final HistorySourceOption _self;
  final $Res Function(HistorySourceOption) _then;

/// Create a copy of HistorySourceOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? protocol = null,Object? endpoint = null,Object? filter = null,}) {
  return _then(HistorySourceOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HistorySourceOption].
extension HistorySourceOptionPatterns on HistorySourceOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HistorySourceOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HistorySourceOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HistorySourceOption value)  $default,){
final _that = this;
switch (_that) {
case _HistorySourceOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HistorySourceOption value)?  $default,){
final _that = this;
switch (_that) {
case _HistorySourceOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  SourceProtocol protocol,  String endpoint,  String filter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HistorySourceOption() when $default != null:
return $default(_that.id,_that.name,_that.protocol,_that.endpoint,_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  SourceProtocol protocol,  String endpoint,  String filter)  $default,) {final _that = this;
switch (_that) {
case _HistorySourceOption():
return $default(_that.id,_that.name,_that.protocol,_that.endpoint,_that.filter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  SourceProtocol protocol,  String endpoint,  String filter)?  $default,) {final _that = this;
switch (_that) {
case _HistorySourceOption() when $default != null:
return $default(_that.id,_that.name,_that.protocol,_that.endpoint,_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class _HistorySourceOption implements HistorySourceOption {
  const _HistorySourceOption({required this.id, required this.name, required this.protocol, required this.endpoint, required this.filter});
  

@override final  String id;
@override final  String name;
@override final  SourceProtocol protocol;
@override final  String endpoint;
@override final  String filter;

/// Create a copy of HistorySourceOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HistorySourceOptionCopyWith<_HistorySourceOption> get copyWith => __$HistorySourceOptionCopyWithImpl<_HistorySourceOption>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HistorySourceOption&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.protocol, protocol) || other.protocol == protocol)&&(identical(other.endpoint, endpoint) || other.endpoint == endpoint)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,protocol,endpoint,filter);
}

@override
String toString() {
    return 'HistorySourceOption(id: $id, name: $name, protocol: $protocol, endpoint: $endpoint, filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$HistorySourceOptionCopyWith<$Res> implements $HistorySourceOptionCopyWith<$Res> {
  factory _$HistorySourceOptionCopyWith(_HistorySourceOption value, $Res Function(_HistorySourceOption) _then) = __$HistorySourceOptionCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, SourceProtocol protocol, String endpoint, String filter
});




}
/// @nodoc
class __$HistorySourceOptionCopyWithImpl<$Res>
    implements _$HistorySourceOptionCopyWith<$Res> {
  __$HistorySourceOptionCopyWithImpl(this._self, this._then);

  final _HistorySourceOption _self;
  final $Res Function(_HistorySourceOption) _then;

/// Create a copy of HistorySourceOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? protocol = null,Object? endpoint = null,Object? filter = null,}) {
  return _then(_HistorySourceOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SourcePreset {

 String get name; SourceProtocol get protocol; String get endpoint; String get fdsn; String get filter; int get pollSecs;
/// Create a copy of SourcePreset
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourcePresetCopyWith<SourcePreset> get copyWith => _$SourcePresetCopyWithImpl<SourcePreset>(this as SourcePreset, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourcePreset;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourcePreset&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.protocol, _this.protocol) || other.protocol == _this.protocol)&&(identical(other.endpoint, _this.endpoint) || other.endpoint == _this.endpoint)&&(identical(other.fdsn, _this.fdsn) || other.fdsn == _this.fdsn)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.pollSecs, _this.pollSecs) || other.pollSecs == _this.pollSecs));
}


@override
int get hashCode {
  final _this = this as SourcePreset;
  return Object.hash(runtimeType,_this.name,_this.protocol,_this.endpoint,_this.fdsn,_this.filter,_this.pollSecs);
}

@override
String toString() {
  final _this = this as SourcePreset;
  return 'SourcePreset(name: ${_this.name}, protocol: ${_this.protocol}, endpoint: ${_this.endpoint}, fdsn: ${_this.fdsn}, filter: ${_this.filter}, pollSecs: ${_this.pollSecs})';
}


}

/// @nodoc
abstract mixin class $SourcePresetCopyWith<$Res>  {
  factory $SourcePresetCopyWith(SourcePreset value, $Res Function(SourcePreset) _then) = _$SourcePresetCopyWithImpl;
@useResult
$Res call({
 String name, SourceProtocol protocol, String endpoint, String fdsn, String filter, int pollSecs
});




}
/// @nodoc
class _$SourcePresetCopyWithImpl<$Res>
    implements $SourcePresetCopyWith<$Res> {
  _$SourcePresetCopyWithImpl(this._self, this._then);

  final SourcePreset _self;
  final $Res Function(SourcePreset) _then;

/// Create a copy of SourcePreset
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? protocol = null,Object? endpoint = null,Object? fdsn = null,Object? filter = null,Object? pollSecs = null,}) {
  return _then(SourcePreset(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,fdsn: null == fdsn ? _self.fdsn : fdsn // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,pollSecs: null == pollSecs ? _self.pollSecs : pollSecs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SourcePreset].
extension SourcePresetPatterns on SourcePreset {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourcePreset value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourcePreset() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourcePreset value)  $default,){
final _that = this;
switch (_that) {
case _SourcePreset():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourcePreset value)?  $default,){
final _that = this;
switch (_that) {
case _SourcePreset() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  SourceProtocol protocol,  String endpoint,  String fdsn,  String filter,  int pollSecs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourcePreset() when $default != null:
return $default(_that.name,_that.protocol,_that.endpoint,_that.fdsn,_that.filter,_that.pollSecs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  SourceProtocol protocol,  String endpoint,  String fdsn,  String filter,  int pollSecs)  $default,) {final _that = this;
switch (_that) {
case _SourcePreset():
return $default(_that.name,_that.protocol,_that.endpoint,_that.fdsn,_that.filter,_that.pollSecs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  SourceProtocol protocol,  String endpoint,  String fdsn,  String filter,  int pollSecs)?  $default,) {final _that = this;
switch (_that) {
case _SourcePreset() when $default != null:
return $default(_that.name,_that.protocol,_that.endpoint,_that.fdsn,_that.filter,_that.pollSecs);case _:
  return null;

}
}

}

/// @nodoc


class _SourcePreset implements SourcePreset {
  const _SourcePreset({required this.name, required this.protocol, required this.endpoint, this.fdsn = '', this.filter = '', this.pollSecs = 10});
  

@override final  String name;
@override final  SourceProtocol protocol;
@override final  String endpoint;
@override@JsonKey() final  String fdsn;
@override@JsonKey() final  String filter;
@override@JsonKey() final  int pollSecs;

/// Create a copy of SourcePreset
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourcePresetCopyWith<_SourcePreset> get copyWith => __$SourcePresetCopyWithImpl<_SourcePreset>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourcePreset&&(identical(other.name, name) || other.name == name)&&(identical(other.protocol, protocol) || other.protocol == protocol)&&(identical(other.endpoint, endpoint) || other.endpoint == endpoint)&&(identical(other.fdsn, fdsn) || other.fdsn == fdsn)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.pollSecs, pollSecs) || other.pollSecs == pollSecs));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,protocol,endpoint,fdsn,filter,pollSecs);
}

@override
String toString() {
    return 'SourcePreset(name: $name, protocol: $protocol, endpoint: $endpoint, fdsn: $fdsn, filter: $filter, pollSecs: $pollSecs)';
}


}

/// @nodoc
abstract mixin class _$SourcePresetCopyWith<$Res> implements $SourcePresetCopyWith<$Res> {
  factory _$SourcePresetCopyWith(_SourcePreset value, $Res Function(_SourcePreset) _then) = __$SourcePresetCopyWithImpl;
@override @useResult
$Res call({
 String name, SourceProtocol protocol, String endpoint, String fdsn, String filter, int pollSecs
});




}
/// @nodoc
class __$SourcePresetCopyWithImpl<$Res>
    implements _$SourcePresetCopyWith<$Res> {
  __$SourcePresetCopyWithImpl(this._self, this._then);

  final _SourcePreset _self;
  final $Res Function(_SourcePreset) _then;

/// Create a copy of SourcePreset
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? protocol = null,Object? endpoint = null,Object? fdsn = null,Object? filter = null,Object? pollSecs = null,}) {
  return _then(_SourcePreset(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,protocol: null == protocol ? _self.protocol : protocol // ignore: cast_nullable_to_non_nullable
as SourceProtocol,endpoint: null == endpoint ? _self.endpoint : endpoint // ignore: cast_nullable_to_non_nullable
as String,fdsn: null == fdsn ? _self.fdsn : fdsn // ignore: cast_nullable_to_non_nullable
as String,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as String,pollSecs: null == pollSecs ? _self.pollSecs : pollSecs // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
