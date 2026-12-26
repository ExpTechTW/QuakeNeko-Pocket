// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MessageView {

 String get key; Map<String, String> get args;
/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageViewCopyWith<MessageView> get copyWith => _$MessageViewCopyWithImpl<MessageView>(this as MessageView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MessageView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageView&&(identical(other.key, _this.key) || other.key == _this.key)&&const DeepCollectionEquality().equals(other.args, _this.args));
}


@override
int get hashCode {
  final _this = this as MessageView;
  return Object.hash(runtimeType,_this.key,const DeepCollectionEquality().hash(_this.args));
}

@override
String toString() {
  final _this = this as MessageView;
  return 'MessageView(key: ${_this.key}, args: ${_this.args})';
}


}

/// @nodoc
abstract mixin class $MessageViewCopyWith<$Res>  {
  factory $MessageViewCopyWith(MessageView value, $Res Function(MessageView) _then) = _$MessageViewCopyWithImpl;
@useResult
$Res call({
 String key, Map<String, String> args
});




}
/// @nodoc
class _$MessageViewCopyWithImpl<$Res>
    implements $MessageViewCopyWith<$Res> {
  _$MessageViewCopyWithImpl(this._self, this._then);

  final MessageView _self;
  final $Res Function(MessageView) _then;

/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? args = null,}) {
  return _then(MessageView(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,args: null == args ? _self.args : args // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageView].
extension MessageViewPatterns on MessageView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageView value)  $default,){
final _that = this;
switch (_that) {
case _MessageView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageView value)?  $default,){
final _that = this;
switch (_that) {
case _MessageView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  Map<String, String> args)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageView() when $default != null:
return $default(_that.key,_that.args);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  Map<String, String> args)  $default,) {final _that = this;
switch (_that) {
case _MessageView():
return $default(_that.key,_that.args);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  Map<String, String> args)?  $default,) {final _that = this;
switch (_that) {
case _MessageView() when $default != null:
return $default(_that.key,_that.args);case _:
  return null;

}
}

}

/// @nodoc


class _MessageView implements MessageView {
  const _MessageView({required this.key, this.args = const <String, String>{}});
  

@override final  String key;
@override@JsonKey() final  Map<String, String> args;

/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageViewCopyWith<_MessageView> get copyWith => __$MessageViewCopyWithImpl<_MessageView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageView&&(identical(other.key, key) || other.key == key)&&const DeepCollectionEquality().equals(other.args, args));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,const DeepCollectionEquality().hash(args));
}

@override
String toString() {
    return 'MessageView(key: $key, args: $args)';
}


}

/// @nodoc
abstract mixin class _$MessageViewCopyWith<$Res> implements $MessageViewCopyWith<$Res> {
  factory _$MessageViewCopyWith(_MessageView value, $Res Function(_MessageView) _then) = __$MessageViewCopyWithImpl;
@override @useResult
$Res call({
 String key, Map<String, String> args
});




}
/// @nodoc
class __$MessageViewCopyWithImpl<$Res>
    implements _$MessageViewCopyWith<$Res> {
  __$MessageViewCopyWithImpl(this._self, this._then);

  final _MessageView _self;
  final $Res Function(_MessageView) _then;

/// Create a copy of MessageView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? args = null,}) {
  return _then(_MessageView(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,args: null == args ? _self.args : args // ignore: cast_nullable_to_non_nullable
as Map<String, String>,
  ));
}


}

// dart format on
