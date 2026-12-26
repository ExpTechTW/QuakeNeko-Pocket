// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogItem {

 String get id; double get time; double get lat; double get lon; double? get depthKm; double? get magnitude; String? get magType; String get place;
/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogItemCopyWith<CatalogItem> get copyWith => _$CatalogItemCopyWithImpl<CatalogItem>(this as CatalogItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.depthKm, _this.depthKm) || other.depthKm == _this.depthKm)&&(identical(other.magnitude, _this.magnitude) || other.magnitude == _this.magnitude)&&(identical(other.magType, _this.magType) || other.magType == _this.magType)&&(identical(other.place, _this.place) || other.place == _this.place));
}


@override
int get hashCode {
  final _this = this as CatalogItem;
  return Object.hash(runtimeType,_this.id,_this.time,_this.lat,_this.lon,_this.depthKm,_this.magnitude,_this.magType,_this.place);
}

@override
String toString() {
  final _this = this as CatalogItem;
  return 'CatalogItem(id: ${_this.id}, time: ${_this.time}, lat: ${_this.lat}, lon: ${_this.lon}, depthKm: ${_this.depthKm}, magnitude: ${_this.magnitude}, magType: ${_this.magType}, place: ${_this.place})';
}


}

/// @nodoc
abstract mixin class $CatalogItemCopyWith<$Res>  {
  factory $CatalogItemCopyWith(CatalogItem value, $Res Function(CatalogItem) _then) = _$CatalogItemCopyWithImpl;
@useResult
$Res call({
 String id, double time, double lat, double lon, double? depthKm, double? magnitude, String? magType, String place
});




}
/// @nodoc
class _$CatalogItemCopyWithImpl<$Res>
    implements $CatalogItemCopyWith<$Res> {
  _$CatalogItemCopyWithImpl(this._self, this._then);

  final CatalogItem _self;
  final $Res Function(CatalogItem) _then;

/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? time = null,Object? lat = null,Object? lon = null,Object? depthKm = freezed,Object? magnitude = freezed,Object? magType = freezed,Object? place = null,}) {
  return _then(CatalogItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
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


/// Adds pattern-matching-related methods to [CatalogItem].
extension CatalogItemPatterns on CatalogItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogItem value)  $default,){
final _that = this;
switch (_that) {
case _CatalogItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogItem value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  double time,  double lat,  double lon,  double? depthKm,  double? magnitude,  String? magType,  String place)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
return $default(_that.id,_that.time,_that.lat,_that.lon,_that.depthKm,_that.magnitude,_that.magType,_that.place);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  double time,  double lat,  double lon,  double? depthKm,  double? magnitude,  String? magType,  String place)  $default,) {final _that = this;
switch (_that) {
case _CatalogItem():
return $default(_that.id,_that.time,_that.lat,_that.lon,_that.depthKm,_that.magnitude,_that.magType,_that.place);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  double time,  double lat,  double lon,  double? depthKm,  double? magnitude,  String? magType,  String place)?  $default,) {final _that = this;
switch (_that) {
case _CatalogItem() when $default != null:
return $default(_that.id,_that.time,_that.lat,_that.lon,_that.depthKm,_that.magnitude,_that.magType,_that.place);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogItem implements CatalogItem {
  const _CatalogItem({required this.id, required this.time, required this.lat, required this.lon, required this.depthKm, required this.magnitude, required this.magType, required this.place});
  

@override final  String id;
@override final  double time;
@override final  double lat;
@override final  double lon;
@override final  double? depthKm;
@override final  double? magnitude;
@override final  String? magType;
@override final  String place;

/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogItemCopyWith<_CatalogItem> get copyWith => __$CatalogItemCopyWithImpl<_CatalogItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogItem&&(identical(other.id, id) || other.id == id)&&(identical(other.time, time) || other.time == time)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.depthKm, depthKm) || other.depthKm == depthKm)&&(identical(other.magnitude, magnitude) || other.magnitude == magnitude)&&(identical(other.magType, magType) || other.magType == magType)&&(identical(other.place, place) || other.place == place));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,time,lat,lon,depthKm,magnitude,magType,place);
}

@override
String toString() {
    return 'CatalogItem(id: $id, time: $time, lat: $lat, lon: $lon, depthKm: $depthKm, magnitude: $magnitude, magType: $magType, place: $place)';
}


}

/// @nodoc
abstract mixin class _$CatalogItemCopyWith<$Res> implements $CatalogItemCopyWith<$Res> {
  factory _$CatalogItemCopyWith(_CatalogItem value, $Res Function(_CatalogItem) _then) = __$CatalogItemCopyWithImpl;
@override @useResult
$Res call({
 String id, double time, double lat, double lon, double? depthKm, double? magnitude, String? magType, String place
});




}
/// @nodoc
class __$CatalogItemCopyWithImpl<$Res>
    implements _$CatalogItemCopyWith<$Res> {
  __$CatalogItemCopyWithImpl(this._self, this._then);

  final _CatalogItem _self;
  final $Res Function(_CatalogItem) _then;

/// Create a copy of CatalogItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? time = null,Object? lat = null,Object? lon = null,Object? depthKm = freezed,Object? magnitude = freezed,Object? magType = freezed,Object? place = null,}) {
  return _then(_CatalogItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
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
mixin _$CatalogView {

 CatalogState get state; List<CatalogItem> get items; double? get fetchedAt; MessageView? get message;
/// Create a copy of CatalogView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogViewCopyWith<CatalogView> get copyWith => _$CatalogViewCopyWithImpl<CatalogView>(this as CatalogView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CatalogView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogView&&(identical(other.state, _this.state) || other.state == _this.state)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.fetchedAt, _this.fetchedAt) || other.fetchedAt == _this.fetchedAt)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as CatalogView;
  return Object.hash(runtimeType,_this.state,const DeepCollectionEquality().hash(_this.items),_this.fetchedAt,_this.message);
}

@override
String toString() {
  final _this = this as CatalogView;
  return 'CatalogView(state: ${_this.state}, items: ${_this.items}, fetchedAt: ${_this.fetchedAt}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $CatalogViewCopyWith<$Res>  {
  factory $CatalogViewCopyWith(CatalogView value, $Res Function(CatalogView) _then) = _$CatalogViewCopyWithImpl;
@useResult
$Res call({
 CatalogState state, List<CatalogItem> items, double? fetchedAt, MessageView? message
});


$MessageViewCopyWith<$Res>? get message;

}
/// @nodoc
class _$CatalogViewCopyWithImpl<$Res>
    implements $CatalogViewCopyWith<$Res> {
  _$CatalogViewCopyWithImpl(this._self, this._then);

  final CatalogView _self;
  final $Res Function(CatalogView) _then;

/// Create a copy of CatalogView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? state = null,Object? items = null,Object? fetchedAt = freezed,Object? message = freezed,}) {
  return _then(CatalogView(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CatalogState,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as double?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageView?,
  ));
}
/// Create a copy of CatalogView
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
}
}


/// Adds pattern-matching-related methods to [CatalogView].
extension CatalogViewPatterns on CatalogView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogView value)  $default,){
final _that = this;
switch (_that) {
case _CatalogView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogView value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CatalogState state,  List<CatalogItem> items,  double? fetchedAt,  MessageView? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogView() when $default != null:
return $default(_that.state,_that.items,_that.fetchedAt,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CatalogState state,  List<CatalogItem> items,  double? fetchedAt,  MessageView? message)  $default,) {final _that = this;
switch (_that) {
case _CatalogView():
return $default(_that.state,_that.items,_that.fetchedAt,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CatalogState state,  List<CatalogItem> items,  double? fetchedAt,  MessageView? message)?  $default,) {final _that = this;
switch (_that) {
case _CatalogView() when $default != null:
return $default(_that.state,_that.items,_that.fetchedAt,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogView implements CatalogView {
  const _CatalogView({required this.state, required this.items, required this.fetchedAt, required this.message});
  

@override final  CatalogState state;
@override final  List<CatalogItem> items;
@override final  double? fetchedAt;
@override final  MessageView? message;

/// Create a copy of CatalogView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogViewCopyWith<_CatalogView> get copyWith => __$CatalogViewCopyWithImpl<_CatalogView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogView&&(identical(other.state, state) || other.state == state)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.fetchedAt, fetchedAt) || other.fetchedAt == fetchedAt)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,state,const DeepCollectionEquality().hash(items),fetchedAt,message);
}

@override
String toString() {
    return 'CatalogView(state: $state, items: $items, fetchedAt: $fetchedAt, message: $message)';
}


}

/// @nodoc
abstract mixin class _$CatalogViewCopyWith<$Res> implements $CatalogViewCopyWith<$Res> {
  factory _$CatalogViewCopyWith(_CatalogView value, $Res Function(_CatalogView) _then) = __$CatalogViewCopyWithImpl;
@override @useResult
$Res call({
 CatalogState state, List<CatalogItem> items, double? fetchedAt, MessageView? message
});


@override $MessageViewCopyWith<$Res>? get message;

}
/// @nodoc
class __$CatalogViewCopyWithImpl<$Res>
    implements _$CatalogViewCopyWith<$Res> {
  __$CatalogViewCopyWithImpl(this._self, this._then);

  final _CatalogView _self;
  final $Res Function(_CatalogView) _then;

/// Create a copy of CatalogView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? state = null,Object? items = null,Object? fetchedAt = freezed,Object? message = freezed,}) {
  return _then(_CatalogView(
state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as CatalogState,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<CatalogItem>,fetchedAt: freezed == fetchedAt ? _self.fetchedAt : fetchedAt // ignore: cast_nullable_to_non_nullable
as double?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as MessageView?,
  ));
}

/// Create a copy of CatalogView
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
}
}

/// @nodoc
mixin _$SavedSource {

 String get kind; String get id;
/// Create a copy of SavedSource
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedSourceCopyWith<SavedSource> get copyWith => _$SavedSourceCopyWithImpl<SavedSource>(this as SavedSource, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SavedSource;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedSource&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id));
}


@override
int get hashCode {
  final _this = this as SavedSource;
  return Object.hash(runtimeType,_this.kind,_this.id);
}

@override
String toString() {
  final _this = this as SavedSource;
  return 'SavedSource(kind: ${_this.kind}, id: ${_this.id})';
}


}

/// @nodoc
abstract mixin class $SavedSourceCopyWith<$Res>  {
  factory $SavedSourceCopyWith(SavedSource value, $Res Function(SavedSource) _then) = _$SavedSourceCopyWithImpl;
@useResult
$Res call({
 String kind, String id
});




}
/// @nodoc
class _$SavedSourceCopyWithImpl<$Res>
    implements $SavedSourceCopyWith<$Res> {
  _$SavedSourceCopyWithImpl(this._self, this._then);

  final SavedSource _self;
  final $Res Function(SavedSource) _then;

/// Create a copy of SavedSource
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,}) {
  return _then(SavedSource(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedSource].
extension SavedSourcePatterns on SavedSource {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedSource value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedSource() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedSource value)  $default,){
final _that = this;
switch (_that) {
case _SavedSource():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedSource value)?  $default,){
final _that = this;
switch (_that) {
case _SavedSource() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String id)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedSource() when $default != null:
return $default(_that.kind,_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String id)  $default,) {final _that = this;
switch (_that) {
case _SavedSource():
return $default(_that.kind,_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String id)?  $default,) {final _that = this;
switch (_that) {
case _SavedSource() when $default != null:
return $default(_that.kind,_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _SavedSource implements SavedSource {
  const _SavedSource({required this.kind, required this.id});
  

@override final  String kind;
@override final  String id;

/// Create a copy of SavedSource
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedSourceCopyWith<_SavedSource> get copyWith => __$SavedSourceCopyWithImpl<_SavedSource>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedSource&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,id);
}

@override
String toString() {
    return 'SavedSource(kind: $kind, id: $id)';
}


}

/// @nodoc
abstract mixin class _$SavedSourceCopyWith<$Res> implements $SavedSourceCopyWith<$Res> {
  factory _$SavedSourceCopyWith(_SavedSource value, $Res Function(_SavedSource) _then) = __$SavedSourceCopyWithImpl;
@override @useResult
$Res call({
 String kind, String id
});




}
/// @nodoc
class __$SavedSourceCopyWithImpl<$Res>
    implements _$SavedSourceCopyWith<$Res> {
  __$SavedSourceCopyWithImpl(this._self, this._then);

  final _SavedSource _self;
  final $Res Function(_SavedSource) _then;

/// Create a copy of SavedSource
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,}) {
  return _then(_SavedSource(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SavedEvent {

 String get path; String get name; double? get time; double? get magnitude; String? get magType; int get nPicks; bool get located; double? get lat; double? get lon; SavedSource? get source;
/// Create a copy of SavedEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedEventCopyWith<SavedEvent> get copyWith => _$SavedEventCopyWithImpl<SavedEvent>(this as SavedEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SavedEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedEvent&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.magnitude, _this.magnitude) || other.magnitude == _this.magnitude)&&(identical(other.magType, _this.magType) || other.magType == _this.magType)&&(identical(other.nPicks, _this.nPicks) || other.nPicks == _this.nPicks)&&(identical(other.located, _this.located) || other.located == _this.located)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.source, _this.source) || other.source == _this.source));
}


@override
int get hashCode {
  final _this = this as SavedEvent;
  return Object.hash(runtimeType,_this.path,_this.name,_this.time,_this.magnitude,_this.magType,_this.nPicks,_this.located,_this.lat,_this.lon,_this.source);
}

@override
String toString() {
  final _this = this as SavedEvent;
  return 'SavedEvent(path: ${_this.path}, name: ${_this.name}, time: ${_this.time}, magnitude: ${_this.magnitude}, magType: ${_this.magType}, nPicks: ${_this.nPicks}, located: ${_this.located}, lat: ${_this.lat}, lon: ${_this.lon}, source: ${_this.source})';
}


}

/// @nodoc
abstract mixin class $SavedEventCopyWith<$Res>  {
  factory $SavedEventCopyWith(SavedEvent value, $Res Function(SavedEvent) _then) = _$SavedEventCopyWithImpl;
@useResult
$Res call({
 String path, String name, double? time, double? magnitude, String? magType, int nPicks, bool located, double? lat, double? lon, SavedSource? source
});


$SavedSourceCopyWith<$Res>? get source;

}
/// @nodoc
class _$SavedEventCopyWithImpl<$Res>
    implements $SavedEventCopyWith<$Res> {
  _$SavedEventCopyWithImpl(this._self, this._then);

  final SavedEvent _self;
  final $Res Function(SavedEvent) _then;

/// Create a copy of SavedEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? name = null,Object? time = freezed,Object? magnitude = freezed,Object? magType = freezed,Object? nPicks = null,Object? located = null,Object? lat = freezed,Object? lon = freezed,Object? source = freezed,}) {
  return _then(SavedEvent(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as double?,magType: freezed == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String?,nPicks: null == nPicks ? _self.nPicks : nPicks // ignore: cast_nullable_to_non_nullable
as int,located: null == located ? _self.located : located // ignore: cast_nullable_to_non_nullable
as bool,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SavedSource?,
  ));
}
/// Create a copy of SavedEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SavedSourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SavedSourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}


/// Adds pattern-matching-related methods to [SavedEvent].
extension SavedEventPatterns on SavedEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedEvent value)  $default,){
final _that = this;
switch (_that) {
case _SavedEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedEvent value)?  $default,){
final _that = this;
switch (_that) {
case _SavedEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String name,  double? time,  double? magnitude,  String? magType,  int nPicks,  bool located,  double? lat,  double? lon,  SavedSource? source)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedEvent() when $default != null:
return $default(_that.path,_that.name,_that.time,_that.magnitude,_that.magType,_that.nPicks,_that.located,_that.lat,_that.lon,_that.source);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String name,  double? time,  double? magnitude,  String? magType,  int nPicks,  bool located,  double? lat,  double? lon,  SavedSource? source)  $default,) {final _that = this;
switch (_that) {
case _SavedEvent():
return $default(_that.path,_that.name,_that.time,_that.magnitude,_that.magType,_that.nPicks,_that.located,_that.lat,_that.lon,_that.source);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String name,  double? time,  double? magnitude,  String? magType,  int nPicks,  bool located,  double? lat,  double? lon,  SavedSource? source)?  $default,) {final _that = this;
switch (_that) {
case _SavedEvent() when $default != null:
return $default(_that.path,_that.name,_that.time,_that.magnitude,_that.magType,_that.nPicks,_that.located,_that.lat,_that.lon,_that.source);case _:
  return null;

}
}

}

/// @nodoc


class _SavedEvent implements SavedEvent {
  const _SavedEvent({required this.path, required this.name, required this.time, required this.magnitude, required this.magType, required this.nPicks, required this.located, required this.lat, required this.lon, required this.source});
  

@override final  String path;
@override final  String name;
@override final  double? time;
@override final  double? magnitude;
@override final  String? magType;
@override final  int nPicks;
@override final  bool located;
@override final  double? lat;
@override final  double? lon;
@override final  SavedSource? source;

/// Create a copy of SavedEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedEventCopyWith<_SavedEvent> get copyWith => __$SavedEventCopyWithImpl<_SavedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedEvent&&(identical(other.path, path) || other.path == path)&&(identical(other.name, name) || other.name == name)&&(identical(other.time, time) || other.time == time)&&(identical(other.magnitude, magnitude) || other.magnitude == magnitude)&&(identical(other.magType, magType) || other.magType == magType)&&(identical(other.nPicks, nPicks) || other.nPicks == nPicks)&&(identical(other.located, located) || other.located == located)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.source, source) || other.source == source));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path,name,time,magnitude,magType,nPicks,located,lat,lon,source);
}

@override
String toString() {
    return 'SavedEvent(path: $path, name: $name, time: $time, magnitude: $magnitude, magType: $magType, nPicks: $nPicks, located: $located, lat: $lat, lon: $lon, source: $source)';
}


}

/// @nodoc
abstract mixin class _$SavedEventCopyWith<$Res> implements $SavedEventCopyWith<$Res> {
  factory _$SavedEventCopyWith(_SavedEvent value, $Res Function(_SavedEvent) _then) = __$SavedEventCopyWithImpl;
@override @useResult
$Res call({
 String path, String name, double? time, double? magnitude, String? magType, int nPicks, bool located, double? lat, double? lon, SavedSource? source
});


@override $SavedSourceCopyWith<$Res>? get source;

}
/// @nodoc
class __$SavedEventCopyWithImpl<$Res>
    implements _$SavedEventCopyWith<$Res> {
  __$SavedEventCopyWithImpl(this._self, this._then);

  final _SavedEvent _self;
  final $Res Function(_SavedEvent) _then;

/// Create a copy of SavedEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? name = null,Object? time = freezed,Object? magnitude = freezed,Object? magType = freezed,Object? nPicks = null,Object? located = null,Object? lat = freezed,Object? lon = freezed,Object? source = freezed,}) {
  return _then(_SavedEvent(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,magnitude: freezed == magnitude ? _self.magnitude : magnitude // ignore: cast_nullable_to_non_nullable
as double?,magType: freezed == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String?,nPicks: null == nPicks ? _self.nPicks : nPicks // ignore: cast_nullable_to_non_nullable
as int,located: null == located ? _self.located : located // ignore: cast_nullable_to_non_nullable
as bool,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,source: freezed == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as SavedSource?,
  ));
}

/// Create a copy of SavedEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SavedSourceCopyWith<$Res>? get source {
    if (_self.source == null) {
    return null;
  }

  return $SavedSourceCopyWith<$Res>(_self.source!, (value) {
    return _then(_self.copyWith(source: value));
  });
}
}

/// @nodoc
mixin _$SavedEventsView {

 String get dir; List<SavedEvent> get items;
/// Create a copy of SavedEventsView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedEventsViewCopyWith<SavedEventsView> get copyWith => _$SavedEventsViewCopyWithImpl<SavedEventsView>(this as SavedEventsView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SavedEventsView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedEventsView&&(identical(other.dir, _this.dir) || other.dir == _this.dir)&&const DeepCollectionEquality().equals(other.items, _this.items));
}


@override
int get hashCode {
  final _this = this as SavedEventsView;
  return Object.hash(runtimeType,_this.dir,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as SavedEventsView;
  return 'SavedEventsView(dir: ${_this.dir}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $SavedEventsViewCopyWith<$Res>  {
  factory $SavedEventsViewCopyWith(SavedEventsView value, $Res Function(SavedEventsView) _then) = _$SavedEventsViewCopyWithImpl;
@useResult
$Res call({
 String dir, List<SavedEvent> items
});




}
/// @nodoc
class _$SavedEventsViewCopyWithImpl<$Res>
    implements $SavedEventsViewCopyWith<$Res> {
  _$SavedEventsViewCopyWithImpl(this._self, this._then);

  final SavedEventsView _self;
  final $Res Function(SavedEventsView) _then;

/// Create a copy of SavedEventsView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dir = null,Object? items = null,}) {
  return _then(SavedEventsView(
dir: null == dir ? _self.dir : dir // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SavedEvent>,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedEventsView].
extension SavedEventsViewPatterns on SavedEventsView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedEventsView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedEventsView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedEventsView value)  $default,){
final _that = this;
switch (_that) {
case _SavedEventsView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedEventsView value)?  $default,){
final _that = this;
switch (_that) {
case _SavedEventsView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dir,  List<SavedEvent> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedEventsView() when $default != null:
return $default(_that.dir,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dir,  List<SavedEvent> items)  $default,) {final _that = this;
switch (_that) {
case _SavedEventsView():
return $default(_that.dir,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dir,  List<SavedEvent> items)?  $default,) {final _that = this;
switch (_that) {
case _SavedEventsView() when $default != null:
return $default(_that.dir,_that.items);case _:
  return null;

}
}

}

/// @nodoc


class _SavedEventsView implements SavedEventsView {
  const _SavedEventsView({required this.dir, required this.items});
  

@override final  String dir;
@override final  List<SavedEvent> items;

/// Create a copy of SavedEventsView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedEventsViewCopyWith<_SavedEventsView> get copyWith => __$SavedEventsViewCopyWithImpl<_SavedEventsView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedEventsView&&(identical(other.dir, dir) || other.dir == dir)&&const DeepCollectionEquality().equals(other.items, items));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dir,const DeepCollectionEquality().hash(items));
}

@override
String toString() {
    return 'SavedEventsView(dir: $dir, items: $items)';
}


}

/// @nodoc
abstract mixin class _$SavedEventsViewCopyWith<$Res> implements $SavedEventsViewCopyWith<$Res> {
  factory _$SavedEventsViewCopyWith(_SavedEventsView value, $Res Function(_SavedEventsView) _then) = __$SavedEventsViewCopyWithImpl;
@override @useResult
$Res call({
 String dir, List<SavedEvent> items
});




}
/// @nodoc
class __$SavedEventsViewCopyWithImpl<$Res>
    implements _$SavedEventsViewCopyWith<$Res> {
  __$SavedEventsViewCopyWithImpl(this._self, this._then);

  final _SavedEventsView _self;
  final $Res Function(_SavedEventsView) _then;

/// Create a copy of SavedEventsView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dir = null,Object? items = null,}) {
  return _then(_SavedEventsView(
dir: null == dir ? _self.dir : dir // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SavedEvent>,
  ));
}


}

/// @nodoc
mixin _$ReviewRef {

 ReviewKind get kind; String get id; double? get time; List<String> get stations;
/// Create a copy of ReviewRef
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReviewRefCopyWith<ReviewRef> get copyWith => _$ReviewRefCopyWithImpl<ReviewRef>(this as ReviewRef, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReviewRef;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReviewRef&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.time, _this.time) || other.time == _this.time)&&const DeepCollectionEquality().equals(other.stations, _this.stations));
}


@override
int get hashCode {
  final _this = this as ReviewRef;
  return Object.hash(runtimeType,_this.kind,_this.id,_this.time,const DeepCollectionEquality().hash(_this.stations));
}

@override
String toString() {
  final _this = this as ReviewRef;
  return 'ReviewRef(kind: ${_this.kind}, id: ${_this.id}, time: ${_this.time}, stations: ${_this.stations})';
}


}

/// @nodoc
abstract mixin class $ReviewRefCopyWith<$Res>  {
  factory $ReviewRefCopyWith(ReviewRef value, $Res Function(ReviewRef) _then) = _$ReviewRefCopyWithImpl;
@useResult
$Res call({
 ReviewKind kind, String id, double? time, List<String> stations
});




}
/// @nodoc
class _$ReviewRefCopyWithImpl<$Res>
    implements $ReviewRefCopyWith<$Res> {
  _$ReviewRefCopyWithImpl(this._self, this._then);

  final ReviewRef _self;
  final $Res Function(ReviewRef) _then;

/// Create a copy of ReviewRef
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,Object? time = freezed,Object? stations = null,}) {
  return _then(ReviewRef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ReviewKind,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReviewRef].
extension ReviewRefPatterns on ReviewRef {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReviewRef value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReviewRef() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReviewRef value)  $default,){
final _that = this;
switch (_that) {
case _ReviewRef():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReviewRef value)?  $default,){
final _that = this;
switch (_that) {
case _ReviewRef() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReviewKind kind,  String id,  double? time,  List<String> stations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReviewRef() when $default != null:
return $default(_that.kind,_that.id,_that.time,_that.stations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReviewKind kind,  String id,  double? time,  List<String> stations)  $default,) {final _that = this;
switch (_that) {
case _ReviewRef():
return $default(_that.kind,_that.id,_that.time,_that.stations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReviewKind kind,  String id,  double? time,  List<String> stations)?  $default,) {final _that = this;
switch (_that) {
case _ReviewRef() when $default != null:
return $default(_that.kind,_that.id,_that.time,_that.stations);case _:
  return null;

}
}

}

/// @nodoc


class _ReviewRef extends ReviewRef {
  const _ReviewRef({required this.kind, required this.id, this.time, this.stations = const <String>[]}): super._();
  

@override final  ReviewKind kind;
@override final  String id;
@override final  double? time;
@override@JsonKey() final  List<String> stations;

/// Create a copy of ReviewRef
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReviewRefCopyWith<_ReviewRef> get copyWith => __$ReviewRefCopyWithImpl<_ReviewRef>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReviewRef&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.time, time) || other.time == time)&&const DeepCollectionEquality().equals(other.stations, stations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,id,time,const DeepCollectionEquality().hash(stations));
}

@override
String toString() {
    return 'ReviewRef(kind: $kind, id: $id, time: $time, stations: $stations)';
}


}

/// @nodoc
abstract mixin class _$ReviewRefCopyWith<$Res> implements $ReviewRefCopyWith<$Res> {
  factory _$ReviewRefCopyWith(_ReviewRef value, $Res Function(_ReviewRef) _then) = __$ReviewRefCopyWithImpl;
@override @useResult
$Res call({
 ReviewKind kind, String id, double? time, List<String> stations
});




}
/// @nodoc
class __$ReviewRefCopyWithImpl<$Res>
    implements _$ReviewRefCopyWith<$Res> {
  __$ReviewRefCopyWithImpl(this._self, this._then);

  final _ReviewRef _self;
  final $Res Function(_ReviewRef) _then;

/// Create a copy of ReviewRef
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? time = freezed,Object? stations = null,}) {
  return _then(_ReviewRef(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ReviewKind,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,time: freezed == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double?,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
