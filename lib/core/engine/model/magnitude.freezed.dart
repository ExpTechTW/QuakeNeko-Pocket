// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'magnitude.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HeadlineMagnitude {

 double get value; String get type; bool get lowerBound; List<MessageView> get warnings;
/// Create a copy of HeadlineMagnitude
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeadlineMagnitudeCopyWith<HeadlineMagnitude> get copyWith => _$HeadlineMagnitudeCopyWithImpl<HeadlineMagnitude>(this as HeadlineMagnitude, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HeadlineMagnitude;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeadlineMagnitude&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.lowerBound, _this.lowerBound) || other.lowerBound == _this.lowerBound)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings));
}


@override
int get hashCode {
  final _this = this as HeadlineMagnitude;
  return Object.hash(runtimeType,_this.value,_this.type,_this.lowerBound,const DeepCollectionEquality().hash(_this.warnings));
}

@override
String toString() {
  final _this = this as HeadlineMagnitude;
  return 'HeadlineMagnitude(value: ${_this.value}, type: ${_this.type}, lowerBound: ${_this.lowerBound}, warnings: ${_this.warnings})';
}


}

/// @nodoc
abstract mixin class $HeadlineMagnitudeCopyWith<$Res>  {
  factory $HeadlineMagnitudeCopyWith(HeadlineMagnitude value, $Res Function(HeadlineMagnitude) _then) = _$HeadlineMagnitudeCopyWithImpl;
@useResult
$Res call({
 double value, String type, bool lowerBound, List<MessageView> warnings
});




}
/// @nodoc
class _$HeadlineMagnitudeCopyWithImpl<$Res>
    implements $HeadlineMagnitudeCopyWith<$Res> {
  _$HeadlineMagnitudeCopyWithImpl(this._self, this._then);

  final HeadlineMagnitude _self;
  final $Res Function(HeadlineMagnitude) _then;

/// Create a copy of HeadlineMagnitude
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? type = null,Object? lowerBound = null,Object? warnings = null,}) {
  return _then(HeadlineMagnitude(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,lowerBound: null == lowerBound ? _self.lowerBound : lowerBound // ignore: cast_nullable_to_non_nullable
as bool,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<MessageView>,
  ));
}

}


/// Adds pattern-matching-related methods to [HeadlineMagnitude].
extension HeadlineMagnitudePatterns on HeadlineMagnitude {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeadlineMagnitude value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeadlineMagnitude() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeadlineMagnitude value)  $default,){
final _that = this;
switch (_that) {
case _HeadlineMagnitude():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeadlineMagnitude value)?  $default,){
final _that = this;
switch (_that) {
case _HeadlineMagnitude() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value,  String type,  bool lowerBound,  List<MessageView> warnings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeadlineMagnitude() when $default != null:
return $default(_that.value,_that.type,_that.lowerBound,_that.warnings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value,  String type,  bool lowerBound,  List<MessageView> warnings)  $default,) {final _that = this;
switch (_that) {
case _HeadlineMagnitude():
return $default(_that.value,_that.type,_that.lowerBound,_that.warnings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value,  String type,  bool lowerBound,  List<MessageView> warnings)?  $default,) {final _that = this;
switch (_that) {
case _HeadlineMagnitude() when $default != null:
return $default(_that.value,_that.type,_that.lowerBound,_that.warnings);case _:
  return null;

}
}

}

/// @nodoc


class _HeadlineMagnitude implements HeadlineMagnitude {
  const _HeadlineMagnitude({required this.value, required this.type, this.lowerBound = false, this.warnings = const <MessageView>[]});
  

@override final  double value;
@override final  String type;
@override@JsonKey() final  bool lowerBound;
@override@JsonKey() final  List<MessageView> warnings;

/// Create a copy of HeadlineMagnitude
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeadlineMagnitudeCopyWith<_HeadlineMagnitude> get copyWith => __$HeadlineMagnitudeCopyWithImpl<_HeadlineMagnitude>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeadlineMagnitude&&(identical(other.value, value) || other.value == value)&&(identical(other.type, type) || other.type == type)&&(identical(other.lowerBound, lowerBound) || other.lowerBound == lowerBound)&&const DeepCollectionEquality().equals(other.warnings, warnings));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value,type,lowerBound,const DeepCollectionEquality().hash(warnings));
}

@override
String toString() {
    return 'HeadlineMagnitude(value: $value, type: $type, lowerBound: $lowerBound, warnings: $warnings)';
}


}

/// @nodoc
abstract mixin class _$HeadlineMagnitudeCopyWith<$Res> implements $HeadlineMagnitudeCopyWith<$Res> {
  factory _$HeadlineMagnitudeCopyWith(_HeadlineMagnitude value, $Res Function(_HeadlineMagnitude) _then) = __$HeadlineMagnitudeCopyWithImpl;
@override @useResult
$Res call({
 double value, String type, bool lowerBound, List<MessageView> warnings
});




}
/// @nodoc
class __$HeadlineMagnitudeCopyWithImpl<$Res>
    implements _$HeadlineMagnitudeCopyWith<$Res> {
  __$HeadlineMagnitudeCopyWithImpl(this._self, this._then);

  final _HeadlineMagnitude _self;
  final $Res Function(_HeadlineMagnitude) _then;

/// Create a copy of HeadlineMagnitude
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? type = null,Object? lowerBound = null,Object? warnings = null,}) {
  return _then(_HeadlineMagnitude(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,lowerBound: null == lowerBound ? _self.lowerBound : lowerBound // ignore: cast_nullable_to_non_nullable
as bool,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<MessageView>,
  ));
}


}

/// @nodoc
mixin _$MagnitudeView {

 String get magType; double? get value; double? get uncertainty; int get nUsed; List<String> get stations; bool get lowerBound; bool get outOfRegion; bool get deepSource; MagnitudeBoundReason? get boundReason; List<MessageView> get warnings; bool? get preferred;
/// Create a copy of MagnitudeView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MagnitudeViewCopyWith<MagnitudeView> get copyWith => _$MagnitudeViewCopyWithImpl<MagnitudeView>(this as MagnitudeView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MagnitudeView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MagnitudeView&&(identical(other.magType, _this.magType) || other.magType == _this.magType)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.uncertainty, _this.uncertainty) || other.uncertainty == _this.uncertainty)&&(identical(other.nUsed, _this.nUsed) || other.nUsed == _this.nUsed)&&const DeepCollectionEquality().equals(other.stations, _this.stations)&&(identical(other.lowerBound, _this.lowerBound) || other.lowerBound == _this.lowerBound)&&(identical(other.outOfRegion, _this.outOfRegion) || other.outOfRegion == _this.outOfRegion)&&(identical(other.deepSource, _this.deepSource) || other.deepSource == _this.deepSource)&&(identical(other.boundReason, _this.boundReason) || other.boundReason == _this.boundReason)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&(identical(other.preferred, _this.preferred) || other.preferred == _this.preferred));
}


@override
int get hashCode {
  final _this = this as MagnitudeView;
  return Object.hash(runtimeType,_this.magType,_this.value,_this.uncertainty,_this.nUsed,const DeepCollectionEquality().hash(_this.stations),_this.lowerBound,_this.outOfRegion,_this.deepSource,_this.boundReason,const DeepCollectionEquality().hash(_this.warnings),_this.preferred);
}

@override
String toString() {
  final _this = this as MagnitudeView;
  return 'MagnitudeView(magType: ${_this.magType}, value: ${_this.value}, uncertainty: ${_this.uncertainty}, nUsed: ${_this.nUsed}, stations: ${_this.stations}, lowerBound: ${_this.lowerBound}, outOfRegion: ${_this.outOfRegion}, deepSource: ${_this.deepSource}, boundReason: ${_this.boundReason}, warnings: ${_this.warnings}, preferred: ${_this.preferred})';
}


}

/// @nodoc
abstract mixin class $MagnitudeViewCopyWith<$Res>  {
  factory $MagnitudeViewCopyWith(MagnitudeView value, $Res Function(MagnitudeView) _then) = _$MagnitudeViewCopyWithImpl;
@useResult
$Res call({
 String magType, double? value, double? uncertainty, int nUsed, List<String> stations, bool lowerBound, bool outOfRegion, bool deepSource, MagnitudeBoundReason? boundReason, List<MessageView> warnings, bool? preferred
});




}
/// @nodoc
class _$MagnitudeViewCopyWithImpl<$Res>
    implements $MagnitudeViewCopyWith<$Res> {
  _$MagnitudeViewCopyWithImpl(this._self, this._then);

  final MagnitudeView _self;
  final $Res Function(MagnitudeView) _then;

/// Create a copy of MagnitudeView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? magType = null,Object? value = freezed,Object? uncertainty = freezed,Object? nUsed = null,Object? stations = null,Object? lowerBound = null,Object? outOfRegion = null,Object? deepSource = null,Object? boundReason = freezed,Object? warnings = null,Object? preferred = freezed,}) {
  return _then(MagnitudeView(
magType: null == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,uncertainty: freezed == uncertainty ? _self.uncertainty : uncertainty // ignore: cast_nullable_to_non_nullable
as double?,nUsed: null == nUsed ? _self.nUsed : nUsed // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<String>,lowerBound: null == lowerBound ? _self.lowerBound : lowerBound // ignore: cast_nullable_to_non_nullable
as bool,outOfRegion: null == outOfRegion ? _self.outOfRegion : outOfRegion // ignore: cast_nullable_to_non_nullable
as bool,deepSource: null == deepSource ? _self.deepSource : deepSource // ignore: cast_nullable_to_non_nullable
as bool,boundReason: freezed == boundReason ? _self.boundReason : boundReason // ignore: cast_nullable_to_non_nullable
as MagnitudeBoundReason?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<MessageView>,preferred: freezed == preferred ? _self.preferred : preferred // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [MagnitudeView].
extension MagnitudeViewPatterns on MagnitudeView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MagnitudeView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MagnitudeView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MagnitudeView value)  $default,){
final _that = this;
switch (_that) {
case _MagnitudeView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MagnitudeView value)?  $default,){
final _that = this;
switch (_that) {
case _MagnitudeView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String magType,  double? value,  double? uncertainty,  int nUsed,  List<String> stations,  bool lowerBound,  bool outOfRegion,  bool deepSource,  MagnitudeBoundReason? boundReason,  List<MessageView> warnings,  bool? preferred)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MagnitudeView() when $default != null:
return $default(_that.magType,_that.value,_that.uncertainty,_that.nUsed,_that.stations,_that.lowerBound,_that.outOfRegion,_that.deepSource,_that.boundReason,_that.warnings,_that.preferred);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String magType,  double? value,  double? uncertainty,  int nUsed,  List<String> stations,  bool lowerBound,  bool outOfRegion,  bool deepSource,  MagnitudeBoundReason? boundReason,  List<MessageView> warnings,  bool? preferred)  $default,) {final _that = this;
switch (_that) {
case _MagnitudeView():
return $default(_that.magType,_that.value,_that.uncertainty,_that.nUsed,_that.stations,_that.lowerBound,_that.outOfRegion,_that.deepSource,_that.boundReason,_that.warnings,_that.preferred);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String magType,  double? value,  double? uncertainty,  int nUsed,  List<String> stations,  bool lowerBound,  bool outOfRegion,  bool deepSource,  MagnitudeBoundReason? boundReason,  List<MessageView> warnings,  bool? preferred)?  $default,) {final _that = this;
switch (_that) {
case _MagnitudeView() when $default != null:
return $default(_that.magType,_that.value,_that.uncertainty,_that.nUsed,_that.stations,_that.lowerBound,_that.outOfRegion,_that.deepSource,_that.boundReason,_that.warnings,_that.preferred);case _:
  return null;

}
}

}

/// @nodoc


class _MagnitudeView implements MagnitudeView {
  const _MagnitudeView({required this.magType, required this.value, required this.uncertainty, required this.nUsed, this.stations = const <String>[], this.lowerBound = false, this.outOfRegion = false, this.deepSource = false, this.boundReason, this.warnings = const <MessageView>[], this.preferred});
  

@override final  String magType;
@override final  double? value;
@override final  double? uncertainty;
@override final  int nUsed;
@override@JsonKey() final  List<String> stations;
@override@JsonKey() final  bool lowerBound;
@override@JsonKey() final  bool outOfRegion;
@override@JsonKey() final  bool deepSource;
@override final  MagnitudeBoundReason? boundReason;
@override@JsonKey() final  List<MessageView> warnings;
@override final  bool? preferred;

/// Create a copy of MagnitudeView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MagnitudeViewCopyWith<_MagnitudeView> get copyWith => __$MagnitudeViewCopyWithImpl<_MagnitudeView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MagnitudeView&&(identical(other.magType, magType) || other.magType == magType)&&(identical(other.value, value) || other.value == value)&&(identical(other.uncertainty, uncertainty) || other.uncertainty == uncertainty)&&(identical(other.nUsed, nUsed) || other.nUsed == nUsed)&&const DeepCollectionEquality().equals(other.stations, stations)&&(identical(other.lowerBound, lowerBound) || other.lowerBound == lowerBound)&&(identical(other.outOfRegion, outOfRegion) || other.outOfRegion == outOfRegion)&&(identical(other.deepSource, deepSource) || other.deepSource == deepSource)&&(identical(other.boundReason, boundReason) || other.boundReason == boundReason)&&const DeepCollectionEquality().equals(other.warnings, warnings)&&(identical(other.preferred, preferred) || other.preferred == preferred));
}


@override
int get hashCode {
    return Object.hash(runtimeType,magType,value,uncertainty,nUsed,const DeepCollectionEquality().hash(stations),lowerBound,outOfRegion,deepSource,boundReason,const DeepCollectionEquality().hash(warnings),preferred);
}

@override
String toString() {
    return 'MagnitudeView(magType: $magType, value: $value, uncertainty: $uncertainty, nUsed: $nUsed, stations: $stations, lowerBound: $lowerBound, outOfRegion: $outOfRegion, deepSource: $deepSource, boundReason: $boundReason, warnings: $warnings, preferred: $preferred)';
}


}

/// @nodoc
abstract mixin class _$MagnitudeViewCopyWith<$Res> implements $MagnitudeViewCopyWith<$Res> {
  factory _$MagnitudeViewCopyWith(_MagnitudeView value, $Res Function(_MagnitudeView) _then) = __$MagnitudeViewCopyWithImpl;
@override @useResult
$Res call({
 String magType, double? value, double? uncertainty, int nUsed, List<String> stations, bool lowerBound, bool outOfRegion, bool deepSource, MagnitudeBoundReason? boundReason, List<MessageView> warnings, bool? preferred
});




}
/// @nodoc
class __$MagnitudeViewCopyWithImpl<$Res>
    implements _$MagnitudeViewCopyWith<$Res> {
  __$MagnitudeViewCopyWithImpl(this._self, this._then);

  final _MagnitudeView _self;
  final $Res Function(_MagnitudeView) _then;

/// Create a copy of MagnitudeView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? magType = null,Object? value = freezed,Object? uncertainty = freezed,Object? nUsed = null,Object? stations = null,Object? lowerBound = null,Object? outOfRegion = null,Object? deepSource = null,Object? boundReason = freezed,Object? warnings = null,Object? preferred = freezed,}) {
  return _then(_MagnitudeView(
magType: null == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String,value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double?,uncertainty: freezed == uncertainty ? _self.uncertainty : uncertainty // ignore: cast_nullable_to_non_nullable
as double?,nUsed: null == nUsed ? _self.nUsed : nUsed // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<String>,lowerBound: null == lowerBound ? _self.lowerBound : lowerBound // ignore: cast_nullable_to_non_nullable
as bool,outOfRegion: null == outOfRegion ? _self.outOfRegion : outOfRegion // ignore: cast_nullable_to_non_nullable
as bool,deepSource: null == deepSource ? _self.deepSource : deepSource // ignore: cast_nullable_to_non_nullable
as bool,boundReason: freezed == boundReason ? _self.boundReason : boundReason // ignore: cast_nullable_to_non_nullable
as MagnitudeBoundReason?,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<MessageView>,preferred: freezed == preferred ? _self.preferred : preferred // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

/// @nodoc
mixin _$MagnitudeDiagnosticView {

 String get magType; String get reason; String? get detail; int get nValid; int get minStations;
/// Create a copy of MagnitudeDiagnosticView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MagnitudeDiagnosticViewCopyWith<MagnitudeDiagnosticView> get copyWith => _$MagnitudeDiagnosticViewCopyWithImpl<MagnitudeDiagnosticView>(this as MagnitudeDiagnosticView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MagnitudeDiagnosticView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MagnitudeDiagnosticView&&(identical(other.magType, _this.magType) || other.magType == _this.magType)&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&(identical(other.detail, _this.detail) || other.detail == _this.detail)&&(identical(other.nValid, _this.nValid) || other.nValid == _this.nValid)&&(identical(other.minStations, _this.minStations) || other.minStations == _this.minStations));
}


@override
int get hashCode {
  final _this = this as MagnitudeDiagnosticView;
  return Object.hash(runtimeType,_this.magType,_this.reason,_this.detail,_this.nValid,_this.minStations);
}

@override
String toString() {
  final _this = this as MagnitudeDiagnosticView;
  return 'MagnitudeDiagnosticView(magType: ${_this.magType}, reason: ${_this.reason}, detail: ${_this.detail}, nValid: ${_this.nValid}, minStations: ${_this.minStations})';
}


}

/// @nodoc
abstract mixin class $MagnitudeDiagnosticViewCopyWith<$Res>  {
  factory $MagnitudeDiagnosticViewCopyWith(MagnitudeDiagnosticView value, $Res Function(MagnitudeDiagnosticView) _then) = _$MagnitudeDiagnosticViewCopyWithImpl;
@useResult
$Res call({
 String magType, String reason, String? detail, int nValid, int minStations
});




}
/// @nodoc
class _$MagnitudeDiagnosticViewCopyWithImpl<$Res>
    implements $MagnitudeDiagnosticViewCopyWith<$Res> {
  _$MagnitudeDiagnosticViewCopyWithImpl(this._self, this._then);

  final MagnitudeDiagnosticView _self;
  final $Res Function(MagnitudeDiagnosticView) _then;

/// Create a copy of MagnitudeDiagnosticView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? magType = null,Object? reason = null,Object? detail = freezed,Object? nValid = null,Object? minStations = null,}) {
  return _then(MagnitudeDiagnosticView(
magType: null == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,nValid: null == nValid ? _self.nValid : nValid // ignore: cast_nullable_to_non_nullable
as int,minStations: null == minStations ? _self.minStations : minStations // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MagnitudeDiagnosticView].
extension MagnitudeDiagnosticViewPatterns on MagnitudeDiagnosticView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MagnitudeDiagnosticView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MagnitudeDiagnosticView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MagnitudeDiagnosticView value)  $default,){
final _that = this;
switch (_that) {
case _MagnitudeDiagnosticView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MagnitudeDiagnosticView value)?  $default,){
final _that = this;
switch (_that) {
case _MagnitudeDiagnosticView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String magType,  String reason,  String? detail,  int nValid,  int minStations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MagnitudeDiagnosticView() when $default != null:
return $default(_that.magType,_that.reason,_that.detail,_that.nValid,_that.minStations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String magType,  String reason,  String? detail,  int nValid,  int minStations)  $default,) {final _that = this;
switch (_that) {
case _MagnitudeDiagnosticView():
return $default(_that.magType,_that.reason,_that.detail,_that.nValid,_that.minStations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String magType,  String reason,  String? detail,  int nValid,  int minStations)?  $default,) {final _that = this;
switch (_that) {
case _MagnitudeDiagnosticView() when $default != null:
return $default(_that.magType,_that.reason,_that.detail,_that.nValid,_that.minStations);case _:
  return null;

}
}

}

/// @nodoc


class _MagnitudeDiagnosticView implements MagnitudeDiagnosticView {
  const _MagnitudeDiagnosticView({required this.magType, required this.reason, required this.detail, required this.nValid, required this.minStations});
  

@override final  String magType;
@override final  String reason;
@override final  String? detail;
@override final  int nValid;
@override final  int minStations;

/// Create a copy of MagnitudeDiagnosticView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MagnitudeDiagnosticViewCopyWith<_MagnitudeDiagnosticView> get copyWith => __$MagnitudeDiagnosticViewCopyWithImpl<_MagnitudeDiagnosticView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MagnitudeDiagnosticView&&(identical(other.magType, magType) || other.magType == magType)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.detail, detail) || other.detail == detail)&&(identical(other.nValid, nValid) || other.nValid == nValid)&&(identical(other.minStations, minStations) || other.minStations == minStations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,magType,reason,detail,nValid,minStations);
}

@override
String toString() {
    return 'MagnitudeDiagnosticView(magType: $magType, reason: $reason, detail: $detail, nValid: $nValid, minStations: $minStations)';
}


}

/// @nodoc
abstract mixin class _$MagnitudeDiagnosticViewCopyWith<$Res> implements $MagnitudeDiagnosticViewCopyWith<$Res> {
  factory _$MagnitudeDiagnosticViewCopyWith(_MagnitudeDiagnosticView value, $Res Function(_MagnitudeDiagnosticView) _then) = __$MagnitudeDiagnosticViewCopyWithImpl;
@override @useResult
$Res call({
 String magType, String reason, String? detail, int nValid, int minStations
});




}
/// @nodoc
class __$MagnitudeDiagnosticViewCopyWithImpl<$Res>
    implements _$MagnitudeDiagnosticViewCopyWith<$Res> {
  __$MagnitudeDiagnosticViewCopyWithImpl(this._self, this._then);

  final _MagnitudeDiagnosticView _self;
  final $Res Function(_MagnitudeDiagnosticView) _then;

/// Create a copy of MagnitudeDiagnosticView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? magType = null,Object? reason = null,Object? detail = freezed,Object? nValid = null,Object? minStations = null,}) {
  return _then(_MagnitudeDiagnosticView(
magType: null == magType ? _self.magType : magType // ignore: cast_nullable_to_non_nullable
as String,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String,detail: freezed == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String?,nValid: null == nValid ? _self.nValid : nValid // ignore: cast_nullable_to_non_nullable
as int,minStations: null == minStations ? _self.minStations : minStations // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
