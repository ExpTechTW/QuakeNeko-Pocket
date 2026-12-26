// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'responses.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResponseImportStats {

 int get filesScanned; int get added; int get replaced; List<String> get errors;
/// Create a copy of ResponseImportStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseImportStatsCopyWith<ResponseImportStats> get copyWith => _$ResponseImportStatsCopyWithImpl<ResponseImportStats>(this as ResponseImportStats, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResponseImportStats;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponseImportStats&&(identical(other.filesScanned, _this.filesScanned) || other.filesScanned == _this.filesScanned)&&(identical(other.added, _this.added) || other.added == _this.added)&&(identical(other.replaced, _this.replaced) || other.replaced == _this.replaced)&&const DeepCollectionEquality().equals(other.errors, _this.errors));
}


@override
int get hashCode {
  final _this = this as ResponseImportStats;
  return Object.hash(runtimeType,_this.filesScanned,_this.added,_this.replaced,const DeepCollectionEquality().hash(_this.errors));
}

@override
String toString() {
  final _this = this as ResponseImportStats;
  return 'ResponseImportStats(filesScanned: ${_this.filesScanned}, added: ${_this.added}, replaced: ${_this.replaced}, errors: ${_this.errors})';
}


}

/// @nodoc
abstract mixin class $ResponseImportStatsCopyWith<$Res>  {
  factory $ResponseImportStatsCopyWith(ResponseImportStats value, $Res Function(ResponseImportStats) _then) = _$ResponseImportStatsCopyWithImpl;
@useResult
$Res call({
 int filesScanned, int added, int replaced, List<String> errors
});




}
/// @nodoc
class _$ResponseImportStatsCopyWithImpl<$Res>
    implements $ResponseImportStatsCopyWith<$Res> {
  _$ResponseImportStatsCopyWithImpl(this._self, this._then);

  final ResponseImportStats _self;
  final $Res Function(ResponseImportStats) _then;

/// Create a copy of ResponseImportStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? filesScanned = null,Object? added = null,Object? replaced = null,Object? errors = null,}) {
  return _then(ResponseImportStats(
filesScanned: null == filesScanned ? _self.filesScanned : filesScanned // ignore: cast_nullable_to_non_nullable
as int,added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,replaced: null == replaced ? _self.replaced : replaced // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResponseImportStats].
extension ResponseImportStatsPatterns on ResponseImportStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResponseImportStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResponseImportStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResponseImportStats value)  $default,){
final _that = this;
switch (_that) {
case _ResponseImportStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResponseImportStats value)?  $default,){
final _that = this;
switch (_that) {
case _ResponseImportStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int filesScanned,  int added,  int replaced,  List<String> errors)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResponseImportStats() when $default != null:
return $default(_that.filesScanned,_that.added,_that.replaced,_that.errors);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int filesScanned,  int added,  int replaced,  List<String> errors)  $default,) {final _that = this;
switch (_that) {
case _ResponseImportStats():
return $default(_that.filesScanned,_that.added,_that.replaced,_that.errors);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int filesScanned,  int added,  int replaced,  List<String> errors)?  $default,) {final _that = this;
switch (_that) {
case _ResponseImportStats() when $default != null:
return $default(_that.filesScanned,_that.added,_that.replaced,_that.errors);case _:
  return null;

}
}

}

/// @nodoc


class _ResponseImportStats implements ResponseImportStats {
  const _ResponseImportStats({required this.filesScanned, required this.added, required this.replaced, required this.errors});
  

@override final  int filesScanned;
@override final  int added;
@override final  int replaced;
@override final  List<String> errors;

/// Create a copy of ResponseImportStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponseImportStatsCopyWith<_ResponseImportStats> get copyWith => __$ResponseImportStatsCopyWithImpl<_ResponseImportStats>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResponseImportStats&&(identical(other.filesScanned, filesScanned) || other.filesScanned == filesScanned)&&(identical(other.added, added) || other.added == added)&&(identical(other.replaced, replaced) || other.replaced == replaced)&&const DeepCollectionEquality().equals(other.errors, errors));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filesScanned,added,replaced,const DeepCollectionEquality().hash(errors));
}

@override
String toString() {
    return 'ResponseImportStats(filesScanned: $filesScanned, added: $added, replaced: $replaced, errors: $errors)';
}


}

/// @nodoc
abstract mixin class _$ResponseImportStatsCopyWith<$Res> implements $ResponseImportStatsCopyWith<$Res> {
  factory _$ResponseImportStatsCopyWith(_ResponseImportStats value, $Res Function(_ResponseImportStats) _then) = __$ResponseImportStatsCopyWithImpl;
@override @useResult
$Res call({
 int filesScanned, int added, int replaced, List<String> errors
});




}
/// @nodoc
class __$ResponseImportStatsCopyWithImpl<$Res>
    implements _$ResponseImportStatsCopyWith<$Res> {
  __$ResponseImportStatsCopyWithImpl(this._self, this._then);

  final _ResponseImportStats _self;
  final $Res Function(_ResponseImportStats) _then;

/// Create a copy of ResponseImportStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? filesScanned = null,Object? added = null,Object? replaced = null,Object? errors = null,}) {
  return _then(_ResponseImportStats(
filesScanned: null == filesScanned ? _self.filesScanned : filesScanned // ignore: cast_nullable_to_non_nullable
as int,added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,replaced: null == replaced ? _self.replaced : replaced // ignore: cast_nullable_to_non_nullable
as int,errors: null == errors ? _self.errors : errors // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$ResponseInventorySummary {

 String get dbPath; int get stationCount; int get channelCount; int get epochCount; List<String> get formats; ResponseImportStats? get lastImport; int get temporaryStationCount; int get temporaryChannelCount; int get temporaryEpochCount; ResponseImportStats? get temporaryLastImport;
/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseInventorySummaryCopyWith<ResponseInventorySummary> get copyWith => _$ResponseInventorySummaryCopyWithImpl<ResponseInventorySummary>(this as ResponseInventorySummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResponseInventorySummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponseInventorySummary&&(identical(other.dbPath, _this.dbPath) || other.dbPath == _this.dbPath)&&(identical(other.stationCount, _this.stationCount) || other.stationCount == _this.stationCount)&&(identical(other.channelCount, _this.channelCount) || other.channelCount == _this.channelCount)&&(identical(other.epochCount, _this.epochCount) || other.epochCount == _this.epochCount)&&const DeepCollectionEquality().equals(other.formats, _this.formats)&&(identical(other.lastImport, _this.lastImport) || other.lastImport == _this.lastImport)&&(identical(other.temporaryStationCount, _this.temporaryStationCount) || other.temporaryStationCount == _this.temporaryStationCount)&&(identical(other.temporaryChannelCount, _this.temporaryChannelCount) || other.temporaryChannelCount == _this.temporaryChannelCount)&&(identical(other.temporaryEpochCount, _this.temporaryEpochCount) || other.temporaryEpochCount == _this.temporaryEpochCount)&&(identical(other.temporaryLastImport, _this.temporaryLastImport) || other.temporaryLastImport == _this.temporaryLastImport));
}


@override
int get hashCode {
  final _this = this as ResponseInventorySummary;
  return Object.hash(runtimeType,_this.dbPath,_this.stationCount,_this.channelCount,_this.epochCount,const DeepCollectionEquality().hash(_this.formats),_this.lastImport,_this.temporaryStationCount,_this.temporaryChannelCount,_this.temporaryEpochCount,_this.temporaryLastImport);
}

@override
String toString() {
  final _this = this as ResponseInventorySummary;
  return 'ResponseInventorySummary(dbPath: ${_this.dbPath}, stationCount: ${_this.stationCount}, channelCount: ${_this.channelCount}, epochCount: ${_this.epochCount}, formats: ${_this.formats}, lastImport: ${_this.lastImport}, temporaryStationCount: ${_this.temporaryStationCount}, temporaryChannelCount: ${_this.temporaryChannelCount}, temporaryEpochCount: ${_this.temporaryEpochCount}, temporaryLastImport: ${_this.temporaryLastImport})';
}


}

/// @nodoc
abstract mixin class $ResponseInventorySummaryCopyWith<$Res>  {
  factory $ResponseInventorySummaryCopyWith(ResponseInventorySummary value, $Res Function(ResponseInventorySummary) _then) = _$ResponseInventorySummaryCopyWithImpl;
@useResult
$Res call({
 String dbPath, int stationCount, int channelCount, int epochCount, List<String> formats, ResponseImportStats? lastImport, int temporaryStationCount, int temporaryChannelCount, int temporaryEpochCount, ResponseImportStats? temporaryLastImport
});


$ResponseImportStatsCopyWith<$Res>? get lastImport;$ResponseImportStatsCopyWith<$Res>? get temporaryLastImport;

}
/// @nodoc
class _$ResponseInventorySummaryCopyWithImpl<$Res>
    implements $ResponseInventorySummaryCopyWith<$Res> {
  _$ResponseInventorySummaryCopyWithImpl(this._self, this._then);

  final ResponseInventorySummary _self;
  final $Res Function(ResponseInventorySummary) _then;

/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dbPath = null,Object? stationCount = null,Object? channelCount = null,Object? epochCount = null,Object? formats = null,Object? lastImport = freezed,Object? temporaryStationCount = null,Object? temporaryChannelCount = null,Object? temporaryEpochCount = null,Object? temporaryLastImport = freezed,}) {
  return _then(ResponseInventorySummary(
dbPath: null == dbPath ? _self.dbPath : dbPath // ignore: cast_nullable_to_non_nullable
as String,stationCount: null == stationCount ? _self.stationCount : stationCount // ignore: cast_nullable_to_non_nullable
as int,channelCount: null == channelCount ? _self.channelCount : channelCount // ignore: cast_nullable_to_non_nullable
as int,epochCount: null == epochCount ? _self.epochCount : epochCount // ignore: cast_nullable_to_non_nullable
as int,formats: null == formats ? _self.formats : formats // ignore: cast_nullable_to_non_nullable
as List<String>,lastImport: freezed == lastImport ? _self.lastImport : lastImport // ignore: cast_nullable_to_non_nullable
as ResponseImportStats?,temporaryStationCount: null == temporaryStationCount ? _self.temporaryStationCount : temporaryStationCount // ignore: cast_nullable_to_non_nullable
as int,temporaryChannelCount: null == temporaryChannelCount ? _self.temporaryChannelCount : temporaryChannelCount // ignore: cast_nullable_to_non_nullable
as int,temporaryEpochCount: null == temporaryEpochCount ? _self.temporaryEpochCount : temporaryEpochCount // ignore: cast_nullable_to_non_nullable
as int,temporaryLastImport: freezed == temporaryLastImport ? _self.temporaryLastImport : temporaryLastImport // ignore: cast_nullable_to_non_nullable
as ResponseImportStats?,
  ));
}
/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseImportStatsCopyWith<$Res>? get lastImport {
    if (_self.lastImport == null) {
    return null;
  }

  return $ResponseImportStatsCopyWith<$Res>(_self.lastImport!, (value) {
    return _then(_self.copyWith(lastImport: value));
  });
}/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseImportStatsCopyWith<$Res>? get temporaryLastImport {
    if (_self.temporaryLastImport == null) {
    return null;
  }

  return $ResponseImportStatsCopyWith<$Res>(_self.temporaryLastImport!, (value) {
    return _then(_self.copyWith(temporaryLastImport: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResponseInventorySummary].
extension ResponseInventorySummaryPatterns on ResponseInventorySummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResponseInventorySummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResponseInventorySummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResponseInventorySummary value)  $default,){
final _that = this;
switch (_that) {
case _ResponseInventorySummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResponseInventorySummary value)?  $default,){
final _that = this;
switch (_that) {
case _ResponseInventorySummary() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String dbPath,  int stationCount,  int channelCount,  int epochCount,  List<String> formats,  ResponseImportStats? lastImport,  int temporaryStationCount,  int temporaryChannelCount,  int temporaryEpochCount,  ResponseImportStats? temporaryLastImport)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResponseInventorySummary() when $default != null:
return $default(_that.dbPath,_that.stationCount,_that.channelCount,_that.epochCount,_that.formats,_that.lastImport,_that.temporaryStationCount,_that.temporaryChannelCount,_that.temporaryEpochCount,_that.temporaryLastImport);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String dbPath,  int stationCount,  int channelCount,  int epochCount,  List<String> formats,  ResponseImportStats? lastImport,  int temporaryStationCount,  int temporaryChannelCount,  int temporaryEpochCount,  ResponseImportStats? temporaryLastImport)  $default,) {final _that = this;
switch (_that) {
case _ResponseInventorySummary():
return $default(_that.dbPath,_that.stationCount,_that.channelCount,_that.epochCount,_that.formats,_that.lastImport,_that.temporaryStationCount,_that.temporaryChannelCount,_that.temporaryEpochCount,_that.temporaryLastImport);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String dbPath,  int stationCount,  int channelCount,  int epochCount,  List<String> formats,  ResponseImportStats? lastImport,  int temporaryStationCount,  int temporaryChannelCount,  int temporaryEpochCount,  ResponseImportStats? temporaryLastImport)?  $default,) {final _that = this;
switch (_that) {
case _ResponseInventorySummary() when $default != null:
return $default(_that.dbPath,_that.stationCount,_that.channelCount,_that.epochCount,_that.formats,_that.lastImport,_that.temporaryStationCount,_that.temporaryChannelCount,_that.temporaryEpochCount,_that.temporaryLastImport);case _:
  return null;

}
}

}

/// @nodoc


class _ResponseInventorySummary implements ResponseInventorySummary {
  const _ResponseInventorySummary({this.dbPath = '', this.stationCount = 0, this.channelCount = 0, this.epochCount = 0, this.formats = const <String>[], this.lastImport, this.temporaryStationCount = 0, this.temporaryChannelCount = 0, this.temporaryEpochCount = 0, this.temporaryLastImport});
  

@override@JsonKey() final  String dbPath;
@override@JsonKey() final  int stationCount;
@override@JsonKey() final  int channelCount;
@override@JsonKey() final  int epochCount;
@override@JsonKey() final  List<String> formats;
@override final  ResponseImportStats? lastImport;
@override@JsonKey() final  int temporaryStationCount;
@override@JsonKey() final  int temporaryChannelCount;
@override@JsonKey() final  int temporaryEpochCount;
@override final  ResponseImportStats? temporaryLastImport;

/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponseInventorySummaryCopyWith<_ResponseInventorySummary> get copyWith => __$ResponseInventorySummaryCopyWithImpl<_ResponseInventorySummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResponseInventorySummary&&(identical(other.dbPath, dbPath) || other.dbPath == dbPath)&&(identical(other.stationCount, stationCount) || other.stationCount == stationCount)&&(identical(other.channelCount, channelCount) || other.channelCount == channelCount)&&(identical(other.epochCount, epochCount) || other.epochCount == epochCount)&&const DeepCollectionEquality().equals(other.formats, formats)&&(identical(other.lastImport, lastImport) || other.lastImport == lastImport)&&(identical(other.temporaryStationCount, temporaryStationCount) || other.temporaryStationCount == temporaryStationCount)&&(identical(other.temporaryChannelCount, temporaryChannelCount) || other.temporaryChannelCount == temporaryChannelCount)&&(identical(other.temporaryEpochCount, temporaryEpochCount) || other.temporaryEpochCount == temporaryEpochCount)&&(identical(other.temporaryLastImport, temporaryLastImport) || other.temporaryLastImport == temporaryLastImport));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dbPath,stationCount,channelCount,epochCount,const DeepCollectionEquality().hash(formats),lastImport,temporaryStationCount,temporaryChannelCount,temporaryEpochCount,temporaryLastImport);
}

@override
String toString() {
    return 'ResponseInventorySummary(dbPath: $dbPath, stationCount: $stationCount, channelCount: $channelCount, epochCount: $epochCount, formats: $formats, lastImport: $lastImport, temporaryStationCount: $temporaryStationCount, temporaryChannelCount: $temporaryChannelCount, temporaryEpochCount: $temporaryEpochCount, temporaryLastImport: $temporaryLastImport)';
}


}

/// @nodoc
abstract mixin class _$ResponseInventorySummaryCopyWith<$Res> implements $ResponseInventorySummaryCopyWith<$Res> {
  factory _$ResponseInventorySummaryCopyWith(_ResponseInventorySummary value, $Res Function(_ResponseInventorySummary) _then) = __$ResponseInventorySummaryCopyWithImpl;
@override @useResult
$Res call({
 String dbPath, int stationCount, int channelCount, int epochCount, List<String> formats, ResponseImportStats? lastImport, int temporaryStationCount, int temporaryChannelCount, int temporaryEpochCount, ResponseImportStats? temporaryLastImport
});


@override $ResponseImportStatsCopyWith<$Res>? get lastImport;@override $ResponseImportStatsCopyWith<$Res>? get temporaryLastImport;

}
/// @nodoc
class __$ResponseInventorySummaryCopyWithImpl<$Res>
    implements _$ResponseInventorySummaryCopyWith<$Res> {
  __$ResponseInventorySummaryCopyWithImpl(this._self, this._then);

  final _ResponseInventorySummary _self;
  final $Res Function(_ResponseInventorySummary) _then;

/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dbPath = null,Object? stationCount = null,Object? channelCount = null,Object? epochCount = null,Object? formats = null,Object? lastImport = freezed,Object? temporaryStationCount = null,Object? temporaryChannelCount = null,Object? temporaryEpochCount = null,Object? temporaryLastImport = freezed,}) {
  return _then(_ResponseInventorySummary(
dbPath: null == dbPath ? _self.dbPath : dbPath // ignore: cast_nullable_to_non_nullable
as String,stationCount: null == stationCount ? _self.stationCount : stationCount // ignore: cast_nullable_to_non_nullable
as int,channelCount: null == channelCount ? _self.channelCount : channelCount // ignore: cast_nullable_to_non_nullable
as int,epochCount: null == epochCount ? _self.epochCount : epochCount // ignore: cast_nullable_to_non_nullable
as int,formats: null == formats ? _self.formats : formats // ignore: cast_nullable_to_non_nullable
as List<String>,lastImport: freezed == lastImport ? _self.lastImport : lastImport // ignore: cast_nullable_to_non_nullable
as ResponseImportStats?,temporaryStationCount: null == temporaryStationCount ? _self.temporaryStationCount : temporaryStationCount // ignore: cast_nullable_to_non_nullable
as int,temporaryChannelCount: null == temporaryChannelCount ? _self.temporaryChannelCount : temporaryChannelCount // ignore: cast_nullable_to_non_nullable
as int,temporaryEpochCount: null == temporaryEpochCount ? _self.temporaryEpochCount : temporaryEpochCount // ignore: cast_nullable_to_non_nullable
as int,temporaryLastImport: freezed == temporaryLastImport ? _self.temporaryLastImport : temporaryLastImport // ignore: cast_nullable_to_non_nullable
as ResponseImportStats?,
  ));
}

/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseImportStatsCopyWith<$Res>? get lastImport {
    if (_self.lastImport == null) {
    return null;
  }

  return $ResponseImportStatsCopyWith<$Res>(_self.lastImport!, (value) {
    return _then(_self.copyWith(lastImport: value));
  });
}/// Create a copy of ResponseInventorySummary
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseImportStatsCopyWith<$Res>? get temporaryLastImport {
    if (_self.temporaryLastImport == null) {
    return null;
  }

  return $ResponseImportStatsCopyWith<$Res>(_self.temporaryLastImport!, (value) {
    return _then(_self.copyWith(temporaryLastImport: value));
  });
}
}

/// @nodoc
mixin _$DroppedPaths {

 List<String> get responses; List<String> get others;
/// Create a copy of DroppedPaths
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DroppedPathsCopyWith<DroppedPaths> get copyWith => _$DroppedPathsCopyWithImpl<DroppedPaths>(this as DroppedPaths, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DroppedPaths;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DroppedPaths&&const DeepCollectionEquality().equals(other.responses, _this.responses)&&const DeepCollectionEquality().equals(other.others, _this.others));
}


@override
int get hashCode {
  final _this = this as DroppedPaths;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.responses),const DeepCollectionEquality().hash(_this.others));
}

@override
String toString() {
  final _this = this as DroppedPaths;
  return 'DroppedPaths(responses: ${_this.responses}, others: ${_this.others})';
}


}

/// @nodoc
abstract mixin class $DroppedPathsCopyWith<$Res>  {
  factory $DroppedPathsCopyWith(DroppedPaths value, $Res Function(DroppedPaths) _then) = _$DroppedPathsCopyWithImpl;
@useResult
$Res call({
 List<String> responses, List<String> others
});




}
/// @nodoc
class _$DroppedPathsCopyWithImpl<$Res>
    implements $DroppedPathsCopyWith<$Res> {
  _$DroppedPathsCopyWithImpl(this._self, this._then);

  final DroppedPaths _self;
  final $Res Function(DroppedPaths) _then;

/// Create a copy of DroppedPaths
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? responses = null,Object? others = null,}) {
  return _then(DroppedPaths(
responses: null == responses ? _self.responses : responses // ignore: cast_nullable_to_non_nullable
as List<String>,others: null == others ? _self.others : others // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [DroppedPaths].
extension DroppedPathsPatterns on DroppedPaths {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DroppedPaths value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DroppedPaths() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DroppedPaths value)  $default,){
final _that = this;
switch (_that) {
case _DroppedPaths():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DroppedPaths value)?  $default,){
final _that = this;
switch (_that) {
case _DroppedPaths() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> responses,  List<String> others)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DroppedPaths() when $default != null:
return $default(_that.responses,_that.others);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> responses,  List<String> others)  $default,) {final _that = this;
switch (_that) {
case _DroppedPaths():
return $default(_that.responses,_that.others);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> responses,  List<String> others)?  $default,) {final _that = this;
switch (_that) {
case _DroppedPaths() when $default != null:
return $default(_that.responses,_that.others);case _:
  return null;

}
}

}

/// @nodoc


class _DroppedPaths implements DroppedPaths {
  const _DroppedPaths({required this.responses, required this.others});
  

@override final  List<String> responses;
@override final  List<String> others;

/// Create a copy of DroppedPaths
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DroppedPathsCopyWith<_DroppedPaths> get copyWith => __$DroppedPathsCopyWithImpl<_DroppedPaths>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DroppedPaths&&const DeepCollectionEquality().equals(other.responses, responses)&&const DeepCollectionEquality().equals(other.others, others));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(responses),const DeepCollectionEquality().hash(others));
}

@override
String toString() {
    return 'DroppedPaths(responses: $responses, others: $others)';
}


}

/// @nodoc
abstract mixin class _$DroppedPathsCopyWith<$Res> implements $DroppedPathsCopyWith<$Res> {
  factory _$DroppedPathsCopyWith(_DroppedPaths value, $Res Function(_DroppedPaths) _then) = __$DroppedPathsCopyWithImpl;
@override @useResult
$Res call({
 List<String> responses, List<String> others
});




}
/// @nodoc
class __$DroppedPathsCopyWithImpl<$Res>
    implements _$DroppedPathsCopyWith<$Res> {
  __$DroppedPathsCopyWithImpl(this._self, this._then);

  final _DroppedPaths _self;
  final $Res Function(_DroppedPaths) _then;

/// Create a copy of DroppedPaths
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? responses = null,Object? others = null,}) {
  return _then(_DroppedPaths(
responses: null == responses ? _self.responses : responses // ignore: cast_nullable_to_non_nullable
as List<String>,others: null == others ? _self.others : others // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$ResponseEpochEntry {

 String get net; String get sta; String get loc; String get cha; int get startMs; double get start; double? get end; String get format; String get sourceFile; int get stageCount; double? get sensitivity; String get inputUnits; bool get temporary;
/// Create a copy of ResponseEpochEntry
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseEpochEntryCopyWith<ResponseEpochEntry> get copyWith => _$ResponseEpochEntryCopyWithImpl<ResponseEpochEntry>(this as ResponseEpochEntry, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResponseEpochEntry;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponseEpochEntry&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.sta, _this.sta) || other.sta == _this.sta)&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&(identical(other.cha, _this.cha) || other.cha == _this.cha)&&(identical(other.startMs, _this.startMs) || other.startMs == _this.startMs)&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.sourceFile, _this.sourceFile) || other.sourceFile == _this.sourceFile)&&(identical(other.stageCount, _this.stageCount) || other.stageCount == _this.stageCount)&&(identical(other.sensitivity, _this.sensitivity) || other.sensitivity == _this.sensitivity)&&(identical(other.inputUnits, _this.inputUnits) || other.inputUnits == _this.inputUnits)&&(identical(other.temporary, _this.temporary) || other.temporary == _this.temporary));
}


@override
int get hashCode {
  final _this = this as ResponseEpochEntry;
  return Object.hash(runtimeType,_this.net,_this.sta,_this.loc,_this.cha,_this.startMs,_this.start,_this.end,_this.format,_this.sourceFile,_this.stageCount,_this.sensitivity,_this.inputUnits,_this.temporary);
}

@override
String toString() {
  final _this = this as ResponseEpochEntry;
  return 'ResponseEpochEntry(net: ${_this.net}, sta: ${_this.sta}, loc: ${_this.loc}, cha: ${_this.cha}, startMs: ${_this.startMs}, start: ${_this.start}, end: ${_this.end}, format: ${_this.format}, sourceFile: ${_this.sourceFile}, stageCount: ${_this.stageCount}, sensitivity: ${_this.sensitivity}, inputUnits: ${_this.inputUnits}, temporary: ${_this.temporary})';
}


}

/// @nodoc
abstract mixin class $ResponseEpochEntryCopyWith<$Res>  {
  factory $ResponseEpochEntryCopyWith(ResponseEpochEntry value, $Res Function(ResponseEpochEntry) _then) = _$ResponseEpochEntryCopyWithImpl;
@useResult
$Res call({
 String net, String sta, String loc, String cha, int startMs, double start, double? end, String format, String sourceFile, int stageCount, double? sensitivity, String inputUnits, bool temporary
});




}
/// @nodoc
class _$ResponseEpochEntryCopyWithImpl<$Res>
    implements $ResponseEpochEntryCopyWith<$Res> {
  _$ResponseEpochEntryCopyWithImpl(this._self, this._then);

  final ResponseEpochEntry _self;
  final $Res Function(ResponseEpochEntry) _then;

/// Create a copy of ResponseEpochEntry
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? net = null,Object? sta = null,Object? loc = null,Object? cha = null,Object? startMs = null,Object? start = null,Object? end = freezed,Object? format = null,Object? sourceFile = null,Object? stageCount = null,Object? sensitivity = freezed,Object? inputUnits = null,Object? temporary = null,}) {
  return _then(ResponseEpochEntry(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,startMs: null == startMs ? _self.startMs : startMs // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,stageCount: null == stageCount ? _self.stageCount : stageCount // ignore: cast_nullable_to_non_nullable
as int,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,inputUnits: null == inputUnits ? _self.inputUnits : inputUnits // ignore: cast_nullable_to_non_nullable
as String,temporary: null == temporary ? _self.temporary : temporary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ResponseEpochEntry].
extension ResponseEpochEntryPatterns on ResponseEpochEntry {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResponseEpochEntry value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResponseEpochEntry() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResponseEpochEntry value)  $default,){
final _that = this;
switch (_that) {
case _ResponseEpochEntry():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResponseEpochEntry value)?  $default,){
final _that = this;
switch (_that) {
case _ResponseEpochEntry() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String net,  String sta,  String loc,  String cha,  int startMs,  double start,  double? end,  String format,  String sourceFile,  int stageCount,  double? sensitivity,  String inputUnits,  bool temporary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResponseEpochEntry() when $default != null:
return $default(_that.net,_that.sta,_that.loc,_that.cha,_that.startMs,_that.start,_that.end,_that.format,_that.sourceFile,_that.stageCount,_that.sensitivity,_that.inputUnits,_that.temporary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String net,  String sta,  String loc,  String cha,  int startMs,  double start,  double? end,  String format,  String sourceFile,  int stageCount,  double? sensitivity,  String inputUnits,  bool temporary)  $default,) {final _that = this;
switch (_that) {
case _ResponseEpochEntry():
return $default(_that.net,_that.sta,_that.loc,_that.cha,_that.startMs,_that.start,_that.end,_that.format,_that.sourceFile,_that.stageCount,_that.sensitivity,_that.inputUnits,_that.temporary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String net,  String sta,  String loc,  String cha,  int startMs,  double start,  double? end,  String format,  String sourceFile,  int stageCount,  double? sensitivity,  String inputUnits,  bool temporary)?  $default,) {final _that = this;
switch (_that) {
case _ResponseEpochEntry() when $default != null:
return $default(_that.net,_that.sta,_that.loc,_that.cha,_that.startMs,_that.start,_that.end,_that.format,_that.sourceFile,_that.stageCount,_that.sensitivity,_that.inputUnits,_that.temporary);case _:
  return null;

}
}

}

/// @nodoc


class _ResponseEpochEntry implements ResponseEpochEntry {
  const _ResponseEpochEntry({required this.net, required this.sta, required this.loc, required this.cha, required this.startMs, required this.start, required this.end, required this.format, required this.sourceFile, required this.stageCount, required this.sensitivity, required this.inputUnits, required this.temporary});
  

@override final  String net;
@override final  String sta;
@override final  String loc;
@override final  String cha;
@override final  int startMs;
@override final  double start;
@override final  double? end;
@override final  String format;
@override final  String sourceFile;
@override final  int stageCount;
@override final  double? sensitivity;
@override final  String inputUnits;
@override final  bool temporary;

/// Create a copy of ResponseEpochEntry
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponseEpochEntryCopyWith<_ResponseEpochEntry> get copyWith => __$ResponseEpochEntryCopyWithImpl<_ResponseEpochEntry>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResponseEpochEntry&&(identical(other.net, net) || other.net == net)&&(identical(other.sta, sta) || other.sta == sta)&&(identical(other.loc, loc) || other.loc == loc)&&(identical(other.cha, cha) || other.cha == cha)&&(identical(other.startMs, startMs) || other.startMs == startMs)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.format, format) || other.format == format)&&(identical(other.sourceFile, sourceFile) || other.sourceFile == sourceFile)&&(identical(other.stageCount, stageCount) || other.stageCount == stageCount)&&(identical(other.sensitivity, sensitivity) || other.sensitivity == sensitivity)&&(identical(other.inputUnits, inputUnits) || other.inputUnits == inputUnits)&&(identical(other.temporary, temporary) || other.temporary == temporary));
}


@override
int get hashCode {
    return Object.hash(runtimeType,net,sta,loc,cha,startMs,start,end,format,sourceFile,stageCount,sensitivity,inputUnits,temporary);
}

@override
String toString() {
    return 'ResponseEpochEntry(net: $net, sta: $sta, loc: $loc, cha: $cha, startMs: $startMs, start: $start, end: $end, format: $format, sourceFile: $sourceFile, stageCount: $stageCount, sensitivity: $sensitivity, inputUnits: $inputUnits, temporary: $temporary)';
}


}

/// @nodoc
abstract mixin class _$ResponseEpochEntryCopyWith<$Res> implements $ResponseEpochEntryCopyWith<$Res> {
  factory _$ResponseEpochEntryCopyWith(_ResponseEpochEntry value, $Res Function(_ResponseEpochEntry) _then) = __$ResponseEpochEntryCopyWithImpl;
@override @useResult
$Res call({
 String net, String sta, String loc, String cha, int startMs, double start, double? end, String format, String sourceFile, int stageCount, double? sensitivity, String inputUnits, bool temporary
});




}
/// @nodoc
class __$ResponseEpochEntryCopyWithImpl<$Res>
    implements _$ResponseEpochEntryCopyWith<$Res> {
  __$ResponseEpochEntryCopyWithImpl(this._self, this._then);

  final _ResponseEpochEntry _self;
  final $Res Function(_ResponseEpochEntry) _then;

/// Create a copy of ResponseEpochEntry
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? net = null,Object? sta = null,Object? loc = null,Object? cha = null,Object? startMs = null,Object? start = null,Object? end = freezed,Object? format = null,Object? sourceFile = null,Object? stageCount = null,Object? sensitivity = freezed,Object? inputUnits = null,Object? temporary = null,}) {
  return _then(_ResponseEpochEntry(
net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,cha: null == cha ? _self.cha : cha // ignore: cast_nullable_to_non_nullable
as String,startMs: null == startMs ? _self.startMs : startMs // ignore: cast_nullable_to_non_nullable
as int,start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,stageCount: null == stageCount ? _self.stageCount : stageCount // ignore: cast_nullable_to_non_nullable
as int,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,inputUnits: null == inputUnits ? _self.inputUnits : inputUnits // ignore: cast_nullable_to_non_nullable
as String,temporary: null == temporary ? _self.temporary : temporary // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$ResponseEpochSpan {

 double get start; double? get end; String get sourceFile; String get format;
/// Create a copy of ResponseEpochSpan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseEpochSpanCopyWith<ResponseEpochSpan> get copyWith => _$ResponseEpochSpanCopyWithImpl<ResponseEpochSpan>(this as ResponseEpochSpan, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResponseEpochSpan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponseEpochSpan&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.sourceFile, _this.sourceFile) || other.sourceFile == _this.sourceFile)&&(identical(other.format, _this.format) || other.format == _this.format));
}


@override
int get hashCode {
  final _this = this as ResponseEpochSpan;
  return Object.hash(runtimeType,_this.start,_this.end,_this.sourceFile,_this.format);
}

@override
String toString() {
  final _this = this as ResponseEpochSpan;
  return 'ResponseEpochSpan(start: ${_this.start}, end: ${_this.end}, sourceFile: ${_this.sourceFile}, format: ${_this.format})';
}


}

/// @nodoc
abstract mixin class $ResponseEpochSpanCopyWith<$Res>  {
  factory $ResponseEpochSpanCopyWith(ResponseEpochSpan value, $Res Function(ResponseEpochSpan) _then) = _$ResponseEpochSpanCopyWithImpl;
@useResult
$Res call({
 double start, double? end, String sourceFile, String format
});




}
/// @nodoc
class _$ResponseEpochSpanCopyWithImpl<$Res>
    implements $ResponseEpochSpanCopyWith<$Res> {
  _$ResponseEpochSpanCopyWithImpl(this._self, this._then);

  final ResponseEpochSpan _self;
  final $Res Function(ResponseEpochSpan) _then;

/// Create a copy of ResponseEpochSpan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = freezed,Object? sourceFile = null,Object? format = null,}) {
  return _then(ResponseEpochSpan(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResponseEpochSpan].
extension ResponseEpochSpanPatterns on ResponseEpochSpan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResponseEpochSpan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResponseEpochSpan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResponseEpochSpan value)  $default,){
final _that = this;
switch (_that) {
case _ResponseEpochSpan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResponseEpochSpan value)?  $default,){
final _that = this;
switch (_that) {
case _ResponseEpochSpan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double start,  double? end,  String sourceFile,  String format)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResponseEpochSpan() when $default != null:
return $default(_that.start,_that.end,_that.sourceFile,_that.format);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double start,  double? end,  String sourceFile,  String format)  $default,) {final _that = this;
switch (_that) {
case _ResponseEpochSpan():
return $default(_that.start,_that.end,_that.sourceFile,_that.format);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double start,  double? end,  String sourceFile,  String format)?  $default,) {final _that = this;
switch (_that) {
case _ResponseEpochSpan() when $default != null:
return $default(_that.start,_that.end,_that.sourceFile,_that.format);case _:
  return null;

}
}

}

/// @nodoc


class _ResponseEpochSpan implements ResponseEpochSpan {
  const _ResponseEpochSpan({required this.start, required this.end, required this.sourceFile, required this.format});
  

@override final  double start;
@override final  double? end;
@override final  String sourceFile;
@override final  String format;

/// Create a copy of ResponseEpochSpan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponseEpochSpanCopyWith<_ResponseEpochSpan> get copyWith => __$ResponseEpochSpanCopyWithImpl<_ResponseEpochSpan>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResponseEpochSpan&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.sourceFile, sourceFile) || other.sourceFile == sourceFile)&&(identical(other.format, format) || other.format == format));
}


@override
int get hashCode {
    return Object.hash(runtimeType,start,end,sourceFile,format);
}

@override
String toString() {
    return 'ResponseEpochSpan(start: $start, end: $end, sourceFile: $sourceFile, format: $format)';
}


}

/// @nodoc
abstract mixin class _$ResponseEpochSpanCopyWith<$Res> implements $ResponseEpochSpanCopyWith<$Res> {
  factory _$ResponseEpochSpanCopyWith(_ResponseEpochSpan value, $Res Function(_ResponseEpochSpan) _then) = __$ResponseEpochSpanCopyWithImpl;
@override @useResult
$Res call({
 double start, double? end, String sourceFile, String format
});




}
/// @nodoc
class __$ResponseEpochSpanCopyWithImpl<$Res>
    implements _$ResponseEpochSpanCopyWith<$Res> {
  __$ResponseEpochSpanCopyWithImpl(this._self, this._then);

  final _ResponseEpochSpan _self;
  final $Res Function(_ResponseEpochSpan) _then;

/// Create a copy of ResponseEpochSpan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = freezed,Object? sourceFile = null,Object? format = null,}) {
  return _then(_ResponseEpochSpan(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as double,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
