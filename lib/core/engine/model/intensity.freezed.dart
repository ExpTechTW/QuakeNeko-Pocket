// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'intensity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ScaleReading {

 double get value; String get label; int get level;
/// Create a copy of ScaleReading
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<ScaleReading> get copyWith => _$ScaleReadingCopyWithImpl<ScaleReading>(this as ScaleReading, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScaleReading;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScaleReading&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.level, _this.level) || other.level == _this.level));
}


@override
int get hashCode {
  final _this = this as ScaleReading;
  return Object.hash(runtimeType,_this.value,_this.label,_this.level);
}

@override
String toString() {
  final _this = this as ScaleReading;
  return 'ScaleReading(value: ${_this.value}, label: ${_this.label}, level: ${_this.level})';
}


}

/// @nodoc
abstract mixin class $ScaleReadingCopyWith<$Res>  {
  factory $ScaleReadingCopyWith(ScaleReading value, $Res Function(ScaleReading) _then) = _$ScaleReadingCopyWithImpl;
@useResult
$Res call({
 double value, String label, int level
});




}
/// @nodoc
class _$ScaleReadingCopyWithImpl<$Res>
    implements $ScaleReadingCopyWith<$Res> {
  _$ScaleReadingCopyWithImpl(this._self, this._then);

  final ScaleReading _self;
  final $Res Function(ScaleReading) _then;

/// Create a copy of ScaleReading
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = null,Object? label = null,Object? level = null,}) {
  return _then(ScaleReading(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ScaleReading].
extension ScaleReadingPatterns on ScaleReading {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScaleReading value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScaleReading() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScaleReading value)  $default,){
final _that = this;
switch (_that) {
case _ScaleReading():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScaleReading value)?  $default,){
final _that = this;
switch (_that) {
case _ScaleReading() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double value,  String label,  int level)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScaleReading() when $default != null:
return $default(_that.value,_that.label,_that.level);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double value,  String label,  int level)  $default,) {final _that = this;
switch (_that) {
case _ScaleReading():
return $default(_that.value,_that.label,_that.level);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double value,  String label,  int level)?  $default,) {final _that = this;
switch (_that) {
case _ScaleReading() when $default != null:
return $default(_that.value,_that.label,_that.level);case _:
  return null;

}
}

}

/// @nodoc


class _ScaleReading implements ScaleReading {
  const _ScaleReading({required this.value, required this.label, required this.level});
  

@override final  double value;
@override final  String label;
@override final  int level;

/// Create a copy of ScaleReading
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScaleReadingCopyWith<_ScaleReading> get copyWith => __$ScaleReadingCopyWithImpl<_ScaleReading>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScaleReading&&(identical(other.value, value) || other.value == value)&&(identical(other.label, label) || other.label == label)&&(identical(other.level, level) || other.level == level));
}


@override
int get hashCode {
    return Object.hash(runtimeType,value,label,level);
}

@override
String toString() {
    return 'ScaleReading(value: $value, label: $label, level: $level)';
}


}

/// @nodoc
abstract mixin class _$ScaleReadingCopyWith<$Res> implements $ScaleReadingCopyWith<$Res> {
  factory _$ScaleReadingCopyWith(_ScaleReading value, $Res Function(_ScaleReading) _then) = __$ScaleReadingCopyWithImpl;
@override @useResult
$Res call({
 double value, String label, int level
});




}
/// @nodoc
class __$ScaleReadingCopyWithImpl<$Res>
    implements _$ScaleReadingCopyWith<$Res> {
  __$ScaleReadingCopyWithImpl(this._self, this._then);

  final _ScaleReading _self;
  final $Res Function(_ScaleReading) _then;

/// Create a copy of ScaleReading
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = null,Object? label = null,Object? level = null,}) {
  return _then(_ScaleReading(
value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$StationScales {

 ScaleReading get cwa; ScaleReading get cwaOld; ScaleReading get jma; ScaleReading get lpgm; ScaleReading get mmi; ScaleReading? get csis; double get pgaGal; double get pgaAxisGal; double get pgvCmS;
/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationScalesCopyWith<StationScales> get copyWith => _$StationScalesCopyWithImpl<StationScales>(this as StationScales, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StationScales;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StationScales&&(identical(other.cwa, _this.cwa) || other.cwa == _this.cwa)&&(identical(other.cwaOld, _this.cwaOld) || other.cwaOld == _this.cwaOld)&&(identical(other.jma, _this.jma) || other.jma == _this.jma)&&(identical(other.lpgm, _this.lpgm) || other.lpgm == _this.lpgm)&&(identical(other.mmi, _this.mmi) || other.mmi == _this.mmi)&&(identical(other.csis, _this.csis) || other.csis == _this.csis)&&(identical(other.pgaGal, _this.pgaGal) || other.pgaGal == _this.pgaGal)&&(identical(other.pgaAxisGal, _this.pgaAxisGal) || other.pgaAxisGal == _this.pgaAxisGal)&&(identical(other.pgvCmS, _this.pgvCmS) || other.pgvCmS == _this.pgvCmS));
}


@override
int get hashCode {
  final _this = this as StationScales;
  return Object.hash(runtimeType,_this.cwa,_this.cwaOld,_this.jma,_this.lpgm,_this.mmi,_this.csis,_this.pgaGal,_this.pgaAxisGal,_this.pgvCmS);
}

@override
String toString() {
  final _this = this as StationScales;
  return 'StationScales(cwa: ${_this.cwa}, cwaOld: ${_this.cwaOld}, jma: ${_this.jma}, lpgm: ${_this.lpgm}, mmi: ${_this.mmi}, csis: ${_this.csis}, pgaGal: ${_this.pgaGal}, pgaAxisGal: ${_this.pgaAxisGal}, pgvCmS: ${_this.pgvCmS})';
}


}

/// @nodoc
abstract mixin class $StationScalesCopyWith<$Res>  {
  factory $StationScalesCopyWith(StationScales value, $Res Function(StationScales) _then) = _$StationScalesCopyWithImpl;
@useResult
$Res call({
 ScaleReading cwa, ScaleReading cwaOld, ScaleReading jma, ScaleReading lpgm, ScaleReading mmi, ScaleReading? csis, double pgaGal, double pgaAxisGal, double pgvCmS
});


$ScaleReadingCopyWith<$Res> get cwa;$ScaleReadingCopyWith<$Res> get cwaOld;$ScaleReadingCopyWith<$Res> get jma;$ScaleReadingCopyWith<$Res> get lpgm;$ScaleReadingCopyWith<$Res> get mmi;$ScaleReadingCopyWith<$Res>? get csis;

}
/// @nodoc
class _$StationScalesCopyWithImpl<$Res>
    implements $StationScalesCopyWith<$Res> {
  _$StationScalesCopyWithImpl(this._self, this._then);

  final StationScales _self;
  final $Res Function(StationScales) _then;

/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? cwa = null,Object? cwaOld = null,Object? jma = null,Object? lpgm = null,Object? mmi = null,Object? csis = freezed,Object? pgaGal = null,Object? pgaAxisGal = null,Object? pgvCmS = null,}) {
  return _then(StationScales(
cwa: null == cwa ? _self.cwa : cwa // ignore: cast_nullable_to_non_nullable
as ScaleReading,cwaOld: null == cwaOld ? _self.cwaOld : cwaOld // ignore: cast_nullable_to_non_nullable
as ScaleReading,jma: null == jma ? _self.jma : jma // ignore: cast_nullable_to_non_nullable
as ScaleReading,lpgm: null == lpgm ? _self.lpgm : lpgm // ignore: cast_nullable_to_non_nullable
as ScaleReading,mmi: null == mmi ? _self.mmi : mmi // ignore: cast_nullable_to_non_nullable
as ScaleReading,csis: freezed == csis ? _self.csis : csis // ignore: cast_nullable_to_non_nullable
as ScaleReading?,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgaAxisGal: null == pgaAxisGal ? _self.pgaAxisGal : pgaAxisGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get cwa {
  
  return $ScaleReadingCopyWith<$Res>(_self.cwa, (value) {
    return _then(_self.copyWith(cwa: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get cwaOld {
  
  return $ScaleReadingCopyWith<$Res>(_self.cwaOld, (value) {
    return _then(_self.copyWith(cwaOld: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get jma {
  
  return $ScaleReadingCopyWith<$Res>(_self.jma, (value) {
    return _then(_self.copyWith(jma: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get lpgm {
  
  return $ScaleReadingCopyWith<$Res>(_self.lpgm, (value) {
    return _then(_self.copyWith(lpgm: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get mmi {
  
  return $ScaleReadingCopyWith<$Res>(_self.mmi, (value) {
    return _then(_self.copyWith(mmi: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res>? get csis {
    if (_self.csis == null) {
    return null;
  }

  return $ScaleReadingCopyWith<$Res>(_self.csis!, (value) {
    return _then(_self.copyWith(csis: value));
  });
}
}


/// Adds pattern-matching-related methods to [StationScales].
extension StationScalesPatterns on StationScales {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StationScales value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StationScales() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StationScales value)  $default,){
final _that = this;
switch (_that) {
case _StationScales():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StationScales value)?  $default,){
final _that = this;
switch (_that) {
case _StationScales() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ScaleReading cwa,  ScaleReading cwaOld,  ScaleReading jma,  ScaleReading lpgm,  ScaleReading mmi,  ScaleReading? csis,  double pgaGal,  double pgaAxisGal,  double pgvCmS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StationScales() when $default != null:
return $default(_that.cwa,_that.cwaOld,_that.jma,_that.lpgm,_that.mmi,_that.csis,_that.pgaGal,_that.pgaAxisGal,_that.pgvCmS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ScaleReading cwa,  ScaleReading cwaOld,  ScaleReading jma,  ScaleReading lpgm,  ScaleReading mmi,  ScaleReading? csis,  double pgaGal,  double pgaAxisGal,  double pgvCmS)  $default,) {final _that = this;
switch (_that) {
case _StationScales():
return $default(_that.cwa,_that.cwaOld,_that.jma,_that.lpgm,_that.mmi,_that.csis,_that.pgaGal,_that.pgaAxisGal,_that.pgvCmS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ScaleReading cwa,  ScaleReading cwaOld,  ScaleReading jma,  ScaleReading lpgm,  ScaleReading mmi,  ScaleReading? csis,  double pgaGal,  double pgaAxisGal,  double pgvCmS)?  $default,) {final _that = this;
switch (_that) {
case _StationScales() when $default != null:
return $default(_that.cwa,_that.cwaOld,_that.jma,_that.lpgm,_that.mmi,_that.csis,_that.pgaGal,_that.pgaAxisGal,_that.pgvCmS);case _:
  return null;

}
}

}

/// @nodoc


class _StationScales extends StationScales {
  const _StationScales({required this.cwa, required this.cwaOld, required this.jma, required this.lpgm, required this.mmi, required this.csis, required this.pgaGal, required this.pgaAxisGal, required this.pgvCmS}): super._();
  

@override final  ScaleReading cwa;
@override final  ScaleReading cwaOld;
@override final  ScaleReading jma;
@override final  ScaleReading lpgm;
@override final  ScaleReading mmi;
@override final  ScaleReading? csis;
@override final  double pgaGal;
@override final  double pgaAxisGal;
@override final  double pgvCmS;

/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationScalesCopyWith<_StationScales> get copyWith => __$StationScalesCopyWithImpl<_StationScales>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StationScales&&(identical(other.cwa, cwa) || other.cwa == cwa)&&(identical(other.cwaOld, cwaOld) || other.cwaOld == cwaOld)&&(identical(other.jma, jma) || other.jma == jma)&&(identical(other.lpgm, lpgm) || other.lpgm == lpgm)&&(identical(other.mmi, mmi) || other.mmi == mmi)&&(identical(other.csis, csis) || other.csis == csis)&&(identical(other.pgaGal, pgaGal) || other.pgaGal == pgaGal)&&(identical(other.pgaAxisGal, pgaAxisGal) || other.pgaAxisGal == pgaAxisGal)&&(identical(other.pgvCmS, pgvCmS) || other.pgvCmS == pgvCmS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cwa,cwaOld,jma,lpgm,mmi,csis,pgaGal,pgaAxisGal,pgvCmS);
}

@override
String toString() {
    return 'StationScales(cwa: $cwa, cwaOld: $cwaOld, jma: $jma, lpgm: $lpgm, mmi: $mmi, csis: $csis, pgaGal: $pgaGal, pgaAxisGal: $pgaAxisGal, pgvCmS: $pgvCmS)';
}


}

/// @nodoc
abstract mixin class _$StationScalesCopyWith<$Res> implements $StationScalesCopyWith<$Res> {
  factory _$StationScalesCopyWith(_StationScales value, $Res Function(_StationScales) _then) = __$StationScalesCopyWithImpl;
@override @useResult
$Res call({
 ScaleReading cwa, ScaleReading cwaOld, ScaleReading jma, ScaleReading lpgm, ScaleReading mmi, ScaleReading? csis, double pgaGal, double pgaAxisGal, double pgvCmS
});


@override $ScaleReadingCopyWith<$Res> get cwa;@override $ScaleReadingCopyWith<$Res> get cwaOld;@override $ScaleReadingCopyWith<$Res> get jma;@override $ScaleReadingCopyWith<$Res> get lpgm;@override $ScaleReadingCopyWith<$Res> get mmi;@override $ScaleReadingCopyWith<$Res>? get csis;

}
/// @nodoc
class __$StationScalesCopyWithImpl<$Res>
    implements _$StationScalesCopyWith<$Res> {
  __$StationScalesCopyWithImpl(this._self, this._then);

  final _StationScales _self;
  final $Res Function(_StationScales) _then;

/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? cwa = null,Object? cwaOld = null,Object? jma = null,Object? lpgm = null,Object? mmi = null,Object? csis = freezed,Object? pgaGal = null,Object? pgaAxisGal = null,Object? pgvCmS = null,}) {
  return _then(_StationScales(
cwa: null == cwa ? _self.cwa : cwa // ignore: cast_nullable_to_non_nullable
as ScaleReading,cwaOld: null == cwaOld ? _self.cwaOld : cwaOld // ignore: cast_nullable_to_non_nullable
as ScaleReading,jma: null == jma ? _self.jma : jma // ignore: cast_nullable_to_non_nullable
as ScaleReading,lpgm: null == lpgm ? _self.lpgm : lpgm // ignore: cast_nullable_to_non_nullable
as ScaleReading,mmi: null == mmi ? _self.mmi : mmi // ignore: cast_nullable_to_non_nullable
as ScaleReading,csis: freezed == csis ? _self.csis : csis // ignore: cast_nullable_to_non_nullable
as ScaleReading?,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgaAxisGal: null == pgaAxisGal ? _self.pgaAxisGal : pgaAxisGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get cwa {
  
  return $ScaleReadingCopyWith<$Res>(_self.cwa, (value) {
    return _then(_self.copyWith(cwa: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get cwaOld {
  
  return $ScaleReadingCopyWith<$Res>(_self.cwaOld, (value) {
    return _then(_self.copyWith(cwaOld: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get jma {
  
  return $ScaleReadingCopyWith<$Res>(_self.jma, (value) {
    return _then(_self.copyWith(jma: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get lpgm {
  
  return $ScaleReadingCopyWith<$Res>(_self.lpgm, (value) {
    return _then(_self.copyWith(lpgm: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res> get mmi {
  
  return $ScaleReadingCopyWith<$Res>(_self.mmi, (value) {
    return _then(_self.copyWith(mmi: value));
  });
}/// Create a copy of StationScales
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScaleReadingCopyWith<$Res>? get csis {
    if (_self.csis == null) {
    return null;
  }

  return $ScaleReadingCopyWith<$Res>(_self.csis!, (value) {
    return _then(_self.copyWith(csis: value));
  });
}
}

/// @nodoc
mixin _$StationIntensity {

 String get station; String get name; double get lat; double get lon; String get instrument; IntensityStatus get status; double get start; double get end; bool get triaxial; StationScales? get scales;
/// Create a copy of StationIntensity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationIntensityCopyWith<StationIntensity> get copyWith => _$StationIntensityCopyWithImpl<StationIntensity>(this as StationIntensity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StationIntensity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StationIntensity&&(identical(other.station, _this.station) || other.station == _this.station)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.instrument, _this.instrument) || other.instrument == _this.instrument)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.triaxial, _this.triaxial) || other.triaxial == _this.triaxial)&&(identical(other.scales, _this.scales) || other.scales == _this.scales));
}


@override
int get hashCode {
  final _this = this as StationIntensity;
  return Object.hash(runtimeType,_this.station,_this.name,_this.lat,_this.lon,_this.instrument,_this.status,_this.start,_this.end,_this.triaxial,_this.scales);
}

@override
String toString() {
  final _this = this as StationIntensity;
  return 'StationIntensity(station: ${_this.station}, name: ${_this.name}, lat: ${_this.lat}, lon: ${_this.lon}, instrument: ${_this.instrument}, status: ${_this.status}, start: ${_this.start}, end: ${_this.end}, triaxial: ${_this.triaxial}, scales: ${_this.scales})';
}


}

/// @nodoc
abstract mixin class $StationIntensityCopyWith<$Res>  {
  factory $StationIntensityCopyWith(StationIntensity value, $Res Function(StationIntensity) _then) = _$StationIntensityCopyWithImpl;
@useResult
$Res call({
 String station, String name, double lat, double lon, String instrument, IntensityStatus status, double start, double end, bool triaxial, StationScales? scales
});


$StationScalesCopyWith<$Res>? get scales;

}
/// @nodoc
class _$StationIntensityCopyWithImpl<$Res>
    implements $StationIntensityCopyWith<$Res> {
  _$StationIntensityCopyWithImpl(this._self, this._then);

  final StationIntensity _self;
  final $Res Function(StationIntensity) _then;

/// Create a copy of StationIntensity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? station = null,Object? name = null,Object? lat = null,Object? lon = null,Object? instrument = null,Object? status = null,Object? start = null,Object? end = null,Object? triaxial = null,Object? scales = freezed,}) {
  return _then(StationIntensity(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,instrument: null == instrument ? _self.instrument : instrument // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IntensityStatus,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,triaxial: null == triaxial ? _self.triaxial : triaxial // ignore: cast_nullable_to_non_nullable
as bool,scales: freezed == scales ? _self.scales : scales // ignore: cast_nullable_to_non_nullable
as StationScales?,
  ));
}
/// Create a copy of StationIntensity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StationScalesCopyWith<$Res>? get scales {
    if (_self.scales == null) {
    return null;
  }

  return $StationScalesCopyWith<$Res>(_self.scales!, (value) {
    return _then(_self.copyWith(scales: value));
  });
}
}


/// Adds pattern-matching-related methods to [StationIntensity].
extension StationIntensityPatterns on StationIntensity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StationIntensity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StationIntensity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StationIntensity value)  $default,){
final _that = this;
switch (_that) {
case _StationIntensity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StationIntensity value)?  $default,){
final _that = this;
switch (_that) {
case _StationIntensity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String station,  String name,  double lat,  double lon,  String instrument,  IntensityStatus status,  double start,  double end,  bool triaxial,  StationScales? scales)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StationIntensity() when $default != null:
return $default(_that.station,_that.name,_that.lat,_that.lon,_that.instrument,_that.status,_that.start,_that.end,_that.triaxial,_that.scales);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String station,  String name,  double lat,  double lon,  String instrument,  IntensityStatus status,  double start,  double end,  bool triaxial,  StationScales? scales)  $default,) {final _that = this;
switch (_that) {
case _StationIntensity():
return $default(_that.station,_that.name,_that.lat,_that.lon,_that.instrument,_that.status,_that.start,_that.end,_that.triaxial,_that.scales);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String station,  String name,  double lat,  double lon,  String instrument,  IntensityStatus status,  double start,  double end,  bool triaxial,  StationScales? scales)?  $default,) {final _that = this;
switch (_that) {
case _StationIntensity() when $default != null:
return $default(_that.station,_that.name,_that.lat,_that.lon,_that.instrument,_that.status,_that.start,_that.end,_that.triaxial,_that.scales);case _:
  return null;

}
}

}

/// @nodoc


class _StationIntensity implements StationIntensity {
  const _StationIntensity({required this.station, required this.name, required this.lat, required this.lon, required this.instrument, required this.status, required this.start, required this.end, required this.triaxial, required this.scales});
  

@override final  String station;
@override final  String name;
@override final  double lat;
@override final  double lon;
@override final  String instrument;
@override final  IntensityStatus status;
@override final  double start;
@override final  double end;
@override final  bool triaxial;
@override final  StationScales? scales;

/// Create a copy of StationIntensity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationIntensityCopyWith<_StationIntensity> get copyWith => __$StationIntensityCopyWithImpl<_StationIntensity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StationIntensity&&(identical(other.station, station) || other.station == station)&&(identical(other.name, name) || other.name == name)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.instrument, instrument) || other.instrument == instrument)&&(identical(other.status, status) || other.status == status)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.triaxial, triaxial) || other.triaxial == triaxial)&&(identical(other.scales, scales) || other.scales == scales));
}


@override
int get hashCode {
    return Object.hash(runtimeType,station,name,lat,lon,instrument,status,start,end,triaxial,scales);
}

@override
String toString() {
    return 'StationIntensity(station: $station, name: $name, lat: $lat, lon: $lon, instrument: $instrument, status: $status, start: $start, end: $end, triaxial: $triaxial, scales: $scales)';
}


}

/// @nodoc
abstract mixin class _$StationIntensityCopyWith<$Res> implements $StationIntensityCopyWith<$Res> {
  factory _$StationIntensityCopyWith(_StationIntensity value, $Res Function(_StationIntensity) _then) = __$StationIntensityCopyWithImpl;
@override @useResult
$Res call({
 String station, String name, double lat, double lon, String instrument, IntensityStatus status, double start, double end, bool triaxial, StationScales? scales
});


@override $StationScalesCopyWith<$Res>? get scales;

}
/// @nodoc
class __$StationIntensityCopyWithImpl<$Res>
    implements _$StationIntensityCopyWith<$Res> {
  __$StationIntensityCopyWithImpl(this._self, this._then);

  final _StationIntensity _self;
  final $Res Function(_StationIntensity) _then;

/// Create a copy of StationIntensity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? station = null,Object? name = null,Object? lat = null,Object? lon = null,Object? instrument = null,Object? status = null,Object? start = null,Object? end = null,Object? triaxial = null,Object? scales = freezed,}) {
  return _then(_StationIntensity(
station: null == station ? _self.station : station // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,instrument: null == instrument ? _self.instrument : instrument // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as IntensityStatus,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double,triaxial: null == triaxial ? _self.triaxial : triaxial // ignore: cast_nullable_to_non_nullable
as bool,scales: freezed == scales ? _self.scales : scales // ignore: cast_nullable_to_non_nullable
as StationScales?,
  ));
}

/// Create a copy of StationIntensity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StationScalesCopyWith<$Res>? get scales {
    if (_self.scales == null) {
    return null;
  }

  return $StationScalesCopyWith<$Res>(_self.scales!, (value) {
    return _then(_self.copyWith(scales: value));
  });
}
}

/// @nodoc
mixin _$IntensityMapView {

 int get id; double get t0; double get t1; int get total; int get measured; bool get cached; List<StationIntensity> get stations;
/// Create a copy of IntensityMapView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IntensityMapViewCopyWith<IntensityMapView> get copyWith => _$IntensityMapViewCopyWithImpl<IntensityMapView>(this as IntensityMapView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as IntensityMapView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IntensityMapView&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.t0, _this.t0) || other.t0 == _this.t0)&&(identical(other.t1, _this.t1) || other.t1 == _this.t1)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.measured, _this.measured) || other.measured == _this.measured)&&(identical(other.cached, _this.cached) || other.cached == _this.cached)&&const DeepCollectionEquality().equals(other.stations, _this.stations));
}


@override
int get hashCode {
  final _this = this as IntensityMapView;
  return Object.hash(runtimeType,_this.id,_this.t0,_this.t1,_this.total,_this.measured,_this.cached,const DeepCollectionEquality().hash(_this.stations));
}

@override
String toString() {
  final _this = this as IntensityMapView;
  return 'IntensityMapView(id: ${_this.id}, t0: ${_this.t0}, t1: ${_this.t1}, total: ${_this.total}, measured: ${_this.measured}, cached: ${_this.cached}, stations: ${_this.stations})';
}


}

/// @nodoc
abstract mixin class $IntensityMapViewCopyWith<$Res>  {
  factory $IntensityMapViewCopyWith(IntensityMapView value, $Res Function(IntensityMapView) _then) = _$IntensityMapViewCopyWithImpl;
@useResult
$Res call({
 int id, double t0, double t1, int total, int measured, bool cached, List<StationIntensity> stations
});




}
/// @nodoc
class _$IntensityMapViewCopyWithImpl<$Res>
    implements $IntensityMapViewCopyWith<$Res> {
  _$IntensityMapViewCopyWithImpl(this._self, this._then);

  final IntensityMapView _self;
  final $Res Function(IntensityMapView) _then;

/// Create a copy of IntensityMapView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? t0 = null,Object? t1 = null,Object? total = null,Object? measured = null,Object? cached = null,Object? stations = null,}) {
  return _then(IntensityMapView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,measured: null == measured ? _self.measured : measured // ignore: cast_nullable_to_non_nullable
as int,cached: null == cached ? _self.cached : cached // ignore: cast_nullable_to_non_nullable
as bool,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<StationIntensity>,
  ));
}

}


/// Adds pattern-matching-related methods to [IntensityMapView].
extension IntensityMapViewPatterns on IntensityMapView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IntensityMapView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IntensityMapView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IntensityMapView value)  $default,){
final _that = this;
switch (_that) {
case _IntensityMapView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IntensityMapView value)?  $default,){
final _that = this;
switch (_that) {
case _IntensityMapView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  double t0,  double t1,  int total,  int measured,  bool cached,  List<StationIntensity> stations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IntensityMapView() when $default != null:
return $default(_that.id,_that.t0,_that.t1,_that.total,_that.measured,_that.cached,_that.stations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  double t0,  double t1,  int total,  int measured,  bool cached,  List<StationIntensity> stations)  $default,) {final _that = this;
switch (_that) {
case _IntensityMapView():
return $default(_that.id,_that.t0,_that.t1,_that.total,_that.measured,_that.cached,_that.stations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  double t0,  double t1,  int total,  int measured,  bool cached,  List<StationIntensity> stations)?  $default,) {final _that = this;
switch (_that) {
case _IntensityMapView() when $default != null:
return $default(_that.id,_that.t0,_that.t1,_that.total,_that.measured,_that.cached,_that.stations);case _:
  return null;

}
}

}

/// @nodoc


class _IntensityMapView implements IntensityMapView {
  const _IntensityMapView({required this.id, required this.t0, required this.t1, required this.total, required this.measured, required this.cached, required this.stations});
  

@override final  int id;
@override final  double t0;
@override final  double t1;
@override final  int total;
@override final  int measured;
@override final  bool cached;
@override final  List<StationIntensity> stations;

/// Create a copy of IntensityMapView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IntensityMapViewCopyWith<_IntensityMapView> get copyWith => __$IntensityMapViewCopyWithImpl<_IntensityMapView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IntensityMapView&&(identical(other.id, id) || other.id == id)&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1)&&(identical(other.total, total) || other.total == total)&&(identical(other.measured, measured) || other.measured == measured)&&(identical(other.cached, cached) || other.cached == cached)&&const DeepCollectionEquality().equals(other.stations, stations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,t0,t1,total,measured,cached,const DeepCollectionEquality().hash(stations));
}

@override
String toString() {
    return 'IntensityMapView(id: $id, t0: $t0, t1: $t1, total: $total, measured: $measured, cached: $cached, stations: $stations)';
}


}

/// @nodoc
abstract mixin class _$IntensityMapViewCopyWith<$Res> implements $IntensityMapViewCopyWith<$Res> {
  factory _$IntensityMapViewCopyWith(_IntensityMapView value, $Res Function(_IntensityMapView) _then) = __$IntensityMapViewCopyWithImpl;
@override @useResult
$Res call({
 int id, double t0, double t1, int total, int measured, bool cached, List<StationIntensity> stations
});




}
/// @nodoc
class __$IntensityMapViewCopyWithImpl<$Res>
    implements _$IntensityMapViewCopyWith<$Res> {
  __$IntensityMapViewCopyWithImpl(this._self, this._then);

  final _IntensityMapView _self;
  final $Res Function(_IntensityMapView) _then;

/// Create a copy of IntensityMapView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? t0 = null,Object? t1 = null,Object? total = null,Object? measured = null,Object? cached = null,Object? stations = null,}) {
  return _then(_IntensityMapView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,measured: null == measured ? _self.measured : measured // ignore: cast_nullable_to_non_nullable
as int,cached: null == cached ? _self.cached : cached // ignore: cast_nullable_to_non_nullable
as bool,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as List<StationIntensity>,
  ));
}


}

// dart format on
