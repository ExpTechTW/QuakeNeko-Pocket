// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pick.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickItem {

 String get id; String? get eventId; String get nslc; String get phase; double get time; double? get uncertainty; int get weight; Polarity get polarity; String get source; String get method; double? get probability;
/// Create a copy of PickItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickItemCopyWith<PickItem> get copyWith => _$PickItemCopyWithImpl<PickItem>(this as PickItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PickItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.eventId, _this.eventId) || other.eventId == _this.eventId)&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.phase, _this.phase) || other.phase == _this.phase)&&(identical(other.time, _this.time) || other.time == _this.time)&&(identical(other.uncertainty, _this.uncertainty) || other.uncertainty == _this.uncertainty)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.polarity, _this.polarity) || other.polarity == _this.polarity)&&(identical(other.source, _this.source) || other.source == _this.source)&&(identical(other.method, _this.method) || other.method == _this.method)&&(identical(other.probability, _this.probability) || other.probability == _this.probability));
}


@override
int get hashCode {
  final _this = this as PickItem;
  return Object.hash(runtimeType,_this.id,_this.eventId,_this.nslc,_this.phase,_this.time,_this.uncertainty,_this.weight,_this.polarity,_this.source,_this.method,_this.probability);
}

@override
String toString() {
  final _this = this as PickItem;
  return 'PickItem(id: ${_this.id}, eventId: ${_this.eventId}, nslc: ${_this.nslc}, phase: ${_this.phase}, time: ${_this.time}, uncertainty: ${_this.uncertainty}, weight: ${_this.weight}, polarity: ${_this.polarity}, source: ${_this.source}, method: ${_this.method}, probability: ${_this.probability})';
}


}

/// @nodoc
abstract mixin class $PickItemCopyWith<$Res>  {
  factory $PickItemCopyWith(PickItem value, $Res Function(PickItem) _then) = _$PickItemCopyWithImpl;
@useResult
$Res call({
 String id, String? eventId, String nslc, String phase, double time, double? uncertainty, int weight, Polarity polarity, String source, String method, double? probability
});




}
/// @nodoc
class _$PickItemCopyWithImpl<$Res>
    implements $PickItemCopyWith<$Res> {
  _$PickItemCopyWithImpl(this._self, this._then);

  final PickItem _self;
  final $Res Function(PickItem) _then;

/// Create a copy of PickItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? eventId = freezed,Object? nslc = null,Object? phase = null,Object? time = null,Object? uncertainty = freezed,Object? weight = null,Object? polarity = null,Object? source = null,Object? method = null,Object? probability = freezed,}) {
  return _then(PickItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,uncertainty: freezed == uncertainty ? _self.uncertainty : uncertainty // ignore: cast_nullable_to_non_nullable
as double?,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,polarity: null == polarity ? _self.polarity : polarity // ignore: cast_nullable_to_non_nullable
as Polarity,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,probability: freezed == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [PickItem].
extension PickItemPatterns on PickItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickItem value)  $default,){
final _that = this;
switch (_that) {
case _PickItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickItem value)?  $default,){
final _that = this;
switch (_that) {
case _PickItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? eventId,  String nslc,  String phase,  double time,  double? uncertainty,  int weight,  Polarity polarity,  String source,  String method,  double? probability)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickItem() when $default != null:
return $default(_that.id,_that.eventId,_that.nslc,_that.phase,_that.time,_that.uncertainty,_that.weight,_that.polarity,_that.source,_that.method,_that.probability);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? eventId,  String nslc,  String phase,  double time,  double? uncertainty,  int weight,  Polarity polarity,  String source,  String method,  double? probability)  $default,) {final _that = this;
switch (_that) {
case _PickItem():
return $default(_that.id,_that.eventId,_that.nslc,_that.phase,_that.time,_that.uncertainty,_that.weight,_that.polarity,_that.source,_that.method,_that.probability);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? eventId,  String nslc,  String phase,  double time,  double? uncertainty,  int weight,  Polarity polarity,  String source,  String method,  double? probability)?  $default,) {final _that = this;
switch (_that) {
case _PickItem() when $default != null:
return $default(_that.id,_that.eventId,_that.nslc,_that.phase,_that.time,_that.uncertainty,_that.weight,_that.polarity,_that.source,_that.method,_that.probability);case _:
  return null;

}
}

}

/// @nodoc


class _PickItem extends PickItem {
  const _PickItem({required this.id, required this.eventId, required this.nslc, required this.phase, required this.time, required this.uncertainty, required this.weight, required this.polarity, required this.source, required this.method, required this.probability}): super._();
  

@override final  String id;
@override final  String? eventId;
@override final  String nslc;
@override final  String phase;
@override final  double time;
@override final  double? uncertainty;
@override final  int weight;
@override final  Polarity polarity;
@override final  String source;
@override final  String method;
@override final  double? probability;

/// Create a copy of PickItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickItemCopyWith<_PickItem> get copyWith => __$PickItemCopyWithImpl<_PickItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickItem&&(identical(other.id, id) || other.id == id)&&(identical(other.eventId, eventId) || other.eventId == eventId)&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.phase, phase) || other.phase == phase)&&(identical(other.time, time) || other.time == time)&&(identical(other.uncertainty, uncertainty) || other.uncertainty == uncertainty)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.polarity, polarity) || other.polarity == polarity)&&(identical(other.source, source) || other.source == source)&&(identical(other.method, method) || other.method == method)&&(identical(other.probability, probability) || other.probability == probability));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,eventId,nslc,phase,time,uncertainty,weight,polarity,source,method,probability);
}

@override
String toString() {
    return 'PickItem(id: $id, eventId: $eventId, nslc: $nslc, phase: $phase, time: $time, uncertainty: $uncertainty, weight: $weight, polarity: $polarity, source: $source, method: $method, probability: $probability)';
}


}

/// @nodoc
abstract mixin class _$PickItemCopyWith<$Res> implements $PickItemCopyWith<$Res> {
  factory _$PickItemCopyWith(_PickItem value, $Res Function(_PickItem) _then) = __$PickItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String? eventId, String nslc, String phase, double time, double? uncertainty, int weight, Polarity polarity, String source, String method, double? probability
});




}
/// @nodoc
class __$PickItemCopyWithImpl<$Res>
    implements _$PickItemCopyWith<$Res> {
  __$PickItemCopyWithImpl(this._self, this._then);

  final _PickItem _self;
  final $Res Function(_PickItem) _then;

/// Create a copy of PickItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? eventId = freezed,Object? nslc = null,Object? phase = null,Object? time = null,Object? uncertainty = freezed,Object? weight = null,Object? polarity = null,Object? source = null,Object? method = null,Object? probability = freezed,}) {
  return _then(_PickItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,eventId: freezed == eventId ? _self.eventId : eventId // ignore: cast_nullable_to_non_nullable
as String?,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,phase: null == phase ? _self.phase : phase // ignore: cast_nullable_to_non_nullable
as String,time: null == time ? _self.time : time // ignore: cast_nullable_to_non_nullable
as double,uncertainty: freezed == uncertainty ? _self.uncertainty : uncertainty // ignore: cast_nullable_to_non_nullable
as double?,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as int,polarity: null == polarity ? _self.polarity : polarity // ignore: cast_nullable_to_non_nullable
as Polarity,source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as String,probability: freezed == probability ? _self.probability : probability // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
