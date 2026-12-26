// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'nslc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Nslc {

 String get net; String get sta; String get loc; String get cha;
/// Create a copy of Nslc
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NslcCopyWith<Nslc> get copyWith => _$NslcCopyWithImpl<Nslc>(this as Nslc, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Nslc;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Nslc&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.sta, _this.sta) || other.sta == _this.sta)&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&(identical(other.cha, _this.cha) || other.cha == _this.cha));
}


@override
int get hashCode {
  final _this = this as Nslc;
  return Object.hash(runtimeType,_this.net,_this.sta,_this.loc,_this.cha);
}

@override
String toString() {
  final _this = this as Nslc;
  return 'Nslc(net: ${_this.net}, sta: ${_this.sta}, loc: ${_this.loc}, cha: ${_this.cha})';
}


}

/// @nodoc
abstract mixin class $NslcCopyWith<$Res>  {
  factory $NslcCopyWith(Nslc value, $Res Function(Nslc) _then) = _$NslcCopyWithImpl;
@useResult
$Res call({
 String net, String sta, String loc, String cha
});




}
/// @nodoc
class _$NslcCopyWithImpl<$Res>
    implements $NslcCopyWith<$Res> {
  _$NslcCopyWithImpl(this._self, this._then);

  final Nslc _self;
  final $Res Function(Nslc) _then;

/// Create a copy of Nslc
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? net = null,Object? sta = null,Object? loc = null,Object? cha = null,}) {
  return _then(Nslc(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Nslc].
extension NslcPatterns on Nslc {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Nslc value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Nslc() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Nslc value)  $default,){
final _that = this;
switch (_that) {
case _Nslc():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Nslc value)?  $default,){
final _that = this;
switch (_that) {
case _Nslc() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String net,  String sta,  String loc,  String cha)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Nslc() when $default != null:
return $default(_that.net,_that.sta,_that.loc,_that.cha);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String net,  String sta,  String loc,  String cha)  $default,) {final _that = this;
switch (_that) {
case _Nslc():
return $default(_that.net,_that.sta,_that.loc,_that.cha);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String net,  String sta,  String loc,  String cha)?  $default,) {final _that = this;
switch (_that) {
case _Nslc() when $default != null:
return $default(_that.net,_that.sta,_that.loc,_that.cha);case _:
  return null;

}
}

}

/// @nodoc


class _Nslc extends Nslc {
  const _Nslc({required this.net, required this.sta, required this.loc, required this.cha}): super._();
  

@override final  String net;
@override final  String sta;
@override final  String loc;
@override final  String cha;

/// Create a copy of Nslc
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NslcCopyWith<_Nslc> get copyWith => __$NslcCopyWithImpl<_Nslc>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Nslc&&(identical(other.net, net) || other.net == net)&&(identical(other.sta, sta) || other.sta == sta)&&(identical(other.loc, loc) || other.loc == loc)&&(identical(other.cha, cha) || other.cha == cha));
}


@override
int get hashCode {
    return Object.hash(runtimeType,net,sta,loc,cha);
}

@override
String toString() {
    return 'Nslc(net: $net, sta: $sta, loc: $loc, cha: $cha)';
}


}

/// @nodoc
abstract mixin class _$NslcCopyWith<$Res> implements $NslcCopyWith<$Res> {
  factory _$NslcCopyWith(_Nslc value, $Res Function(_Nslc) _then) = __$NslcCopyWithImpl;
@override @useResult
$Res call({
 String net, String sta, String loc, String cha
});




}
/// @nodoc
class __$NslcCopyWithImpl<$Res>
    implements _$NslcCopyWith<$Res> {
  __$NslcCopyWithImpl(this._self, this._then);

  final _Nslc _self;
  final $Res Function(_Nslc) _then;

/// Create a copy of Nslc
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? net = null,Object? sta = null,Object? loc = null,Object? cha = null,}) {
  return _then(_Nslc(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
