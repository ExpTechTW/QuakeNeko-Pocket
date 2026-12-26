// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'progress.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProgressRow {

 String get station; RowState get state; double? get t; String? get error;
/// Create a copy of ProgressRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressRowCopyWith<ProgressRow> get copyWith => _$ProgressRowCopyWithImpl<ProgressRow>(this as ProgressRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProgressRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressRow&&(identical(other.station, _this.station) || other.station == _this.station)&&(identical(other.state, _this.state) || other.state == _this.state)&&(identical(other.t, _this.t) || other.t == _this.t)&&(identical(other.error, _this.error) || other.error == _this.error));
}


@override
int get hashCode {
  final _this = this as ProgressRow;
  return Object.hash(runtimeType,_this.station,_this.state,_this.t,_this.error);
}

@override
String toString() {
  final _this = this as ProgressRow;
  return 'ProgressRow(station: ${_this.station}, state: ${_this.state}, t: ${_this.t}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ProgressRowCopyWith<$Res>  {
  factory $ProgressRowCopyWith(ProgressRow value, $Res Function(ProgressRow) _then) = _$ProgressRowCopyWithImpl;
@useResult
$Res call({
 String station, RowState state, double? t, String? error
});




}
/// @nodoc
class _$ProgressRowCopyWithImpl<$Res>
    implements $ProgressRowCopyWith<$Res> {
  _$ProgressRowCopyWithImpl(this._self, this._then);

  final ProgressRow _self;
  final $Res Function(ProgressRow) _then;

/// Create a copy of ProgressRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? station = null,Object? state = null,Object? t = freezed,Object? error = freezed,}) {
  return _then(ProgressRow(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as RowState,t: freezed == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as double?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressRow].
extension ProgressRowPatterns on ProgressRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressRow value)  $default,){
final _that = this;
switch (_that) {
case _ProgressRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressRow value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String station,  RowState state,  double? t,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressRow() when $default != null:
return $default(_that.station,_that.state,_that.t,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String station,  RowState state,  double? t,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ProgressRow():
return $default(_that.station,_that.state,_that.t,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String station,  RowState state,  double? t,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ProgressRow() when $default != null:
return $default(_that.station,_that.state,_that.t,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ProgressRow implements ProgressRow {
  const _ProgressRow({required this.station, required this.state, required this.t, required this.error});
  

@override final  String station;
@override final  RowState state;
@override final  double? t;
@override final  String? error;

/// Create a copy of ProgressRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressRowCopyWith<_ProgressRow> get copyWith => __$ProgressRowCopyWithImpl<_ProgressRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressRow&&(identical(other.station, station) || other.station == station)&&(identical(other.state, state) || other.state == state)&&(identical(other.t, t) || other.t == t)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode {
    return Object.hash(runtimeType,station,state,t,error);
}

@override
String toString() {
    return 'ProgressRow(station: $station, state: $state, t: $t, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ProgressRowCopyWith<$Res> implements $ProgressRowCopyWith<$Res> {
  factory _$ProgressRowCopyWith(_ProgressRow value, $Res Function(_ProgressRow) _then) = __$ProgressRowCopyWithImpl;
@override @useResult
$Res call({
 String station, RowState state, double? t, String? error
});




}
/// @nodoc
class __$ProgressRowCopyWithImpl<$Res>
    implements _$ProgressRowCopyWith<$Res> {
  __$ProgressRowCopyWithImpl(this._self, this._then);

  final _ProgressRow _self;
  final $Res Function(_ProgressRow) _then;

/// Create a copy of ProgressRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? station = null,Object? state = null,Object? t = freezed,Object? error = freezed,}) {
  return _then(_ProgressRow(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,state: null == state ? _self.state : state // ignore: cast_nullable_to_non_nullable
as RowState,t: freezed == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as double?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ProgressView {

 String get stage; int get done; int get total; List<ProgressRow> get rows;
/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProgressViewCopyWith<ProgressView> get copyWith => _$ProgressViewCopyWithImpl<ProgressView>(this as ProgressView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProgressView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProgressView&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.rows, _this.rows));
}


@override
int get hashCode {
  final _this = this as ProgressView;
  return Object.hash(runtimeType,_this.stage,_this.done,_this.total,const DeepCollectionEquality().hash(_this.rows));
}

@override
String toString() {
  final _this = this as ProgressView;
  return 'ProgressView(stage: ${_this.stage}, done: ${_this.done}, total: ${_this.total}, rows: ${_this.rows})';
}


}

/// @nodoc
abstract mixin class $ProgressViewCopyWith<$Res>  {
  factory $ProgressViewCopyWith(ProgressView value, $Res Function(ProgressView) _then) = _$ProgressViewCopyWithImpl;
@useResult
$Res call({
 String stage, int done, int total, List<ProgressRow> rows
});




}
/// @nodoc
class _$ProgressViewCopyWithImpl<$Res>
    implements $ProgressViewCopyWith<$Res> {
  _$ProgressViewCopyWithImpl(this._self, this._then);

  final ProgressView _self;
  final $Res Function(ProgressView) _then;

/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stage = null,Object? done = null,Object? total = null,Object? rows = null,}) {
  return _then(ProgressView(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProgressRow>,
  ));
}

}


/// Adds pattern-matching-related methods to [ProgressView].
extension ProgressViewPatterns on ProgressView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProgressView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProgressView value)  $default,){
final _that = this;
switch (_that) {
case _ProgressView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProgressView value)?  $default,){
final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String stage,  int done,  int total,  List<ProgressRow> rows)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
return $default(_that.stage,_that.done,_that.total,_that.rows);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String stage,  int done,  int total,  List<ProgressRow> rows)  $default,) {final _that = this;
switch (_that) {
case _ProgressView():
return $default(_that.stage,_that.done,_that.total,_that.rows);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String stage,  int done,  int total,  List<ProgressRow> rows)?  $default,) {final _that = this;
switch (_that) {
case _ProgressView() when $default != null:
return $default(_that.stage,_that.done,_that.total,_that.rows);case _:
  return null;

}
}

}

/// @nodoc


class _ProgressView extends ProgressView {
  const _ProgressView({required this.stage, required this.done, required this.total, this.rows = const <ProgressRow>[]}): super._();
  

@override final  String stage;
@override final  int done;
@override final  int total;
@override@JsonKey() final  List<ProgressRow> rows;

/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProgressViewCopyWith<_ProgressView> get copyWith => __$ProgressViewCopyWithImpl<_ProgressView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProgressView&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.done, done) || other.done == done)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.rows, rows));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stage,done,total,const DeepCollectionEquality().hash(rows));
}

@override
String toString() {
    return 'ProgressView(stage: $stage, done: $done, total: $total, rows: $rows)';
}


}

/// @nodoc
abstract mixin class _$ProgressViewCopyWith<$Res> implements $ProgressViewCopyWith<$Res> {
  factory _$ProgressViewCopyWith(_ProgressView value, $Res Function(_ProgressView) _then) = __$ProgressViewCopyWithImpl;
@override @useResult
$Res call({
 String stage, int done, int total, List<ProgressRow> rows
});




}
/// @nodoc
class __$ProgressViewCopyWithImpl<$Res>
    implements _$ProgressViewCopyWith<$Res> {
  __$ProgressViewCopyWithImpl(this._self, this._then);

  final _ProgressView _self;
  final $Res Function(_ProgressView) _then;

/// Create a copy of ProgressView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stage = null,Object? done = null,Object? total = null,Object? rows = null,}) {
  return _then(_ProgressView(
stage: null == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as String,done: null == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<ProgressRow>,
  ));
}


}

// dart format on
