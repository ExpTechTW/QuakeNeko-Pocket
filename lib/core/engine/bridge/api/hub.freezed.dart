// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'hub.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EngineMessage {

 Object get field0;



@override
bool operator ==(Object other) {
  final _this = this as EngineMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineMessage&&const DeepCollectionEquality().equals(other.field0, _this.field0));
}


@override
int get hashCode {
  final _this = this as EngineMessage;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.field0));
}

@override
String toString() {
  final _this = this as EngineMessage;
  return 'EngineMessage(field0: ${_this.field0})';
}


}

/// @nodoc
class $EngineMessageCopyWith<$Res>  {
$EngineMessageCopyWith(EngineMessage _, $Res Function(EngineMessage) __);
}


/// Adds pattern-matching-related methods to [EngineMessage].
extension EngineMessagePatterns on EngineMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EngineMessage_Frame value)?  frame,TResult Function( EngineMessage_Notice value)?  notice,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EngineMessage_Frame() when frame != null:
return frame(_that);case EngineMessage_Notice() when notice != null:
return notice(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EngineMessage_Frame value)  frame,required TResult Function( EngineMessage_Notice value)  notice,}){
final _that = this;
switch (_that) {
case EngineMessage_Frame():
return frame(_that);case EngineMessage_Notice():
return notice(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EngineMessage_Frame value)?  frame,TResult? Function( EngineMessage_Notice value)?  notice,}){
final _that = this;
switch (_that) {
case EngineMessage_Frame() when frame != null:
return frame(_that);case EngineMessage_Notice() when notice != null:
return notice(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Uint8List field0)?  frame,TResult Function( String field0)?  notice,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EngineMessage_Frame() when frame != null:
return frame(_that.field0);case EngineMessage_Notice() when notice != null:
return notice(_that.field0);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Uint8List field0)  frame,required TResult Function( String field0)  notice,}) {final _that = this;
switch (_that) {
case EngineMessage_Frame():
return frame(_that.field0);case EngineMessage_Notice():
return notice(_that.field0);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Uint8List field0)?  frame,TResult? Function( String field0)?  notice,}) {final _that = this;
switch (_that) {
case EngineMessage_Frame() when frame != null:
return frame(_that.field0);case EngineMessage_Notice() when notice != null:
return notice(_that.field0);case _:
  return null;

}
}

}

/// @nodoc


class EngineMessage_Frame extends EngineMessage {
  const EngineMessage_Frame(this.field0): super._();
  

@override final  Uint8List field0;

/// Create a copy of EngineMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineMessage_FrameCopyWith<EngineMessage_Frame> get copyWith => _$EngineMessage_FrameCopyWithImpl<EngineMessage_Frame>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineMessage_Frame&&const DeepCollectionEquality().equals(other.field0, field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(field0));
}

@override
String toString() {
    return 'EngineMessage.frame(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $EngineMessage_FrameCopyWith<$Res> implements $EngineMessageCopyWith<$Res> {
  factory $EngineMessage_FrameCopyWith(EngineMessage_Frame value, $Res Function(EngineMessage_Frame) _then) = _$EngineMessage_FrameCopyWithImpl;
@useResult
$Res call({
 Uint8List field0
});




}
/// @nodoc
class _$EngineMessage_FrameCopyWithImpl<$Res>
    implements $EngineMessage_FrameCopyWith<$Res> {
  _$EngineMessage_FrameCopyWithImpl(this._self, this._then);

  final EngineMessage_Frame _self;
  final $Res Function(EngineMessage_Frame) _then;

/// Create a copy of EngineMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(EngineMessage_Frame(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class EngineMessage_Notice extends EngineMessage {
  const EngineMessage_Notice(this.field0): super._();
  

@override final  String field0;

/// Create a copy of EngineMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineMessage_NoticeCopyWith<EngineMessage_Notice> get copyWith => _$EngineMessage_NoticeCopyWithImpl<EngineMessage_Notice>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineMessage_Notice&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field0);
}

@override
String toString() {
    return 'EngineMessage.notice(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $EngineMessage_NoticeCopyWith<$Res> implements $EngineMessageCopyWith<$Res> {
  factory $EngineMessage_NoticeCopyWith(EngineMessage_Notice value, $Res Function(EngineMessage_Notice) _then) = _$EngineMessage_NoticeCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$EngineMessage_NoticeCopyWithImpl<$Res>
    implements $EngineMessage_NoticeCopyWith<$Res> {
  _$EngineMessage_NoticeCopyWithImpl(this._self, this._then);

  final EngineMessage_Notice _self;
  final $Res Function(EngineMessage_Notice) _then;

/// Create a copy of EngineMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(EngineMessage_Notice(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$EngineReply {

 Object get field0;



@override
bool operator ==(Object other) {
  final _this = this as EngineReply;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineReply&&const DeepCollectionEquality().equals(other.field0, _this.field0));
}


@override
int get hashCode {
  final _this = this as EngineReply;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.field0));
}

@override
String toString() {
  final _this = this as EngineReply;
  return 'EngineReply(field0: ${_this.field0})';
}


}

/// @nodoc
class $EngineReplyCopyWith<$Res>  {
$EngineReplyCopyWith(EngineReply _, $Res Function(EngineReply) __);
}


/// Adds pattern-matching-related methods to [EngineReply].
extension EngineReplyPatterns on EngineReply {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EngineReply_Json value)?  json,TResult Function( EngineReply_Bytes value)?  bytes,TResult Function( EngineReply_Failed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EngineReply_Json() when json != null:
return json(_that);case EngineReply_Bytes() when bytes != null:
return bytes(_that);case EngineReply_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EngineReply_Json value)  json,required TResult Function( EngineReply_Bytes value)  bytes,required TResult Function( EngineReply_Failed value)  failed,}){
final _that = this;
switch (_that) {
case EngineReply_Json():
return json(_that);case EngineReply_Bytes():
return bytes(_that);case EngineReply_Failed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EngineReply_Json value)?  json,TResult? Function( EngineReply_Bytes value)?  bytes,TResult? Function( EngineReply_Failed value)?  failed,}){
final _that = this;
switch (_that) {
case EngineReply_Json() when json != null:
return json(_that);case EngineReply_Bytes() when bytes != null:
return bytes(_that);case EngineReply_Failed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String field0)?  json,TResult Function( Uint8List field0)?  bytes,TResult Function( String field0)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EngineReply_Json() when json != null:
return json(_that.field0);case EngineReply_Bytes() when bytes != null:
return bytes(_that.field0);case EngineReply_Failed() when failed != null:
return failed(_that.field0);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String field0)  json,required TResult Function( Uint8List field0)  bytes,required TResult Function( String field0)  failed,}) {final _that = this;
switch (_that) {
case EngineReply_Json():
return json(_that.field0);case EngineReply_Bytes():
return bytes(_that.field0);case EngineReply_Failed():
return failed(_that.field0);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String field0)?  json,TResult? Function( Uint8List field0)?  bytes,TResult? Function( String field0)?  failed,}) {final _that = this;
switch (_that) {
case EngineReply_Json() when json != null:
return json(_that.field0);case EngineReply_Bytes() when bytes != null:
return bytes(_that.field0);case EngineReply_Failed() when failed != null:
return failed(_that.field0);case _:
  return null;

}
}

}

/// @nodoc


class EngineReply_Json extends EngineReply {
  const EngineReply_Json(this.field0): super._();
  

@override final  String field0;

/// Create a copy of EngineReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineReply_JsonCopyWith<EngineReply_Json> get copyWith => _$EngineReply_JsonCopyWithImpl<EngineReply_Json>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineReply_Json&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field0);
}

@override
String toString() {
    return 'EngineReply.json(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $EngineReply_JsonCopyWith<$Res> implements $EngineReplyCopyWith<$Res> {
  factory $EngineReply_JsonCopyWith(EngineReply_Json value, $Res Function(EngineReply_Json) _then) = _$EngineReply_JsonCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$EngineReply_JsonCopyWithImpl<$Res>
    implements $EngineReply_JsonCopyWith<$Res> {
  _$EngineReply_JsonCopyWithImpl(this._self, this._then);

  final EngineReply_Json _self;
  final $Res Function(EngineReply_Json) _then;

/// Create a copy of EngineReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(EngineReply_Json(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class EngineReply_Bytes extends EngineReply {
  const EngineReply_Bytes(this.field0): super._();
  

@override final  Uint8List field0;

/// Create a copy of EngineReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineReply_BytesCopyWith<EngineReply_Bytes> get copyWith => _$EngineReply_BytesCopyWithImpl<EngineReply_Bytes>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineReply_Bytes&&const DeepCollectionEquality().equals(other.field0, field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(field0));
}

@override
String toString() {
    return 'EngineReply.bytes(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $EngineReply_BytesCopyWith<$Res> implements $EngineReplyCopyWith<$Res> {
  factory $EngineReply_BytesCopyWith(EngineReply_Bytes value, $Res Function(EngineReply_Bytes) _then) = _$EngineReply_BytesCopyWithImpl;
@useResult
$Res call({
 Uint8List field0
});




}
/// @nodoc
class _$EngineReply_BytesCopyWithImpl<$Res>
    implements $EngineReply_BytesCopyWith<$Res> {
  _$EngineReply_BytesCopyWithImpl(this._self, this._then);

  final EngineReply_Bytes _self;
  final $Res Function(EngineReply_Bytes) _then;

/// Create a copy of EngineReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(EngineReply_Bytes(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as Uint8List,
  ));
}


}

/// @nodoc


class EngineReply_Failed extends EngineReply {
  const EngineReply_Failed(this.field0): super._();
  

@override final  String field0;

/// Create a copy of EngineReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineReply_FailedCopyWith<EngineReply_Failed> get copyWith => _$EngineReply_FailedCopyWithImpl<EngineReply_Failed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineReply_Failed&&(identical(other.field0, field0) || other.field0 == field0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,field0);
}

@override
String toString() {
    return 'EngineReply.failed(field0: $field0)';
}


}

/// @nodoc
abstract mixin class $EngineReply_FailedCopyWith<$Res> implements $EngineReplyCopyWith<$Res> {
  factory $EngineReply_FailedCopyWith(EngineReply_Failed value, $Res Function(EngineReply_Failed) _then) = _$EngineReply_FailedCopyWithImpl;
@useResult
$Res call({
 String field0
});




}
/// @nodoc
class _$EngineReply_FailedCopyWithImpl<$Res>
    implements $EngineReply_FailedCopyWith<$Res> {
  _$EngineReply_FailedCopyWithImpl(this._self, this._then);

  final EngineReply_Failed _self;
  final $Res Function(EngineReply_Failed) _then;

/// Create a copy of EngineReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? field0 = null,}) {
  return _then(EngineReply_Failed(
null == field0 ? _self.field0 : field0 // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
