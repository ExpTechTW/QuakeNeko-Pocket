// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ComponentCalibrationInfo {

 String get axis; String get nslc; CalibrationStatus get status; bool get calibrated; String get sourceFile; String get format; String get inputUnits; double? get sensitivity; int get stageCount; double? get epochStart; double? get epochEnd; List<double> get preFilt; double get waterLevelDb; List<ResponseEpochSpan> get availableEpochs; String get note; bool get temporaryResponse;
/// Create a copy of ComponentCalibrationInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComponentCalibrationInfoCopyWith<ComponentCalibrationInfo> get copyWith => _$ComponentCalibrationInfoCopyWithImpl<ComponentCalibrationInfo>(this as ComponentCalibrationInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComponentCalibrationInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComponentCalibrationInfo&&(identical(other.axis, _this.axis) || other.axis == _this.axis)&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.calibrated, _this.calibrated) || other.calibrated == _this.calibrated)&&(identical(other.sourceFile, _this.sourceFile) || other.sourceFile == _this.sourceFile)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.inputUnits, _this.inputUnits) || other.inputUnits == _this.inputUnits)&&(identical(other.sensitivity, _this.sensitivity) || other.sensitivity == _this.sensitivity)&&(identical(other.stageCount, _this.stageCount) || other.stageCount == _this.stageCount)&&(identical(other.epochStart, _this.epochStart) || other.epochStart == _this.epochStart)&&(identical(other.epochEnd, _this.epochEnd) || other.epochEnd == _this.epochEnd)&&const DeepCollectionEquality().equals(other.preFilt, _this.preFilt)&&(identical(other.waterLevelDb, _this.waterLevelDb) || other.waterLevelDb == _this.waterLevelDb)&&const DeepCollectionEquality().equals(other.availableEpochs, _this.availableEpochs)&&(identical(other.note, _this.note) || other.note == _this.note)&&(identical(other.temporaryResponse, _this.temporaryResponse) || other.temporaryResponse == _this.temporaryResponse));
}


@override
int get hashCode {
  final _this = this as ComponentCalibrationInfo;
  return Object.hash(runtimeType,_this.axis,_this.nslc,_this.status,_this.calibrated,_this.sourceFile,_this.format,_this.inputUnits,_this.sensitivity,_this.stageCount,_this.epochStart,_this.epochEnd,const DeepCollectionEquality().hash(_this.preFilt),_this.waterLevelDb,const DeepCollectionEquality().hash(_this.availableEpochs),_this.note,_this.temporaryResponse);
}

@override
String toString() {
  final _this = this as ComponentCalibrationInfo;
  return 'ComponentCalibrationInfo(axis: ${_this.axis}, nslc: ${_this.nslc}, status: ${_this.status}, calibrated: ${_this.calibrated}, sourceFile: ${_this.sourceFile}, format: ${_this.format}, inputUnits: ${_this.inputUnits}, sensitivity: ${_this.sensitivity}, stageCount: ${_this.stageCount}, epochStart: ${_this.epochStart}, epochEnd: ${_this.epochEnd}, preFilt: ${_this.preFilt}, waterLevelDb: ${_this.waterLevelDb}, availableEpochs: ${_this.availableEpochs}, note: ${_this.note}, temporaryResponse: ${_this.temporaryResponse})';
}


}

/// @nodoc
abstract mixin class $ComponentCalibrationInfoCopyWith<$Res>  {
  factory $ComponentCalibrationInfoCopyWith(ComponentCalibrationInfo value, $Res Function(ComponentCalibrationInfo) _then) = _$ComponentCalibrationInfoCopyWithImpl;
@useResult
$Res call({
 String axis, String nslc, CalibrationStatus status, bool calibrated, String sourceFile, String format, String inputUnits, double? sensitivity, int stageCount, double? epochStart, double? epochEnd, List<double> preFilt, double waterLevelDb, List<ResponseEpochSpan> availableEpochs, String note, bool temporaryResponse
});




}
/// @nodoc
class _$ComponentCalibrationInfoCopyWithImpl<$Res>
    implements $ComponentCalibrationInfoCopyWith<$Res> {
  _$ComponentCalibrationInfoCopyWithImpl(this._self, this._then);

  final ComponentCalibrationInfo _self;
  final $Res Function(ComponentCalibrationInfo) _then;

/// Create a copy of ComponentCalibrationInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? axis = null,Object? nslc = null,Object? status = null,Object? calibrated = null,Object? sourceFile = null,Object? format = null,Object? inputUnits = null,Object? sensitivity = freezed,Object? stageCount = null,Object? epochStart = freezed,Object? epochEnd = freezed,Object? preFilt = null,Object? waterLevelDb = null,Object? availableEpochs = null,Object? note = null,Object? temporaryResponse = null,}) {
  return _then(ComponentCalibrationInfo(
axis: null == axis ? _self.axis : axis // ignore: cast_nullable_to_non_nullable
as String,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CalibrationStatus,calibrated: null == calibrated ? _self.calibrated : calibrated // ignore: cast_nullable_to_non_nullable
as bool,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,inputUnits: null == inputUnits ? _self.inputUnits : inputUnits // ignore: cast_nullable_to_non_nullable
as String,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,stageCount: null == stageCount ? _self.stageCount : stageCount // ignore: cast_nullable_to_non_nullable
as int,epochStart: freezed == epochStart ? _self.epochStart : epochStart // ignore: cast_nullable_to_non_nullable
as double?,epochEnd: freezed == epochEnd ? _self.epochEnd : epochEnd // ignore: cast_nullable_to_non_nullable
as double?,preFilt: null == preFilt ? _self.preFilt : preFilt // ignore: cast_nullable_to_non_nullable
as List<double>,waterLevelDb: null == waterLevelDb ? _self.waterLevelDb : waterLevelDb // ignore: cast_nullable_to_non_nullable
as double,availableEpochs: null == availableEpochs ? _self.availableEpochs : availableEpochs // ignore: cast_nullable_to_non_nullable
as List<ResponseEpochSpan>,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,temporaryResponse: null == temporaryResponse ? _self.temporaryResponse : temporaryResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ComponentCalibrationInfo].
extension ComponentCalibrationInfoPatterns on ComponentCalibrationInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComponentCalibrationInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComponentCalibrationInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComponentCalibrationInfo value)  $default,){
final _that = this;
switch (_that) {
case _ComponentCalibrationInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComponentCalibrationInfo value)?  $default,){
final _that = this;
switch (_that) {
case _ComponentCalibrationInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String axis,  String nslc,  CalibrationStatus status,  bool calibrated,  String sourceFile,  String format,  String inputUnits,  double? sensitivity,  int stageCount,  double? epochStart,  double? epochEnd,  List<double> preFilt,  double waterLevelDb,  List<ResponseEpochSpan> availableEpochs,  String note,  bool temporaryResponse)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComponentCalibrationInfo() when $default != null:
return $default(_that.axis,_that.nslc,_that.status,_that.calibrated,_that.sourceFile,_that.format,_that.inputUnits,_that.sensitivity,_that.stageCount,_that.epochStart,_that.epochEnd,_that.preFilt,_that.waterLevelDb,_that.availableEpochs,_that.note,_that.temporaryResponse);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String axis,  String nslc,  CalibrationStatus status,  bool calibrated,  String sourceFile,  String format,  String inputUnits,  double? sensitivity,  int stageCount,  double? epochStart,  double? epochEnd,  List<double> preFilt,  double waterLevelDb,  List<ResponseEpochSpan> availableEpochs,  String note,  bool temporaryResponse)  $default,) {final _that = this;
switch (_that) {
case _ComponentCalibrationInfo():
return $default(_that.axis,_that.nslc,_that.status,_that.calibrated,_that.sourceFile,_that.format,_that.inputUnits,_that.sensitivity,_that.stageCount,_that.epochStart,_that.epochEnd,_that.preFilt,_that.waterLevelDb,_that.availableEpochs,_that.note,_that.temporaryResponse);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String axis,  String nslc,  CalibrationStatus status,  bool calibrated,  String sourceFile,  String format,  String inputUnits,  double? sensitivity,  int stageCount,  double? epochStart,  double? epochEnd,  List<double> preFilt,  double waterLevelDb,  List<ResponseEpochSpan> availableEpochs,  String note,  bool temporaryResponse)?  $default,) {final _that = this;
switch (_that) {
case _ComponentCalibrationInfo() when $default != null:
return $default(_that.axis,_that.nslc,_that.status,_that.calibrated,_that.sourceFile,_that.format,_that.inputUnits,_that.sensitivity,_that.stageCount,_that.epochStart,_that.epochEnd,_that.preFilt,_that.waterLevelDb,_that.availableEpochs,_that.note,_that.temporaryResponse);case _:
  return null;

}
}

}

/// @nodoc


class _ComponentCalibrationInfo implements ComponentCalibrationInfo {
  const _ComponentCalibrationInfo({required this.axis, required this.nslc, required this.status, required this.calibrated, required this.sourceFile, required this.format, required this.inputUnits, required this.sensitivity, required this.stageCount, required this.epochStart, required this.epochEnd, required this.preFilt, required this.waterLevelDb, required this.availableEpochs, required this.note, required this.temporaryResponse});
  

@override final  String axis;
@override final  String nslc;
@override final  CalibrationStatus status;
@override final  bool calibrated;
@override final  String sourceFile;
@override final  String format;
@override final  String inputUnits;
@override final  double? sensitivity;
@override final  int stageCount;
@override final  double? epochStart;
@override final  double? epochEnd;
@override final  List<double> preFilt;
@override final  double waterLevelDb;
@override final  List<ResponseEpochSpan> availableEpochs;
@override final  String note;
@override final  bool temporaryResponse;

/// Create a copy of ComponentCalibrationInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComponentCalibrationInfoCopyWith<_ComponentCalibrationInfo> get copyWith => __$ComponentCalibrationInfoCopyWithImpl<_ComponentCalibrationInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComponentCalibrationInfo&&(identical(other.axis, axis) || other.axis == axis)&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.status, status) || other.status == status)&&(identical(other.calibrated, calibrated) || other.calibrated == calibrated)&&(identical(other.sourceFile, sourceFile) || other.sourceFile == sourceFile)&&(identical(other.format, format) || other.format == format)&&(identical(other.inputUnits, inputUnits) || other.inputUnits == inputUnits)&&(identical(other.sensitivity, sensitivity) || other.sensitivity == sensitivity)&&(identical(other.stageCount, stageCount) || other.stageCount == stageCount)&&(identical(other.epochStart, epochStart) || other.epochStart == epochStart)&&(identical(other.epochEnd, epochEnd) || other.epochEnd == epochEnd)&&const DeepCollectionEquality().equals(other.preFilt, preFilt)&&(identical(other.waterLevelDb, waterLevelDb) || other.waterLevelDb == waterLevelDb)&&const DeepCollectionEquality().equals(other.availableEpochs, availableEpochs)&&(identical(other.note, note) || other.note == note)&&(identical(other.temporaryResponse, temporaryResponse) || other.temporaryResponse == temporaryResponse));
}


@override
int get hashCode {
    return Object.hash(runtimeType,axis,nslc,status,calibrated,sourceFile,format,inputUnits,sensitivity,stageCount,epochStart,epochEnd,const DeepCollectionEquality().hash(preFilt),waterLevelDb,const DeepCollectionEquality().hash(availableEpochs),note,temporaryResponse);
}

@override
String toString() {
    return 'ComponentCalibrationInfo(axis: $axis, nslc: $nslc, status: $status, calibrated: $calibrated, sourceFile: $sourceFile, format: $format, inputUnits: $inputUnits, sensitivity: $sensitivity, stageCount: $stageCount, epochStart: $epochStart, epochEnd: $epochEnd, preFilt: $preFilt, waterLevelDb: $waterLevelDb, availableEpochs: $availableEpochs, note: $note, temporaryResponse: $temporaryResponse)';
}


}

/// @nodoc
abstract mixin class _$ComponentCalibrationInfoCopyWith<$Res> implements $ComponentCalibrationInfoCopyWith<$Res> {
  factory _$ComponentCalibrationInfoCopyWith(_ComponentCalibrationInfo value, $Res Function(_ComponentCalibrationInfo) _then) = __$ComponentCalibrationInfoCopyWithImpl;
@override @useResult
$Res call({
 String axis, String nslc, CalibrationStatus status, bool calibrated, String sourceFile, String format, String inputUnits, double? sensitivity, int stageCount, double? epochStart, double? epochEnd, List<double> preFilt, double waterLevelDb, List<ResponseEpochSpan> availableEpochs, String note, bool temporaryResponse
});




}
/// @nodoc
class __$ComponentCalibrationInfoCopyWithImpl<$Res>
    implements _$ComponentCalibrationInfoCopyWith<$Res> {
  __$ComponentCalibrationInfoCopyWithImpl(this._self, this._then);

  final _ComponentCalibrationInfo _self;
  final $Res Function(_ComponentCalibrationInfo) _then;

/// Create a copy of ComponentCalibrationInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? axis = null,Object? nslc = null,Object? status = null,Object? calibrated = null,Object? sourceFile = null,Object? format = null,Object? inputUnits = null,Object? sensitivity = freezed,Object? stageCount = null,Object? epochStart = freezed,Object? epochEnd = freezed,Object? preFilt = null,Object? waterLevelDb = null,Object? availableEpochs = null,Object? note = null,Object? temporaryResponse = null,}) {
  return _then(_ComponentCalibrationInfo(
axis: null == axis ? _self.axis : axis // ignore: cast_nullable_to_non_nullable
as String,nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as CalibrationStatus,calibrated: null == calibrated ? _self.calibrated : calibrated // ignore: cast_nullable_to_non_nullable
as bool,sourceFile: null == sourceFile ? _self.sourceFile : sourceFile // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,inputUnits: null == inputUnits ? _self.inputUnits : inputUnits // ignore: cast_nullable_to_non_nullable
as String,sensitivity: freezed == sensitivity ? _self.sensitivity : sensitivity // ignore: cast_nullable_to_non_nullable
as double?,stageCount: null == stageCount ? _self.stageCount : stageCount // ignore: cast_nullable_to_non_nullable
as int,epochStart: freezed == epochStart ? _self.epochStart : epochStart // ignore: cast_nullable_to_non_nullable
as double?,epochEnd: freezed == epochEnd ? _self.epochEnd : epochEnd // ignore: cast_nullable_to_non_nullable
as double?,preFilt: null == preFilt ? _self.preFilt : preFilt // ignore: cast_nullable_to_non_nullable
as List<double>,waterLevelDb: null == waterLevelDb ? _self.waterLevelDb : waterLevelDb // ignore: cast_nullable_to_non_nullable
as double,availableEpochs: null == availableEpochs ? _self.availableEpochs : availableEpochs // ignore: cast_nullable_to_non_nullable
as List<ResponseEpochSpan>,note: null == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String,temporaryResponse: null == temporaryResponse ? _self.temporaryResponse : temporaryResponse // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$AxisPeaks {

 double get ew; double get ns; double get ud;
/// Create a copy of AxisPeaks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<AxisPeaks> get copyWith => _$AxisPeaksCopyWithImpl<AxisPeaks>(this as AxisPeaks, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AxisPeaks;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AxisPeaks&&(identical(other.ew, _this.ew) || other.ew == _this.ew)&&(identical(other.ns, _this.ns) || other.ns == _this.ns)&&(identical(other.ud, _this.ud) || other.ud == _this.ud));
}


@override
int get hashCode {
  final _this = this as AxisPeaks;
  return Object.hash(runtimeType,_this.ew,_this.ns,_this.ud);
}

@override
String toString() {
  final _this = this as AxisPeaks;
  return 'AxisPeaks(ew: ${_this.ew}, ns: ${_this.ns}, ud: ${_this.ud})';
}


}

/// @nodoc
abstract mixin class $AxisPeaksCopyWith<$Res>  {
  factory $AxisPeaksCopyWith(AxisPeaks value, $Res Function(AxisPeaks) _then) = _$AxisPeaksCopyWithImpl;
@useResult
$Res call({
 double ew, double ns, double ud
});




}
/// @nodoc
class _$AxisPeaksCopyWithImpl<$Res>
    implements $AxisPeaksCopyWith<$Res> {
  _$AxisPeaksCopyWithImpl(this._self, this._then);

  final AxisPeaks _self;
  final $Res Function(AxisPeaks) _then;

/// Create a copy of AxisPeaks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ew = null,Object? ns = null,Object? ud = null,}) {
  return _then(AxisPeaks(
ew: null == ew ? _self.ew : ew // ignore: cast_nullable_to_non_nullable
as double,ns: null == ns ? _self.ns : ns // ignore: cast_nullable_to_non_nullable
as double,ud: null == ud ? _self.ud : ud // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [AxisPeaks].
extension AxisPeaksPatterns on AxisPeaks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AxisPeaks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AxisPeaks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AxisPeaks value)  $default,){
final _that = this;
switch (_that) {
case _AxisPeaks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AxisPeaks value)?  $default,){
final _that = this;
switch (_that) {
case _AxisPeaks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double ew,  double ns,  double ud)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AxisPeaks() when $default != null:
return $default(_that.ew,_that.ns,_that.ud);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double ew,  double ns,  double ud)  $default,) {final _that = this;
switch (_that) {
case _AxisPeaks():
return $default(_that.ew,_that.ns,_that.ud);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double ew,  double ns,  double ud)?  $default,) {final _that = this;
switch (_that) {
case _AxisPeaks() when $default != null:
return $default(_that.ew,_that.ns,_that.ud);case _:
  return null;

}
}

}

/// @nodoc


class _AxisPeaks implements AxisPeaks {
  const _AxisPeaks({this.ew = 0, this.ns = 0, this.ud = 0});
  

@override@JsonKey() final  double ew;
@override@JsonKey() final  double ns;
@override@JsonKey() final  double ud;

/// Create a copy of AxisPeaks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AxisPeaksCopyWith<_AxisPeaks> get copyWith => __$AxisPeaksCopyWithImpl<_AxisPeaks>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AxisPeaks&&(identical(other.ew, ew) || other.ew == ew)&&(identical(other.ns, ns) || other.ns == ns)&&(identical(other.ud, ud) || other.ud == ud));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ew,ns,ud);
}

@override
String toString() {
    return 'AxisPeaks(ew: $ew, ns: $ns, ud: $ud)';
}


}

/// @nodoc
abstract mixin class _$AxisPeaksCopyWith<$Res> implements $AxisPeaksCopyWith<$Res> {
  factory _$AxisPeaksCopyWith(_AxisPeaks value, $Res Function(_AxisPeaks) _then) = __$AxisPeaksCopyWithImpl;
@override @useResult
$Res call({
 double ew, double ns, double ud
});




}
/// @nodoc
class __$AxisPeaksCopyWithImpl<$Res>
    implements _$AxisPeaksCopyWith<$Res> {
  __$AxisPeaksCopyWithImpl(this._self, this._then);

  final _AxisPeaks _self;
  final $Res Function(_AxisPeaks) _then;

/// Create a copy of AxisPeaks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ew = null,Object? ns = null,Object? ud = null,}) {
  return _then(_AxisPeaks(
ew: null == ew ? _self.ew : ew // ignore: cast_nullable_to_non_nullable
as double,ns: null == ns ? _self.ns : ns // ignore: cast_nullable_to_non_nullable
as double,ud: null == ud ? _self.ud : ud // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$TierDuration {

 String get level; double get cwaS; double get jmaS;
/// Create a copy of TierDuration
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TierDurationCopyWith<TierDuration> get copyWith => _$TierDurationCopyWithImpl<TierDuration>(this as TierDuration, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as TierDuration;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TierDuration&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.cwaS, _this.cwaS) || other.cwaS == _this.cwaS)&&(identical(other.jmaS, _this.jmaS) || other.jmaS == _this.jmaS));
}


@override
int get hashCode {
  final _this = this as TierDuration;
  return Object.hash(runtimeType,_this.level,_this.cwaS,_this.jmaS);
}

@override
String toString() {
  final _this = this as TierDuration;
  return 'TierDuration(level: ${_this.level}, cwaS: ${_this.cwaS}, jmaS: ${_this.jmaS})';
}


}

/// @nodoc
abstract mixin class $TierDurationCopyWith<$Res>  {
  factory $TierDurationCopyWith(TierDuration value, $Res Function(TierDuration) _then) = _$TierDurationCopyWithImpl;
@useResult
$Res call({
 String level, double cwaS, double jmaS
});




}
/// @nodoc
class _$TierDurationCopyWithImpl<$Res>
    implements $TierDurationCopyWith<$Res> {
  _$TierDurationCopyWithImpl(this._self, this._then);

  final TierDuration _self;
  final $Res Function(TierDuration) _then;

/// Create a copy of TierDuration
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? cwaS = null,Object? jmaS = null,}) {
  return _then(TierDuration(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,cwaS: null == cwaS ? _self.cwaS : cwaS // ignore: cast_nullable_to_non_nullable
as double,jmaS: null == jmaS ? _self.jmaS : jmaS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [TierDuration].
extension TierDurationPatterns on TierDuration {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TierDuration value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TierDuration() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TierDuration value)  $default,){
final _that = this;
switch (_that) {
case _TierDuration():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TierDuration value)?  $default,){
final _that = this;
switch (_that) {
case _TierDuration() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String level,  double cwaS,  double jmaS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TierDuration() when $default != null:
return $default(_that.level,_that.cwaS,_that.jmaS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String level,  double cwaS,  double jmaS)  $default,) {final _that = this;
switch (_that) {
case _TierDuration():
return $default(_that.level,_that.cwaS,_that.jmaS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String level,  double cwaS,  double jmaS)?  $default,) {final _that = this;
switch (_that) {
case _TierDuration() when $default != null:
return $default(_that.level,_that.cwaS,_that.jmaS);case _:
  return null;

}
}

}

/// @nodoc


class _TierDuration implements TierDuration {
  const _TierDuration({required this.level, required this.cwaS, required this.jmaS});
  

@override final  String level;
@override final  double cwaS;
@override final  double jmaS;

/// Create a copy of TierDuration
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TierDurationCopyWith<_TierDuration> get copyWith => __$TierDurationCopyWithImpl<_TierDuration>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TierDuration&&(identical(other.level, level) || other.level == level)&&(identical(other.cwaS, cwaS) || other.cwaS == cwaS)&&(identical(other.jmaS, jmaS) || other.jmaS == jmaS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,level,cwaS,jmaS);
}

@override
String toString() {
    return 'TierDuration(level: $level, cwaS: $cwaS, jmaS: $jmaS)';
}


}

/// @nodoc
abstract mixin class _$TierDurationCopyWith<$Res> implements $TierDurationCopyWith<$Res> {
  factory _$TierDurationCopyWith(_TierDuration value, $Res Function(_TierDuration) _then) = __$TierDurationCopyWithImpl;
@override @useResult
$Res call({
 String level, double cwaS, double jmaS
});




}
/// @nodoc
class __$TierDurationCopyWithImpl<$Res>
    implements _$TierDurationCopyWith<$Res> {
  __$TierDurationCopyWithImpl(this._self, this._then);

  final _TierDuration _self;
  final $Res Function(_TierDuration) _then;

/// Create a copy of TierDuration
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? cwaS = null,Object? jmaS = null,}) {
  return _then(_TierDuration(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,cwaS: null == cwaS ? _self.cwaS : cwaS // ignore: cast_nullable_to_non_nullable
as double,jmaS: null == jmaS ? _self.jmaS : jmaS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$CwaAnalysis {

 double get intensity; String get classLabel; double get pgaGal; double get pgvCmS; double get pgdCm; double get pgaTimeS; double get pgvTimeS; double get pgdTimeS; AxisPeaks get maxAcc; AxisPeaks get maxVel; AxisPeaks get maxDisp; bool get usesPgv;
/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CwaAnalysisCopyWith<CwaAnalysis> get copyWith => _$CwaAnalysisCopyWithImpl<CwaAnalysis>(this as CwaAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CwaAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CwaAnalysis&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity)&&(identical(other.classLabel, _this.classLabel) || other.classLabel == _this.classLabel)&&(identical(other.pgaGal, _this.pgaGal) || other.pgaGal == _this.pgaGal)&&(identical(other.pgvCmS, _this.pgvCmS) || other.pgvCmS == _this.pgvCmS)&&(identical(other.pgdCm, _this.pgdCm) || other.pgdCm == _this.pgdCm)&&(identical(other.pgaTimeS, _this.pgaTimeS) || other.pgaTimeS == _this.pgaTimeS)&&(identical(other.pgvTimeS, _this.pgvTimeS) || other.pgvTimeS == _this.pgvTimeS)&&(identical(other.pgdTimeS, _this.pgdTimeS) || other.pgdTimeS == _this.pgdTimeS)&&(identical(other.maxAcc, _this.maxAcc) || other.maxAcc == _this.maxAcc)&&(identical(other.maxVel, _this.maxVel) || other.maxVel == _this.maxVel)&&(identical(other.maxDisp, _this.maxDisp) || other.maxDisp == _this.maxDisp)&&(identical(other.usesPgv, _this.usesPgv) || other.usesPgv == _this.usesPgv));
}


@override
int get hashCode {
  final _this = this as CwaAnalysis;
  return Object.hash(runtimeType,_this.intensity,_this.classLabel,_this.pgaGal,_this.pgvCmS,_this.pgdCm,_this.pgaTimeS,_this.pgvTimeS,_this.pgdTimeS,_this.maxAcc,_this.maxVel,_this.maxDisp,_this.usesPgv);
}

@override
String toString() {
  final _this = this as CwaAnalysis;
  return 'CwaAnalysis(intensity: ${_this.intensity}, classLabel: ${_this.classLabel}, pgaGal: ${_this.pgaGal}, pgvCmS: ${_this.pgvCmS}, pgdCm: ${_this.pgdCm}, pgaTimeS: ${_this.pgaTimeS}, pgvTimeS: ${_this.pgvTimeS}, pgdTimeS: ${_this.pgdTimeS}, maxAcc: ${_this.maxAcc}, maxVel: ${_this.maxVel}, maxDisp: ${_this.maxDisp}, usesPgv: ${_this.usesPgv})';
}


}

/// @nodoc
abstract mixin class $CwaAnalysisCopyWith<$Res>  {
  factory $CwaAnalysisCopyWith(CwaAnalysis value, $Res Function(CwaAnalysis) _then) = _$CwaAnalysisCopyWithImpl;
@useResult
$Res call({
 double intensity, String classLabel, double pgaGal, double pgvCmS, double pgdCm, double pgaTimeS, double pgvTimeS, double pgdTimeS, AxisPeaks maxAcc, AxisPeaks maxVel, AxisPeaks maxDisp, bool usesPgv
});


$AxisPeaksCopyWith<$Res> get maxAcc;$AxisPeaksCopyWith<$Res> get maxVel;$AxisPeaksCopyWith<$Res> get maxDisp;

}
/// @nodoc
class _$CwaAnalysisCopyWithImpl<$Res>
    implements $CwaAnalysisCopyWith<$Res> {
  _$CwaAnalysisCopyWithImpl(this._self, this._then);

  final CwaAnalysis _self;
  final $Res Function(CwaAnalysis) _then;

/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? intensity = null,Object? classLabel = null,Object? pgaGal = null,Object? pgvCmS = null,Object? pgdCm = null,Object? pgaTimeS = null,Object? pgvTimeS = null,Object? pgdTimeS = null,Object? maxAcc = null,Object? maxVel = null,Object? maxDisp = null,Object? usesPgv = null,}) {
  return _then(CwaAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,pgdCm: null == pgdCm ? _self.pgdCm : pgdCm // ignore: cast_nullable_to_non_nullable
as double,pgaTimeS: null == pgaTimeS ? _self.pgaTimeS : pgaTimeS // ignore: cast_nullable_to_non_nullable
as double,pgvTimeS: null == pgvTimeS ? _self.pgvTimeS : pgvTimeS // ignore: cast_nullable_to_non_nullable
as double,pgdTimeS: null == pgdTimeS ? _self.pgdTimeS : pgdTimeS // ignore: cast_nullable_to_non_nullable
as double,maxAcc: null == maxAcc ? _self.maxAcc : maxAcc // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVel: null == maxVel ? _self.maxVel : maxVel // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxDisp: null == maxDisp ? _self.maxDisp : maxDisp // ignore: cast_nullable_to_non_nullable
as AxisPeaks,usesPgv: null == usesPgv ? _self.usesPgv : usesPgv // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAcc {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAcc, (value) {
    return _then(_self.copyWith(maxAcc: value));
  });
}/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVel {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVel, (value) {
    return _then(_self.copyWith(maxVel: value));
  });
}/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxDisp {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxDisp, (value) {
    return _then(_self.copyWith(maxDisp: value));
  });
}
}


/// Adds pattern-matching-related methods to [CwaAnalysis].
extension CwaAnalysisPatterns on CwaAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CwaAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CwaAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CwaAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _CwaAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CwaAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _CwaAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double intensity,  String classLabel,  double pgaGal,  double pgvCmS,  double pgdCm,  double pgaTimeS,  double pgvTimeS,  double pgdTimeS,  AxisPeaks maxAcc,  AxisPeaks maxVel,  AxisPeaks maxDisp,  bool usesPgv)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CwaAnalysis() when $default != null:
return $default(_that.intensity,_that.classLabel,_that.pgaGal,_that.pgvCmS,_that.pgdCm,_that.pgaTimeS,_that.pgvTimeS,_that.pgdTimeS,_that.maxAcc,_that.maxVel,_that.maxDisp,_that.usesPgv);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double intensity,  String classLabel,  double pgaGal,  double pgvCmS,  double pgdCm,  double pgaTimeS,  double pgvTimeS,  double pgdTimeS,  AxisPeaks maxAcc,  AxisPeaks maxVel,  AxisPeaks maxDisp,  bool usesPgv)  $default,) {final _that = this;
switch (_that) {
case _CwaAnalysis():
return $default(_that.intensity,_that.classLabel,_that.pgaGal,_that.pgvCmS,_that.pgdCm,_that.pgaTimeS,_that.pgvTimeS,_that.pgdTimeS,_that.maxAcc,_that.maxVel,_that.maxDisp,_that.usesPgv);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double intensity,  String classLabel,  double pgaGal,  double pgvCmS,  double pgdCm,  double pgaTimeS,  double pgvTimeS,  double pgdTimeS,  AxisPeaks maxAcc,  AxisPeaks maxVel,  AxisPeaks maxDisp,  bool usesPgv)?  $default,) {final _that = this;
switch (_that) {
case _CwaAnalysis() when $default != null:
return $default(_that.intensity,_that.classLabel,_that.pgaGal,_that.pgvCmS,_that.pgdCm,_that.pgaTimeS,_that.pgvTimeS,_that.pgdTimeS,_that.maxAcc,_that.maxVel,_that.maxDisp,_that.usesPgv);case _:
  return null;

}
}

}

/// @nodoc


class _CwaAnalysis implements CwaAnalysis {
  const _CwaAnalysis({required this.intensity, required this.classLabel, required this.pgaGal, required this.pgvCmS, required this.pgdCm, required this.pgaTimeS, required this.pgvTimeS, required this.pgdTimeS, required this.maxAcc, required this.maxVel, required this.maxDisp, required this.usesPgv});
  

@override final  double intensity;
@override final  String classLabel;
@override final  double pgaGal;
@override final  double pgvCmS;
@override final  double pgdCm;
@override final  double pgaTimeS;
@override final  double pgvTimeS;
@override final  double pgdTimeS;
@override final  AxisPeaks maxAcc;
@override final  AxisPeaks maxVel;
@override final  AxisPeaks maxDisp;
@override final  bool usesPgv;

/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CwaAnalysisCopyWith<_CwaAnalysis> get copyWith => __$CwaAnalysisCopyWithImpl<_CwaAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CwaAnalysis&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.classLabel, classLabel) || other.classLabel == classLabel)&&(identical(other.pgaGal, pgaGal) || other.pgaGal == pgaGal)&&(identical(other.pgvCmS, pgvCmS) || other.pgvCmS == pgvCmS)&&(identical(other.pgdCm, pgdCm) || other.pgdCm == pgdCm)&&(identical(other.pgaTimeS, pgaTimeS) || other.pgaTimeS == pgaTimeS)&&(identical(other.pgvTimeS, pgvTimeS) || other.pgvTimeS == pgvTimeS)&&(identical(other.pgdTimeS, pgdTimeS) || other.pgdTimeS == pgdTimeS)&&(identical(other.maxAcc, maxAcc) || other.maxAcc == maxAcc)&&(identical(other.maxVel, maxVel) || other.maxVel == maxVel)&&(identical(other.maxDisp, maxDisp) || other.maxDisp == maxDisp)&&(identical(other.usesPgv, usesPgv) || other.usesPgv == usesPgv));
}


@override
int get hashCode {
    return Object.hash(runtimeType,intensity,classLabel,pgaGal,pgvCmS,pgdCm,pgaTimeS,pgvTimeS,pgdTimeS,maxAcc,maxVel,maxDisp,usesPgv);
}

@override
String toString() {
    return 'CwaAnalysis(intensity: $intensity, classLabel: $classLabel, pgaGal: $pgaGal, pgvCmS: $pgvCmS, pgdCm: $pgdCm, pgaTimeS: $pgaTimeS, pgvTimeS: $pgvTimeS, pgdTimeS: $pgdTimeS, maxAcc: $maxAcc, maxVel: $maxVel, maxDisp: $maxDisp, usesPgv: $usesPgv)';
}


}

/// @nodoc
abstract mixin class _$CwaAnalysisCopyWith<$Res> implements $CwaAnalysisCopyWith<$Res> {
  factory _$CwaAnalysisCopyWith(_CwaAnalysis value, $Res Function(_CwaAnalysis) _then) = __$CwaAnalysisCopyWithImpl;
@override @useResult
$Res call({
 double intensity, String classLabel, double pgaGal, double pgvCmS, double pgdCm, double pgaTimeS, double pgvTimeS, double pgdTimeS, AxisPeaks maxAcc, AxisPeaks maxVel, AxisPeaks maxDisp, bool usesPgv
});


@override $AxisPeaksCopyWith<$Res> get maxAcc;@override $AxisPeaksCopyWith<$Res> get maxVel;@override $AxisPeaksCopyWith<$Res> get maxDisp;

}
/// @nodoc
class __$CwaAnalysisCopyWithImpl<$Res>
    implements _$CwaAnalysisCopyWith<$Res> {
  __$CwaAnalysisCopyWithImpl(this._self, this._then);

  final _CwaAnalysis _self;
  final $Res Function(_CwaAnalysis) _then;

/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? intensity = null,Object? classLabel = null,Object? pgaGal = null,Object? pgvCmS = null,Object? pgdCm = null,Object? pgaTimeS = null,Object? pgvTimeS = null,Object? pgdTimeS = null,Object? maxAcc = null,Object? maxVel = null,Object? maxDisp = null,Object? usesPgv = null,}) {
  return _then(_CwaAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,pgdCm: null == pgdCm ? _self.pgdCm : pgdCm // ignore: cast_nullable_to_non_nullable
as double,pgaTimeS: null == pgaTimeS ? _self.pgaTimeS : pgaTimeS // ignore: cast_nullable_to_non_nullable
as double,pgvTimeS: null == pgvTimeS ? _self.pgvTimeS : pgvTimeS // ignore: cast_nullable_to_non_nullable
as double,pgdTimeS: null == pgdTimeS ? _self.pgdTimeS : pgdTimeS // ignore: cast_nullable_to_non_nullable
as double,maxAcc: null == maxAcc ? _self.maxAcc : maxAcc // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVel: null == maxVel ? _self.maxVel : maxVel // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxDisp: null == maxDisp ? _self.maxDisp : maxDisp // ignore: cast_nullable_to_non_nullable
as AxisPeaks,usesPgv: null == usesPgv ? _self.usesPgv : usesPgv // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAcc {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAcc, (value) {
    return _then(_self.copyWith(maxAcc: value));
  });
}/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVel {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVel, (value) {
    return _then(_self.copyWith(maxVel: value));
  });
}/// Create a copy of CwaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxDisp {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxDisp, (value) {
    return _then(_self.copyWith(maxDisp: value));
  });
}
}

/// @nodoc
mixin _$CwaOldAnalysis {

 double get intensity; String get classLabel; double get pgaGal;
/// Create a copy of CwaOldAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CwaOldAnalysisCopyWith<CwaOldAnalysis> get copyWith => _$CwaOldAnalysisCopyWithImpl<CwaOldAnalysis>(this as CwaOldAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CwaOldAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CwaOldAnalysis&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity)&&(identical(other.classLabel, _this.classLabel) || other.classLabel == _this.classLabel)&&(identical(other.pgaGal, _this.pgaGal) || other.pgaGal == _this.pgaGal));
}


@override
int get hashCode {
  final _this = this as CwaOldAnalysis;
  return Object.hash(runtimeType,_this.intensity,_this.classLabel,_this.pgaGal);
}

@override
String toString() {
  final _this = this as CwaOldAnalysis;
  return 'CwaOldAnalysis(intensity: ${_this.intensity}, classLabel: ${_this.classLabel}, pgaGal: ${_this.pgaGal})';
}


}

/// @nodoc
abstract mixin class $CwaOldAnalysisCopyWith<$Res>  {
  factory $CwaOldAnalysisCopyWith(CwaOldAnalysis value, $Res Function(CwaOldAnalysis) _then) = _$CwaOldAnalysisCopyWithImpl;
@useResult
$Res call({
 double intensity, String classLabel, double pgaGal
});




}
/// @nodoc
class _$CwaOldAnalysisCopyWithImpl<$Res>
    implements $CwaOldAnalysisCopyWith<$Res> {
  _$CwaOldAnalysisCopyWithImpl(this._self, this._then);

  final CwaOldAnalysis _self;
  final $Res Function(CwaOldAnalysis) _then;

/// Create a copy of CwaOldAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? intensity = null,Object? classLabel = null,Object? pgaGal = null,}) {
  return _then(CwaOldAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [CwaOldAnalysis].
extension CwaOldAnalysisPatterns on CwaOldAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CwaOldAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CwaOldAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CwaOldAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _CwaOldAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CwaOldAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _CwaOldAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double intensity,  String classLabel,  double pgaGal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CwaOldAnalysis() when $default != null:
return $default(_that.intensity,_that.classLabel,_that.pgaGal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double intensity,  String classLabel,  double pgaGal)  $default,) {final _that = this;
switch (_that) {
case _CwaOldAnalysis():
return $default(_that.intensity,_that.classLabel,_that.pgaGal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double intensity,  String classLabel,  double pgaGal)?  $default,) {final _that = this;
switch (_that) {
case _CwaOldAnalysis() when $default != null:
return $default(_that.intensity,_that.classLabel,_that.pgaGal);case _:
  return null;

}
}

}

/// @nodoc


class _CwaOldAnalysis implements CwaOldAnalysis {
  const _CwaOldAnalysis({required this.intensity, required this.classLabel, required this.pgaGal});
  

@override final  double intensity;
@override final  String classLabel;
@override final  double pgaGal;

/// Create a copy of CwaOldAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CwaOldAnalysisCopyWith<_CwaOldAnalysis> get copyWith => __$CwaOldAnalysisCopyWithImpl<_CwaOldAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CwaOldAnalysis&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.classLabel, classLabel) || other.classLabel == classLabel)&&(identical(other.pgaGal, pgaGal) || other.pgaGal == pgaGal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,intensity,classLabel,pgaGal);
}

@override
String toString() {
    return 'CwaOldAnalysis(intensity: $intensity, classLabel: $classLabel, pgaGal: $pgaGal)';
}


}

/// @nodoc
abstract mixin class _$CwaOldAnalysisCopyWith<$Res> implements $CwaOldAnalysisCopyWith<$Res> {
  factory _$CwaOldAnalysisCopyWith(_CwaOldAnalysis value, $Res Function(_CwaOldAnalysis) _then) = __$CwaOldAnalysisCopyWithImpl;
@override @useResult
$Res call({
 double intensity, String classLabel, double pgaGal
});




}
/// @nodoc
class __$CwaOldAnalysisCopyWithImpl<$Res>
    implements _$CwaOldAnalysisCopyWith<$Res> {
  __$CwaOldAnalysisCopyWithImpl(this._self, this._then);

  final _CwaOldAnalysis _self;
  final $Res Function(_CwaOldAnalysis) _then;

/// Create a copy of CwaOldAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? intensity = null,Object? classLabel = null,Object? pgaGal = null,}) {
  return _then(_CwaOldAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$JmaAnalysis {

 double get intensity; String get classLabel; double get featureAccGal; double get pgaGal; double get pgvCmS; double get pgdCm; AxisPeaks get maxAcc; AxisPeaks get maxVel; AxisPeaks get maxDisp;
/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JmaAnalysisCopyWith<JmaAnalysis> get copyWith => _$JmaAnalysisCopyWithImpl<JmaAnalysis>(this as JmaAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JmaAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JmaAnalysis&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity)&&(identical(other.classLabel, _this.classLabel) || other.classLabel == _this.classLabel)&&(identical(other.featureAccGal, _this.featureAccGal) || other.featureAccGal == _this.featureAccGal)&&(identical(other.pgaGal, _this.pgaGal) || other.pgaGal == _this.pgaGal)&&(identical(other.pgvCmS, _this.pgvCmS) || other.pgvCmS == _this.pgvCmS)&&(identical(other.pgdCm, _this.pgdCm) || other.pgdCm == _this.pgdCm)&&(identical(other.maxAcc, _this.maxAcc) || other.maxAcc == _this.maxAcc)&&(identical(other.maxVel, _this.maxVel) || other.maxVel == _this.maxVel)&&(identical(other.maxDisp, _this.maxDisp) || other.maxDisp == _this.maxDisp));
}


@override
int get hashCode {
  final _this = this as JmaAnalysis;
  return Object.hash(runtimeType,_this.intensity,_this.classLabel,_this.featureAccGal,_this.pgaGal,_this.pgvCmS,_this.pgdCm,_this.maxAcc,_this.maxVel,_this.maxDisp);
}

@override
String toString() {
  final _this = this as JmaAnalysis;
  return 'JmaAnalysis(intensity: ${_this.intensity}, classLabel: ${_this.classLabel}, featureAccGal: ${_this.featureAccGal}, pgaGal: ${_this.pgaGal}, pgvCmS: ${_this.pgvCmS}, pgdCm: ${_this.pgdCm}, maxAcc: ${_this.maxAcc}, maxVel: ${_this.maxVel}, maxDisp: ${_this.maxDisp})';
}


}

/// @nodoc
abstract mixin class $JmaAnalysisCopyWith<$Res>  {
  factory $JmaAnalysisCopyWith(JmaAnalysis value, $Res Function(JmaAnalysis) _then) = _$JmaAnalysisCopyWithImpl;
@useResult
$Res call({
 double intensity, String classLabel, double featureAccGal, double pgaGal, double pgvCmS, double pgdCm, AxisPeaks maxAcc, AxisPeaks maxVel, AxisPeaks maxDisp
});


$AxisPeaksCopyWith<$Res> get maxAcc;$AxisPeaksCopyWith<$Res> get maxVel;$AxisPeaksCopyWith<$Res> get maxDisp;

}
/// @nodoc
class _$JmaAnalysisCopyWithImpl<$Res>
    implements $JmaAnalysisCopyWith<$Res> {
  _$JmaAnalysisCopyWithImpl(this._self, this._then);

  final JmaAnalysis _self;
  final $Res Function(JmaAnalysis) _then;

/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? intensity = null,Object? classLabel = null,Object? featureAccGal = null,Object? pgaGal = null,Object? pgvCmS = null,Object? pgdCm = null,Object? maxAcc = null,Object? maxVel = null,Object? maxDisp = null,}) {
  return _then(JmaAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,featureAccGal: null == featureAccGal ? _self.featureAccGal : featureAccGal // ignore: cast_nullable_to_non_nullable
as double,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,pgdCm: null == pgdCm ? _self.pgdCm : pgdCm // ignore: cast_nullable_to_non_nullable
as double,maxAcc: null == maxAcc ? _self.maxAcc : maxAcc // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVel: null == maxVel ? _self.maxVel : maxVel // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxDisp: null == maxDisp ? _self.maxDisp : maxDisp // ignore: cast_nullable_to_non_nullable
as AxisPeaks,
  ));
}
/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAcc {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAcc, (value) {
    return _then(_self.copyWith(maxAcc: value));
  });
}/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVel {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVel, (value) {
    return _then(_self.copyWith(maxVel: value));
  });
}/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxDisp {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxDisp, (value) {
    return _then(_self.copyWith(maxDisp: value));
  });
}
}


/// Adds pattern-matching-related methods to [JmaAnalysis].
extension JmaAnalysisPatterns on JmaAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JmaAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JmaAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JmaAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _JmaAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JmaAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _JmaAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double intensity,  String classLabel,  double featureAccGal,  double pgaGal,  double pgvCmS,  double pgdCm,  AxisPeaks maxAcc,  AxisPeaks maxVel,  AxisPeaks maxDisp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JmaAnalysis() when $default != null:
return $default(_that.intensity,_that.classLabel,_that.featureAccGal,_that.pgaGal,_that.pgvCmS,_that.pgdCm,_that.maxAcc,_that.maxVel,_that.maxDisp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double intensity,  String classLabel,  double featureAccGal,  double pgaGal,  double pgvCmS,  double pgdCm,  AxisPeaks maxAcc,  AxisPeaks maxVel,  AxisPeaks maxDisp)  $default,) {final _that = this;
switch (_that) {
case _JmaAnalysis():
return $default(_that.intensity,_that.classLabel,_that.featureAccGal,_that.pgaGal,_that.pgvCmS,_that.pgdCm,_that.maxAcc,_that.maxVel,_that.maxDisp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double intensity,  String classLabel,  double featureAccGal,  double pgaGal,  double pgvCmS,  double pgdCm,  AxisPeaks maxAcc,  AxisPeaks maxVel,  AxisPeaks maxDisp)?  $default,) {final _that = this;
switch (_that) {
case _JmaAnalysis() when $default != null:
return $default(_that.intensity,_that.classLabel,_that.featureAccGal,_that.pgaGal,_that.pgvCmS,_that.pgdCm,_that.maxAcc,_that.maxVel,_that.maxDisp);case _:
  return null;

}
}

}

/// @nodoc


class _JmaAnalysis implements JmaAnalysis {
  const _JmaAnalysis({required this.intensity, required this.classLabel, required this.featureAccGal, required this.pgaGal, required this.pgvCmS, required this.pgdCm, required this.maxAcc, required this.maxVel, required this.maxDisp});
  

@override final  double intensity;
@override final  String classLabel;
@override final  double featureAccGal;
@override final  double pgaGal;
@override final  double pgvCmS;
@override final  double pgdCm;
@override final  AxisPeaks maxAcc;
@override final  AxisPeaks maxVel;
@override final  AxisPeaks maxDisp;

/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JmaAnalysisCopyWith<_JmaAnalysis> get copyWith => __$JmaAnalysisCopyWithImpl<_JmaAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JmaAnalysis&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.classLabel, classLabel) || other.classLabel == classLabel)&&(identical(other.featureAccGal, featureAccGal) || other.featureAccGal == featureAccGal)&&(identical(other.pgaGal, pgaGal) || other.pgaGal == pgaGal)&&(identical(other.pgvCmS, pgvCmS) || other.pgvCmS == pgvCmS)&&(identical(other.pgdCm, pgdCm) || other.pgdCm == pgdCm)&&(identical(other.maxAcc, maxAcc) || other.maxAcc == maxAcc)&&(identical(other.maxVel, maxVel) || other.maxVel == maxVel)&&(identical(other.maxDisp, maxDisp) || other.maxDisp == maxDisp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,intensity,classLabel,featureAccGal,pgaGal,pgvCmS,pgdCm,maxAcc,maxVel,maxDisp);
}

@override
String toString() {
    return 'JmaAnalysis(intensity: $intensity, classLabel: $classLabel, featureAccGal: $featureAccGal, pgaGal: $pgaGal, pgvCmS: $pgvCmS, pgdCm: $pgdCm, maxAcc: $maxAcc, maxVel: $maxVel, maxDisp: $maxDisp)';
}


}

/// @nodoc
abstract mixin class _$JmaAnalysisCopyWith<$Res> implements $JmaAnalysisCopyWith<$Res> {
  factory _$JmaAnalysisCopyWith(_JmaAnalysis value, $Res Function(_JmaAnalysis) _then) = __$JmaAnalysisCopyWithImpl;
@override @useResult
$Res call({
 double intensity, String classLabel, double featureAccGal, double pgaGal, double pgvCmS, double pgdCm, AxisPeaks maxAcc, AxisPeaks maxVel, AxisPeaks maxDisp
});


@override $AxisPeaksCopyWith<$Res> get maxAcc;@override $AxisPeaksCopyWith<$Res> get maxVel;@override $AxisPeaksCopyWith<$Res> get maxDisp;

}
/// @nodoc
class __$JmaAnalysisCopyWithImpl<$Res>
    implements _$JmaAnalysisCopyWith<$Res> {
  __$JmaAnalysisCopyWithImpl(this._self, this._then);

  final _JmaAnalysis _self;
  final $Res Function(_JmaAnalysis) _then;

/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? intensity = null,Object? classLabel = null,Object? featureAccGal = null,Object? pgaGal = null,Object? pgvCmS = null,Object? pgdCm = null,Object? maxAcc = null,Object? maxVel = null,Object? maxDisp = null,}) {
  return _then(_JmaAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,classLabel: null == classLabel ? _self.classLabel : classLabel // ignore: cast_nullable_to_non_nullable
as String,featureAccGal: null == featureAccGal ? _self.featureAccGal : featureAccGal // ignore: cast_nullable_to_non_nullable
as double,pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,pgdCm: null == pgdCm ? _self.pgdCm : pgdCm // ignore: cast_nullable_to_non_nullable
as double,maxAcc: null == maxAcc ? _self.maxAcc : maxAcc // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVel: null == maxVel ? _self.maxVel : maxVel // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxDisp: null == maxDisp ? _self.maxDisp : maxDisp // ignore: cast_nullable_to_non_nullable
as AxisPeaks,
  ));
}

/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAcc {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAcc, (value) {
    return _then(_self.copyWith(maxAcc: value));
  });
}/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVel {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVel, (value) {
    return _then(_self.copyWith(maxVel: value));
  });
}/// Create a copy of JmaAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxDisp {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxDisp, (value) {
    return _then(_self.copyWith(maxDisp: value));
  });
}
}

/// @nodoc
mixin _$LpgmAnalysis {

 double get maxSvaCmS; int get classLevel; List<double> get periodsS; List<double> get svaCmS; List<double> get svaByBand; List<int> get classByBand;
/// Create a copy of LpgmAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LpgmAnalysisCopyWith<LpgmAnalysis> get copyWith => _$LpgmAnalysisCopyWithImpl<LpgmAnalysis>(this as LpgmAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LpgmAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LpgmAnalysis&&(identical(other.maxSvaCmS, _this.maxSvaCmS) || other.maxSvaCmS == _this.maxSvaCmS)&&(identical(other.classLevel, _this.classLevel) || other.classLevel == _this.classLevel)&&const DeepCollectionEquality().equals(other.periodsS, _this.periodsS)&&const DeepCollectionEquality().equals(other.svaCmS, _this.svaCmS)&&const DeepCollectionEquality().equals(other.svaByBand, _this.svaByBand)&&const DeepCollectionEquality().equals(other.classByBand, _this.classByBand));
}


@override
int get hashCode {
  final _this = this as LpgmAnalysis;
  return Object.hash(runtimeType,_this.maxSvaCmS,_this.classLevel,const DeepCollectionEquality().hash(_this.periodsS),const DeepCollectionEquality().hash(_this.svaCmS),const DeepCollectionEquality().hash(_this.svaByBand),const DeepCollectionEquality().hash(_this.classByBand));
}

@override
String toString() {
  final _this = this as LpgmAnalysis;
  return 'LpgmAnalysis(maxSvaCmS: ${_this.maxSvaCmS}, classLevel: ${_this.classLevel}, periodsS: ${_this.periodsS}, svaCmS: ${_this.svaCmS}, svaByBand: ${_this.svaByBand}, classByBand: ${_this.classByBand})';
}


}

/// @nodoc
abstract mixin class $LpgmAnalysisCopyWith<$Res>  {
  factory $LpgmAnalysisCopyWith(LpgmAnalysis value, $Res Function(LpgmAnalysis) _then) = _$LpgmAnalysisCopyWithImpl;
@useResult
$Res call({
 double maxSvaCmS, int classLevel, List<double> periodsS, List<double> svaCmS, List<double> svaByBand, List<int> classByBand
});




}
/// @nodoc
class _$LpgmAnalysisCopyWithImpl<$Res>
    implements $LpgmAnalysisCopyWith<$Res> {
  _$LpgmAnalysisCopyWithImpl(this._self, this._then);

  final LpgmAnalysis _self;
  final $Res Function(LpgmAnalysis) _then;

/// Create a copy of LpgmAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxSvaCmS = null,Object? classLevel = null,Object? periodsS = null,Object? svaCmS = null,Object? svaByBand = null,Object? classByBand = null,}) {
  return _then(LpgmAnalysis(
maxSvaCmS: null == maxSvaCmS ? _self.maxSvaCmS : maxSvaCmS // ignore: cast_nullable_to_non_nullable
as double,classLevel: null == classLevel ? _self.classLevel : classLevel // ignore: cast_nullable_to_non_nullable
as int,periodsS: null == periodsS ? _self.periodsS : periodsS // ignore: cast_nullable_to_non_nullable
as List<double>,svaCmS: null == svaCmS ? _self.svaCmS : svaCmS // ignore: cast_nullable_to_non_nullable
as List<double>,svaByBand: null == svaByBand ? _self.svaByBand : svaByBand // ignore: cast_nullable_to_non_nullable
as List<double>,classByBand: null == classByBand ? _self.classByBand : classByBand // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [LpgmAnalysis].
extension LpgmAnalysisPatterns on LpgmAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LpgmAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LpgmAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LpgmAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _LpgmAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LpgmAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _LpgmAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double maxSvaCmS,  int classLevel,  List<double> periodsS,  List<double> svaCmS,  List<double> svaByBand,  List<int> classByBand)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LpgmAnalysis() when $default != null:
return $default(_that.maxSvaCmS,_that.classLevel,_that.periodsS,_that.svaCmS,_that.svaByBand,_that.classByBand);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double maxSvaCmS,  int classLevel,  List<double> periodsS,  List<double> svaCmS,  List<double> svaByBand,  List<int> classByBand)  $default,) {final _that = this;
switch (_that) {
case _LpgmAnalysis():
return $default(_that.maxSvaCmS,_that.classLevel,_that.periodsS,_that.svaCmS,_that.svaByBand,_that.classByBand);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double maxSvaCmS,  int classLevel,  List<double> periodsS,  List<double> svaCmS,  List<double> svaByBand,  List<int> classByBand)?  $default,) {final _that = this;
switch (_that) {
case _LpgmAnalysis() when $default != null:
return $default(_that.maxSvaCmS,_that.classLevel,_that.periodsS,_that.svaCmS,_that.svaByBand,_that.classByBand);case _:
  return null;

}
}

}

/// @nodoc


class _LpgmAnalysis implements LpgmAnalysis {
  const _LpgmAnalysis({required this.maxSvaCmS, required this.classLevel, required this.periodsS, required this.svaCmS, required this.svaByBand, required this.classByBand});
  

@override final  double maxSvaCmS;
@override final  int classLevel;
@override final  List<double> periodsS;
@override final  List<double> svaCmS;
@override final  List<double> svaByBand;
@override final  List<int> classByBand;

/// Create a copy of LpgmAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LpgmAnalysisCopyWith<_LpgmAnalysis> get copyWith => __$LpgmAnalysisCopyWithImpl<_LpgmAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LpgmAnalysis&&(identical(other.maxSvaCmS, maxSvaCmS) || other.maxSvaCmS == maxSvaCmS)&&(identical(other.classLevel, classLevel) || other.classLevel == classLevel)&&const DeepCollectionEquality().equals(other.periodsS, periodsS)&&const DeepCollectionEquality().equals(other.svaCmS, svaCmS)&&const DeepCollectionEquality().equals(other.svaByBand, svaByBand)&&const DeepCollectionEquality().equals(other.classByBand, classByBand));
}


@override
int get hashCode {
    return Object.hash(runtimeType,maxSvaCmS,classLevel,const DeepCollectionEquality().hash(periodsS),const DeepCollectionEquality().hash(svaCmS),const DeepCollectionEquality().hash(svaByBand),const DeepCollectionEquality().hash(classByBand));
}

@override
String toString() {
    return 'LpgmAnalysis(maxSvaCmS: $maxSvaCmS, classLevel: $classLevel, periodsS: $periodsS, svaCmS: $svaCmS, svaByBand: $svaByBand, classByBand: $classByBand)';
}


}

/// @nodoc
abstract mixin class _$LpgmAnalysisCopyWith<$Res> implements $LpgmAnalysisCopyWith<$Res> {
  factory _$LpgmAnalysisCopyWith(_LpgmAnalysis value, $Res Function(_LpgmAnalysis) _then) = __$LpgmAnalysisCopyWithImpl;
@override @useResult
$Res call({
 double maxSvaCmS, int classLevel, List<double> periodsS, List<double> svaCmS, List<double> svaByBand, List<int> classByBand
});




}
/// @nodoc
class __$LpgmAnalysisCopyWithImpl<$Res>
    implements _$LpgmAnalysisCopyWith<$Res> {
  __$LpgmAnalysisCopyWithImpl(this._self, this._then);

  final _LpgmAnalysis _self;
  final $Res Function(_LpgmAnalysis) _then;

/// Create a copy of LpgmAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxSvaCmS = null,Object? classLevel = null,Object? periodsS = null,Object? svaCmS = null,Object? svaByBand = null,Object? classByBand = null,}) {
  return _then(_LpgmAnalysis(
maxSvaCmS: null == maxSvaCmS ? _self.maxSvaCmS : maxSvaCmS // ignore: cast_nullable_to_non_nullable
as double,classLevel: null == classLevel ? _self.classLevel : classLevel // ignore: cast_nullable_to_non_nullable
as int,periodsS: null == periodsS ? _self.periodsS : periodsS // ignore: cast_nullable_to_non_nullable
as List<double>,svaCmS: null == svaCmS ? _self.svaCmS : svaCmS // ignore: cast_nullable_to_non_nullable
as List<double>,svaByBand: null == svaByBand ? _self.svaByBand : svaByBand // ignore: cast_nullable_to_non_nullable
as List<double>,classByBand: null == classByBand ? _self.classByBand : classByBand // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

/// @nodoc
mixin _$CsisAnalysis {

 bool get available; double get intensity; int get level; String get roman; double get pgaMS2; double get pgvMS; AxisPeaks get maxAccMS2; AxisPeaks get maxVelMS;
/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CsisAnalysisCopyWith<CsisAnalysis> get copyWith => _$CsisAnalysisCopyWithImpl<CsisAnalysis>(this as CsisAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CsisAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CsisAnalysis&&(identical(other.available, _this.available) || other.available == _this.available)&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.roman, _this.roman) || other.roman == _this.roman)&&(identical(other.pgaMS2, _this.pgaMS2) || other.pgaMS2 == _this.pgaMS2)&&(identical(other.pgvMS, _this.pgvMS) || other.pgvMS == _this.pgvMS)&&(identical(other.maxAccMS2, _this.maxAccMS2) || other.maxAccMS2 == _this.maxAccMS2)&&(identical(other.maxVelMS, _this.maxVelMS) || other.maxVelMS == _this.maxVelMS));
}


@override
int get hashCode {
  final _this = this as CsisAnalysis;
  return Object.hash(runtimeType,_this.available,_this.intensity,_this.level,_this.roman,_this.pgaMS2,_this.pgvMS,_this.maxAccMS2,_this.maxVelMS);
}

@override
String toString() {
  final _this = this as CsisAnalysis;
  return 'CsisAnalysis(available: ${_this.available}, intensity: ${_this.intensity}, level: ${_this.level}, roman: ${_this.roman}, pgaMS2: ${_this.pgaMS2}, pgvMS: ${_this.pgvMS}, maxAccMS2: ${_this.maxAccMS2}, maxVelMS: ${_this.maxVelMS})';
}


}

/// @nodoc
abstract mixin class $CsisAnalysisCopyWith<$Res>  {
  factory $CsisAnalysisCopyWith(CsisAnalysis value, $Res Function(CsisAnalysis) _then) = _$CsisAnalysisCopyWithImpl;
@useResult
$Res call({
 bool available, double intensity, int level, String roman, double pgaMS2, double pgvMS, AxisPeaks maxAccMS2, AxisPeaks maxVelMS
});


$AxisPeaksCopyWith<$Res> get maxAccMS2;$AxisPeaksCopyWith<$Res> get maxVelMS;

}
/// @nodoc
class _$CsisAnalysisCopyWithImpl<$Res>
    implements $CsisAnalysisCopyWith<$Res> {
  _$CsisAnalysisCopyWithImpl(this._self, this._then);

  final CsisAnalysis _self;
  final $Res Function(CsisAnalysis) _then;

/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? available = null,Object? intensity = null,Object? level = null,Object? roman = null,Object? pgaMS2 = null,Object? pgvMS = null,Object? maxAccMS2 = null,Object? maxVelMS = null,}) {
  return _then(CsisAnalysis(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,roman: null == roman ? _self.roman : roman // ignore: cast_nullable_to_non_nullable
as String,pgaMS2: null == pgaMS2 ? _self.pgaMS2 : pgaMS2 // ignore: cast_nullable_to_non_nullable
as double,pgvMS: null == pgvMS ? _self.pgvMS : pgvMS // ignore: cast_nullable_to_non_nullable
as double,maxAccMS2: null == maxAccMS2 ? _self.maxAccMS2 : maxAccMS2 // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVelMS: null == maxVelMS ? _self.maxVelMS : maxVelMS // ignore: cast_nullable_to_non_nullable
as AxisPeaks,
  ));
}
/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAccMS2 {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAccMS2, (value) {
    return _then(_self.copyWith(maxAccMS2: value));
  });
}/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVelMS {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVelMS, (value) {
    return _then(_self.copyWith(maxVelMS: value));
  });
}
}


/// Adds pattern-matching-related methods to [CsisAnalysis].
extension CsisAnalysisPatterns on CsisAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CsisAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CsisAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CsisAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _CsisAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CsisAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _CsisAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool available,  double intensity,  int level,  String roman,  double pgaMS2,  double pgvMS,  AxisPeaks maxAccMS2,  AxisPeaks maxVelMS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CsisAnalysis() when $default != null:
return $default(_that.available,_that.intensity,_that.level,_that.roman,_that.pgaMS2,_that.pgvMS,_that.maxAccMS2,_that.maxVelMS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool available,  double intensity,  int level,  String roman,  double pgaMS2,  double pgvMS,  AxisPeaks maxAccMS2,  AxisPeaks maxVelMS)  $default,) {final _that = this;
switch (_that) {
case _CsisAnalysis():
return $default(_that.available,_that.intensity,_that.level,_that.roman,_that.pgaMS2,_that.pgvMS,_that.maxAccMS2,_that.maxVelMS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool available,  double intensity,  int level,  String roman,  double pgaMS2,  double pgvMS,  AxisPeaks maxAccMS2,  AxisPeaks maxVelMS)?  $default,) {final _that = this;
switch (_that) {
case _CsisAnalysis() when $default != null:
return $default(_that.available,_that.intensity,_that.level,_that.roman,_that.pgaMS2,_that.pgvMS,_that.maxAccMS2,_that.maxVelMS);case _:
  return null;

}
}

}

/// @nodoc


class _CsisAnalysis implements CsisAnalysis {
  const _CsisAnalysis({required this.available, required this.intensity, required this.level, required this.roman, required this.pgaMS2, required this.pgvMS, required this.maxAccMS2, required this.maxVelMS});
  

@override final  bool available;
@override final  double intensity;
@override final  int level;
@override final  String roman;
@override final  double pgaMS2;
@override final  double pgvMS;
@override final  AxisPeaks maxAccMS2;
@override final  AxisPeaks maxVelMS;

/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CsisAnalysisCopyWith<_CsisAnalysis> get copyWith => __$CsisAnalysisCopyWithImpl<_CsisAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CsisAnalysis&&(identical(other.available, available) || other.available == available)&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.level, level) || other.level == level)&&(identical(other.roman, roman) || other.roman == roman)&&(identical(other.pgaMS2, pgaMS2) || other.pgaMS2 == pgaMS2)&&(identical(other.pgvMS, pgvMS) || other.pgvMS == pgvMS)&&(identical(other.maxAccMS2, maxAccMS2) || other.maxAccMS2 == maxAccMS2)&&(identical(other.maxVelMS, maxVelMS) || other.maxVelMS == maxVelMS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,available,intensity,level,roman,pgaMS2,pgvMS,maxAccMS2,maxVelMS);
}

@override
String toString() {
    return 'CsisAnalysis(available: $available, intensity: $intensity, level: $level, roman: $roman, pgaMS2: $pgaMS2, pgvMS: $pgvMS, maxAccMS2: $maxAccMS2, maxVelMS: $maxVelMS)';
}


}

/// @nodoc
abstract mixin class _$CsisAnalysisCopyWith<$Res> implements $CsisAnalysisCopyWith<$Res> {
  factory _$CsisAnalysisCopyWith(_CsisAnalysis value, $Res Function(_CsisAnalysis) _then) = __$CsisAnalysisCopyWithImpl;
@override @useResult
$Res call({
 bool available, double intensity, int level, String roman, double pgaMS2, double pgvMS, AxisPeaks maxAccMS2, AxisPeaks maxVelMS
});


@override $AxisPeaksCopyWith<$Res> get maxAccMS2;@override $AxisPeaksCopyWith<$Res> get maxVelMS;

}
/// @nodoc
class __$CsisAnalysisCopyWithImpl<$Res>
    implements _$CsisAnalysisCopyWith<$Res> {
  __$CsisAnalysisCopyWithImpl(this._self, this._then);

  final _CsisAnalysis _self;
  final $Res Function(_CsisAnalysis) _then;

/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? available = null,Object? intensity = null,Object? level = null,Object? roman = null,Object? pgaMS2 = null,Object? pgvMS = null,Object? maxAccMS2 = null,Object? maxVelMS = null,}) {
  return _then(_CsisAnalysis(
available: null == available ? _self.available : available // ignore: cast_nullable_to_non_nullable
as bool,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,roman: null == roman ? _self.roman : roman // ignore: cast_nullable_to_non_nullable
as String,pgaMS2: null == pgaMS2 ? _self.pgaMS2 : pgaMS2 // ignore: cast_nullable_to_non_nullable
as double,pgvMS: null == pgvMS ? _self.pgvMS : pgvMS // ignore: cast_nullable_to_non_nullable
as double,maxAccMS2: null == maxAccMS2 ? _self.maxAccMS2 : maxAccMS2 // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVelMS: null == maxVelMS ? _self.maxVelMS : maxVelMS // ignore: cast_nullable_to_non_nullable
as AxisPeaks,
  ));
}

/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAccMS2 {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAccMS2, (value) {
    return _then(_self.copyWith(maxAccMS2: value));
  });
}/// Create a copy of CsisAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVelMS {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVelMS, (value) {
    return _then(_self.copyWith(maxVelMS: value));
  });
}
}

/// @nodoc
mixin _$NiedAnalysis {

 double get pgaGal; double get pgvCmS; AxisPeaks get maxAcc; AxisPeaks get maxVel;
/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NiedAnalysisCopyWith<NiedAnalysis> get copyWith => _$NiedAnalysisCopyWithImpl<NiedAnalysis>(this as NiedAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NiedAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NiedAnalysis&&(identical(other.pgaGal, _this.pgaGal) || other.pgaGal == _this.pgaGal)&&(identical(other.pgvCmS, _this.pgvCmS) || other.pgvCmS == _this.pgvCmS)&&(identical(other.maxAcc, _this.maxAcc) || other.maxAcc == _this.maxAcc)&&(identical(other.maxVel, _this.maxVel) || other.maxVel == _this.maxVel));
}


@override
int get hashCode {
  final _this = this as NiedAnalysis;
  return Object.hash(runtimeType,_this.pgaGal,_this.pgvCmS,_this.maxAcc,_this.maxVel);
}

@override
String toString() {
  final _this = this as NiedAnalysis;
  return 'NiedAnalysis(pgaGal: ${_this.pgaGal}, pgvCmS: ${_this.pgvCmS}, maxAcc: ${_this.maxAcc}, maxVel: ${_this.maxVel})';
}


}

/// @nodoc
abstract mixin class $NiedAnalysisCopyWith<$Res>  {
  factory $NiedAnalysisCopyWith(NiedAnalysis value, $Res Function(NiedAnalysis) _then) = _$NiedAnalysisCopyWithImpl;
@useResult
$Res call({
 double pgaGal, double pgvCmS, AxisPeaks maxAcc, AxisPeaks maxVel
});


$AxisPeaksCopyWith<$Res> get maxAcc;$AxisPeaksCopyWith<$Res> get maxVel;

}
/// @nodoc
class _$NiedAnalysisCopyWithImpl<$Res>
    implements $NiedAnalysisCopyWith<$Res> {
  _$NiedAnalysisCopyWithImpl(this._self, this._then);

  final NiedAnalysis _self;
  final $Res Function(NiedAnalysis) _then;

/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pgaGal = null,Object? pgvCmS = null,Object? maxAcc = null,Object? maxVel = null,}) {
  return _then(NiedAnalysis(
pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,maxAcc: null == maxAcc ? _self.maxAcc : maxAcc // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVel: null == maxVel ? _self.maxVel : maxVel // ignore: cast_nullable_to_non_nullable
as AxisPeaks,
  ));
}
/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAcc {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAcc, (value) {
    return _then(_self.copyWith(maxAcc: value));
  });
}/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVel {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVel, (value) {
    return _then(_self.copyWith(maxVel: value));
  });
}
}


/// Adds pattern-matching-related methods to [NiedAnalysis].
extension NiedAnalysisPatterns on NiedAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NiedAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NiedAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NiedAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _NiedAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NiedAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _NiedAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double pgaGal,  double pgvCmS,  AxisPeaks maxAcc,  AxisPeaks maxVel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NiedAnalysis() when $default != null:
return $default(_that.pgaGal,_that.pgvCmS,_that.maxAcc,_that.maxVel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double pgaGal,  double pgvCmS,  AxisPeaks maxAcc,  AxisPeaks maxVel)  $default,) {final _that = this;
switch (_that) {
case _NiedAnalysis():
return $default(_that.pgaGal,_that.pgvCmS,_that.maxAcc,_that.maxVel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double pgaGal,  double pgvCmS,  AxisPeaks maxAcc,  AxisPeaks maxVel)?  $default,) {final _that = this;
switch (_that) {
case _NiedAnalysis() when $default != null:
return $default(_that.pgaGal,_that.pgvCmS,_that.maxAcc,_that.maxVel);case _:
  return null;

}
}

}

/// @nodoc


class _NiedAnalysis implements NiedAnalysis {
  const _NiedAnalysis({required this.pgaGal, required this.pgvCmS, required this.maxAcc, required this.maxVel});
  

@override final  double pgaGal;
@override final  double pgvCmS;
@override final  AxisPeaks maxAcc;
@override final  AxisPeaks maxVel;

/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NiedAnalysisCopyWith<_NiedAnalysis> get copyWith => __$NiedAnalysisCopyWithImpl<_NiedAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NiedAnalysis&&(identical(other.pgaGal, pgaGal) || other.pgaGal == pgaGal)&&(identical(other.pgvCmS, pgvCmS) || other.pgvCmS == pgvCmS)&&(identical(other.maxAcc, maxAcc) || other.maxAcc == maxAcc)&&(identical(other.maxVel, maxVel) || other.maxVel == maxVel));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pgaGal,pgvCmS,maxAcc,maxVel);
}

@override
String toString() {
    return 'NiedAnalysis(pgaGal: $pgaGal, pgvCmS: $pgvCmS, maxAcc: $maxAcc, maxVel: $maxVel)';
}


}

/// @nodoc
abstract mixin class _$NiedAnalysisCopyWith<$Res> implements $NiedAnalysisCopyWith<$Res> {
  factory _$NiedAnalysisCopyWith(_NiedAnalysis value, $Res Function(_NiedAnalysis) _then) = __$NiedAnalysisCopyWithImpl;
@override @useResult
$Res call({
 double pgaGal, double pgvCmS, AxisPeaks maxAcc, AxisPeaks maxVel
});


@override $AxisPeaksCopyWith<$Res> get maxAcc;@override $AxisPeaksCopyWith<$Res> get maxVel;

}
/// @nodoc
class __$NiedAnalysisCopyWithImpl<$Res>
    implements _$NiedAnalysisCopyWith<$Res> {
  __$NiedAnalysisCopyWithImpl(this._self, this._then);

  final _NiedAnalysis _self;
  final $Res Function(_NiedAnalysis) _then;

/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pgaGal = null,Object? pgvCmS = null,Object? maxAcc = null,Object? maxVel = null,}) {
  return _then(_NiedAnalysis(
pgaGal: null == pgaGal ? _self.pgaGal : pgaGal // ignore: cast_nullable_to_non_nullable
as double,pgvCmS: null == pgvCmS ? _self.pgvCmS : pgvCmS // ignore: cast_nullable_to_non_nullable
as double,maxAcc: null == maxAcc ? _self.maxAcc : maxAcc // ignore: cast_nullable_to_non_nullable
as AxisPeaks,maxVel: null == maxVel ? _self.maxVel : maxVel // ignore: cast_nullable_to_non_nullable
as AxisPeaks,
  ));
}

/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxAcc {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxAcc, (value) {
    return _then(_self.copyWith(maxAcc: value));
  });
}/// Create a copy of NiedAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get maxVel {
  
  return $AxisPeaksCopyWith<$Res>(_self.maxVel, (value) {
    return _then(_self.copyWith(maxVel: value));
  });
}
}

/// @nodoc
mixin _$MmiAnalysis {

 double get intensity; int get level; String get roman; double get fromPga; double get fromPgv;
/// Create a copy of MmiAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MmiAnalysisCopyWith<MmiAnalysis> get copyWith => _$MmiAnalysisCopyWithImpl<MmiAnalysis>(this as MmiAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MmiAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MmiAnalysis&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.roman, _this.roman) || other.roman == _this.roman)&&(identical(other.fromPga, _this.fromPga) || other.fromPga == _this.fromPga)&&(identical(other.fromPgv, _this.fromPgv) || other.fromPgv == _this.fromPgv));
}


@override
int get hashCode {
  final _this = this as MmiAnalysis;
  return Object.hash(runtimeType,_this.intensity,_this.level,_this.roman,_this.fromPga,_this.fromPgv);
}

@override
String toString() {
  final _this = this as MmiAnalysis;
  return 'MmiAnalysis(intensity: ${_this.intensity}, level: ${_this.level}, roman: ${_this.roman}, fromPga: ${_this.fromPga}, fromPgv: ${_this.fromPgv})';
}


}

/// @nodoc
abstract mixin class $MmiAnalysisCopyWith<$Res>  {
  factory $MmiAnalysisCopyWith(MmiAnalysis value, $Res Function(MmiAnalysis) _then) = _$MmiAnalysisCopyWithImpl;
@useResult
$Res call({
 double intensity, int level, String roman, double fromPga, double fromPgv
});




}
/// @nodoc
class _$MmiAnalysisCopyWithImpl<$Res>
    implements $MmiAnalysisCopyWith<$Res> {
  _$MmiAnalysisCopyWithImpl(this._self, this._then);

  final MmiAnalysis _self;
  final $Res Function(MmiAnalysis) _then;

/// Create a copy of MmiAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? intensity = null,Object? level = null,Object? roman = null,Object? fromPga = null,Object? fromPgv = null,}) {
  return _then(MmiAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,roman: null == roman ? _self.roman : roman // ignore: cast_nullable_to_non_nullable
as String,fromPga: null == fromPga ? _self.fromPga : fromPga // ignore: cast_nullable_to_non_nullable
as double,fromPgv: null == fromPgv ? _self.fromPgv : fromPgv // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [MmiAnalysis].
extension MmiAnalysisPatterns on MmiAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MmiAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MmiAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MmiAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _MmiAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MmiAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _MmiAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double intensity,  int level,  String roman,  double fromPga,  double fromPgv)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MmiAnalysis() when $default != null:
return $default(_that.intensity,_that.level,_that.roman,_that.fromPga,_that.fromPgv);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double intensity,  int level,  String roman,  double fromPga,  double fromPgv)  $default,) {final _that = this;
switch (_that) {
case _MmiAnalysis():
return $default(_that.intensity,_that.level,_that.roman,_that.fromPga,_that.fromPgv);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double intensity,  int level,  String roman,  double fromPga,  double fromPgv)?  $default,) {final _that = this;
switch (_that) {
case _MmiAnalysis() when $default != null:
return $default(_that.intensity,_that.level,_that.roman,_that.fromPga,_that.fromPgv);case _:
  return null;

}
}

}

/// @nodoc


class _MmiAnalysis implements MmiAnalysis {
  const _MmiAnalysis({required this.intensity, required this.level, required this.roman, required this.fromPga, required this.fromPgv});
  

@override final  double intensity;
@override final  int level;
@override final  String roman;
@override final  double fromPga;
@override final  double fromPgv;

/// Create a copy of MmiAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MmiAnalysisCopyWith<_MmiAnalysis> get copyWith => __$MmiAnalysisCopyWithImpl<_MmiAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MmiAnalysis&&(identical(other.intensity, intensity) || other.intensity == intensity)&&(identical(other.level, level) || other.level == level)&&(identical(other.roman, roman) || other.roman == roman)&&(identical(other.fromPga, fromPga) || other.fromPga == fromPga)&&(identical(other.fromPgv, fromPgv) || other.fromPgv == fromPgv));
}


@override
int get hashCode {
    return Object.hash(runtimeType,intensity,level,roman,fromPga,fromPgv);
}

@override
String toString() {
    return 'MmiAnalysis(intensity: $intensity, level: $level, roman: $roman, fromPga: $fromPga, fromPgv: $fromPgv)';
}


}

/// @nodoc
abstract mixin class _$MmiAnalysisCopyWith<$Res> implements $MmiAnalysisCopyWith<$Res> {
  factory _$MmiAnalysisCopyWith(_MmiAnalysis value, $Res Function(_MmiAnalysis) _then) = __$MmiAnalysisCopyWithImpl;
@override @useResult
$Res call({
 double intensity, int level, String roman, double fromPga, double fromPgv
});




}
/// @nodoc
class __$MmiAnalysisCopyWithImpl<$Res>
    implements _$MmiAnalysisCopyWith<$Res> {
  __$MmiAnalysisCopyWithImpl(this._self, this._then);

  final _MmiAnalysis _self;
  final $Res Function(_MmiAnalysis) _then;

/// Create a copy of MmiAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? intensity = null,Object? level = null,Object? roman = null,Object? fromPga = null,Object? fromPgv = null,}) {
  return _then(_MmiAnalysis(
intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as double,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,roman: null == roman ? _self.roman : roman // ignore: cast_nullable_to_non_nullable
as String,fromPga: null == fromPga ? _self.fromPga : fromPga // ignore: cast_nullable_to_non_nullable
as double,fromPgv: null == fromPgv ? _self.fromPgv : fromPgv // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$EngineeringMetrics {

 double get ariasTotalMS; AxisPeaks get ariasAxisMS; double get cavCmS; double get cavGS; AxisPeaks get cavAxisCmS; double get d5To95S; double get t5S; double get t75S; double get t95S; double get d5To75S; double get bracketed5GalS; double get bracketed005GS; double get rmsAccGal; AxisPeaks get dominantFreqHz; double? get hvsrF0Hz; double? get hvsrA0;
/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EngineeringMetricsCopyWith<EngineeringMetrics> get copyWith => _$EngineeringMetricsCopyWithImpl<EngineeringMetrics>(this as EngineeringMetrics, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EngineeringMetrics;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EngineeringMetrics&&(identical(other.ariasTotalMS, _this.ariasTotalMS) || other.ariasTotalMS == _this.ariasTotalMS)&&(identical(other.ariasAxisMS, _this.ariasAxisMS) || other.ariasAxisMS == _this.ariasAxisMS)&&(identical(other.cavCmS, _this.cavCmS) || other.cavCmS == _this.cavCmS)&&(identical(other.cavGS, _this.cavGS) || other.cavGS == _this.cavGS)&&(identical(other.cavAxisCmS, _this.cavAxisCmS) || other.cavAxisCmS == _this.cavAxisCmS)&&(identical(other.d5To95S, _this.d5To95S) || other.d5To95S == _this.d5To95S)&&(identical(other.t5S, _this.t5S) || other.t5S == _this.t5S)&&(identical(other.t75S, _this.t75S) || other.t75S == _this.t75S)&&(identical(other.t95S, _this.t95S) || other.t95S == _this.t95S)&&(identical(other.d5To75S, _this.d5To75S) || other.d5To75S == _this.d5To75S)&&(identical(other.bracketed5GalS, _this.bracketed5GalS) || other.bracketed5GalS == _this.bracketed5GalS)&&(identical(other.bracketed005GS, _this.bracketed005GS) || other.bracketed005GS == _this.bracketed005GS)&&(identical(other.rmsAccGal, _this.rmsAccGal) || other.rmsAccGal == _this.rmsAccGal)&&(identical(other.dominantFreqHz, _this.dominantFreqHz) || other.dominantFreqHz == _this.dominantFreqHz)&&(identical(other.hvsrF0Hz, _this.hvsrF0Hz) || other.hvsrF0Hz == _this.hvsrF0Hz)&&(identical(other.hvsrA0, _this.hvsrA0) || other.hvsrA0 == _this.hvsrA0));
}


@override
int get hashCode {
  final _this = this as EngineeringMetrics;
  return Object.hash(runtimeType,_this.ariasTotalMS,_this.ariasAxisMS,_this.cavCmS,_this.cavGS,_this.cavAxisCmS,_this.d5To95S,_this.t5S,_this.t75S,_this.t95S,_this.d5To75S,_this.bracketed5GalS,_this.bracketed005GS,_this.rmsAccGal,_this.dominantFreqHz,_this.hvsrF0Hz,_this.hvsrA0);
}

@override
String toString() {
  final _this = this as EngineeringMetrics;
  return 'EngineeringMetrics(ariasTotalMS: ${_this.ariasTotalMS}, ariasAxisMS: ${_this.ariasAxisMS}, cavCmS: ${_this.cavCmS}, cavGS: ${_this.cavGS}, cavAxisCmS: ${_this.cavAxisCmS}, d5To95S: ${_this.d5To95S}, t5S: ${_this.t5S}, t75S: ${_this.t75S}, t95S: ${_this.t95S}, d5To75S: ${_this.d5To75S}, bracketed5GalS: ${_this.bracketed5GalS}, bracketed005GS: ${_this.bracketed005GS}, rmsAccGal: ${_this.rmsAccGal}, dominantFreqHz: ${_this.dominantFreqHz}, hvsrF0Hz: ${_this.hvsrF0Hz}, hvsrA0: ${_this.hvsrA0})';
}


}

/// @nodoc
abstract mixin class $EngineeringMetricsCopyWith<$Res>  {
  factory $EngineeringMetricsCopyWith(EngineeringMetrics value, $Res Function(EngineeringMetrics) _then) = _$EngineeringMetricsCopyWithImpl;
@useResult
$Res call({
 double ariasTotalMS, AxisPeaks ariasAxisMS, double cavCmS, double cavGS, AxisPeaks cavAxisCmS, double d5To95S, double t5S, double t75S, double t95S, double d5To75S, double bracketed5GalS, double bracketed005GS, double rmsAccGal, AxisPeaks dominantFreqHz, double? hvsrF0Hz, double? hvsrA0
});


$AxisPeaksCopyWith<$Res> get ariasAxisMS;$AxisPeaksCopyWith<$Res> get cavAxisCmS;$AxisPeaksCopyWith<$Res> get dominantFreqHz;

}
/// @nodoc
class _$EngineeringMetricsCopyWithImpl<$Res>
    implements $EngineeringMetricsCopyWith<$Res> {
  _$EngineeringMetricsCopyWithImpl(this._self, this._then);

  final EngineeringMetrics _self;
  final $Res Function(EngineeringMetrics) _then;

/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ariasTotalMS = null,Object? ariasAxisMS = null,Object? cavCmS = null,Object? cavGS = null,Object? cavAxisCmS = null,Object? d5To95S = null,Object? t5S = null,Object? t75S = null,Object? t95S = null,Object? d5To75S = null,Object? bracketed5GalS = null,Object? bracketed005GS = null,Object? rmsAccGal = null,Object? dominantFreqHz = null,Object? hvsrF0Hz = freezed,Object? hvsrA0 = freezed,}) {
  return _then(EngineeringMetrics(
ariasTotalMS: null == ariasTotalMS ? _self.ariasTotalMS : ariasTotalMS // ignore: cast_nullable_to_non_nullable
as double,ariasAxisMS: null == ariasAxisMS ? _self.ariasAxisMS : ariasAxisMS // ignore: cast_nullable_to_non_nullable
as AxisPeaks,cavCmS: null == cavCmS ? _self.cavCmS : cavCmS // ignore: cast_nullable_to_non_nullable
as double,cavGS: null == cavGS ? _self.cavGS : cavGS // ignore: cast_nullable_to_non_nullable
as double,cavAxisCmS: null == cavAxisCmS ? _self.cavAxisCmS : cavAxisCmS // ignore: cast_nullable_to_non_nullable
as AxisPeaks,d5To95S: null == d5To95S ? _self.d5To95S : d5To95S // ignore: cast_nullable_to_non_nullable
as double,t5S: null == t5S ? _self.t5S : t5S // ignore: cast_nullable_to_non_nullable
as double,t75S: null == t75S ? _self.t75S : t75S // ignore: cast_nullable_to_non_nullable
as double,t95S: null == t95S ? _self.t95S : t95S // ignore: cast_nullable_to_non_nullable
as double,d5To75S: null == d5To75S ? _self.d5To75S : d5To75S // ignore: cast_nullable_to_non_nullable
as double,bracketed5GalS: null == bracketed5GalS ? _self.bracketed5GalS : bracketed5GalS // ignore: cast_nullable_to_non_nullable
as double,bracketed005GS: null == bracketed005GS ? _self.bracketed005GS : bracketed005GS // ignore: cast_nullable_to_non_nullable
as double,rmsAccGal: null == rmsAccGal ? _self.rmsAccGal : rmsAccGal // ignore: cast_nullable_to_non_nullable
as double,dominantFreqHz: null == dominantFreqHz ? _self.dominantFreqHz : dominantFreqHz // ignore: cast_nullable_to_non_nullable
as AxisPeaks,hvsrF0Hz: freezed == hvsrF0Hz ? _self.hvsrF0Hz : hvsrF0Hz // ignore: cast_nullable_to_non_nullable
as double?,hvsrA0: freezed == hvsrA0 ? _self.hvsrA0 : hvsrA0 // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get ariasAxisMS {
  
  return $AxisPeaksCopyWith<$Res>(_self.ariasAxisMS, (value) {
    return _then(_self.copyWith(ariasAxisMS: value));
  });
}/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get cavAxisCmS {
  
  return $AxisPeaksCopyWith<$Res>(_self.cavAxisCmS, (value) {
    return _then(_self.copyWith(cavAxisCmS: value));
  });
}/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get dominantFreqHz {
  
  return $AxisPeaksCopyWith<$Res>(_self.dominantFreqHz, (value) {
    return _then(_self.copyWith(dominantFreqHz: value));
  });
}
}


/// Adds pattern-matching-related methods to [EngineeringMetrics].
extension EngineeringMetricsPatterns on EngineeringMetrics {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EngineeringMetrics value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EngineeringMetrics() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EngineeringMetrics value)  $default,){
final _that = this;
switch (_that) {
case _EngineeringMetrics():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EngineeringMetrics value)?  $default,){
final _that = this;
switch (_that) {
case _EngineeringMetrics() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double ariasTotalMS,  AxisPeaks ariasAxisMS,  double cavCmS,  double cavGS,  AxisPeaks cavAxisCmS,  double d5To95S,  double t5S,  double t75S,  double t95S,  double d5To75S,  double bracketed5GalS,  double bracketed005GS,  double rmsAccGal,  AxisPeaks dominantFreqHz,  double? hvsrF0Hz,  double? hvsrA0)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EngineeringMetrics() when $default != null:
return $default(_that.ariasTotalMS,_that.ariasAxisMS,_that.cavCmS,_that.cavGS,_that.cavAxisCmS,_that.d5To95S,_that.t5S,_that.t75S,_that.t95S,_that.d5To75S,_that.bracketed5GalS,_that.bracketed005GS,_that.rmsAccGal,_that.dominantFreqHz,_that.hvsrF0Hz,_that.hvsrA0);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double ariasTotalMS,  AxisPeaks ariasAxisMS,  double cavCmS,  double cavGS,  AxisPeaks cavAxisCmS,  double d5To95S,  double t5S,  double t75S,  double t95S,  double d5To75S,  double bracketed5GalS,  double bracketed005GS,  double rmsAccGal,  AxisPeaks dominantFreqHz,  double? hvsrF0Hz,  double? hvsrA0)  $default,) {final _that = this;
switch (_that) {
case _EngineeringMetrics():
return $default(_that.ariasTotalMS,_that.ariasAxisMS,_that.cavCmS,_that.cavGS,_that.cavAxisCmS,_that.d5To95S,_that.t5S,_that.t75S,_that.t95S,_that.d5To75S,_that.bracketed5GalS,_that.bracketed005GS,_that.rmsAccGal,_that.dominantFreqHz,_that.hvsrF0Hz,_that.hvsrA0);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double ariasTotalMS,  AxisPeaks ariasAxisMS,  double cavCmS,  double cavGS,  AxisPeaks cavAxisCmS,  double d5To95S,  double t5S,  double t75S,  double t95S,  double d5To75S,  double bracketed5GalS,  double bracketed005GS,  double rmsAccGal,  AxisPeaks dominantFreqHz,  double? hvsrF0Hz,  double? hvsrA0)?  $default,) {final _that = this;
switch (_that) {
case _EngineeringMetrics() when $default != null:
return $default(_that.ariasTotalMS,_that.ariasAxisMS,_that.cavCmS,_that.cavGS,_that.cavAxisCmS,_that.d5To95S,_that.t5S,_that.t75S,_that.t95S,_that.d5To75S,_that.bracketed5GalS,_that.bracketed005GS,_that.rmsAccGal,_that.dominantFreqHz,_that.hvsrF0Hz,_that.hvsrA0);case _:
  return null;

}
}

}

/// @nodoc


class _EngineeringMetrics implements EngineeringMetrics {
  const _EngineeringMetrics({required this.ariasTotalMS, required this.ariasAxisMS, required this.cavCmS, required this.cavGS, required this.cavAxisCmS, required this.d5To95S, required this.t5S, required this.t75S, required this.t95S, required this.d5To75S, required this.bracketed5GalS, required this.bracketed005GS, required this.rmsAccGal, required this.dominantFreqHz, required this.hvsrF0Hz, required this.hvsrA0});
  

@override final  double ariasTotalMS;
@override final  AxisPeaks ariasAxisMS;
@override final  double cavCmS;
@override final  double cavGS;
@override final  AxisPeaks cavAxisCmS;
@override final  double d5To95S;
@override final  double t5S;
@override final  double t75S;
@override final  double t95S;
@override final  double d5To75S;
@override final  double bracketed5GalS;
@override final  double bracketed005GS;
@override final  double rmsAccGal;
@override final  AxisPeaks dominantFreqHz;
@override final  double? hvsrF0Hz;
@override final  double? hvsrA0;

/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EngineeringMetricsCopyWith<_EngineeringMetrics> get copyWith => __$EngineeringMetricsCopyWithImpl<_EngineeringMetrics>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EngineeringMetrics&&(identical(other.ariasTotalMS, ariasTotalMS) || other.ariasTotalMS == ariasTotalMS)&&(identical(other.ariasAxisMS, ariasAxisMS) || other.ariasAxisMS == ariasAxisMS)&&(identical(other.cavCmS, cavCmS) || other.cavCmS == cavCmS)&&(identical(other.cavGS, cavGS) || other.cavGS == cavGS)&&(identical(other.cavAxisCmS, cavAxisCmS) || other.cavAxisCmS == cavAxisCmS)&&(identical(other.d5To95S, d5To95S) || other.d5To95S == d5To95S)&&(identical(other.t5S, t5S) || other.t5S == t5S)&&(identical(other.t75S, t75S) || other.t75S == t75S)&&(identical(other.t95S, t95S) || other.t95S == t95S)&&(identical(other.d5To75S, d5To75S) || other.d5To75S == d5To75S)&&(identical(other.bracketed5GalS, bracketed5GalS) || other.bracketed5GalS == bracketed5GalS)&&(identical(other.bracketed005GS, bracketed005GS) || other.bracketed005GS == bracketed005GS)&&(identical(other.rmsAccGal, rmsAccGal) || other.rmsAccGal == rmsAccGal)&&(identical(other.dominantFreqHz, dominantFreqHz) || other.dominantFreqHz == dominantFreqHz)&&(identical(other.hvsrF0Hz, hvsrF0Hz) || other.hvsrF0Hz == hvsrF0Hz)&&(identical(other.hvsrA0, hvsrA0) || other.hvsrA0 == hvsrA0));
}


@override
int get hashCode {
    return Object.hash(runtimeType,ariasTotalMS,ariasAxisMS,cavCmS,cavGS,cavAxisCmS,d5To95S,t5S,t75S,t95S,d5To75S,bracketed5GalS,bracketed005GS,rmsAccGal,dominantFreqHz,hvsrF0Hz,hvsrA0);
}

@override
String toString() {
    return 'EngineeringMetrics(ariasTotalMS: $ariasTotalMS, ariasAxisMS: $ariasAxisMS, cavCmS: $cavCmS, cavGS: $cavGS, cavAxisCmS: $cavAxisCmS, d5To95S: $d5To95S, t5S: $t5S, t75S: $t75S, t95S: $t95S, d5To75S: $d5To75S, bracketed5GalS: $bracketed5GalS, bracketed005GS: $bracketed005GS, rmsAccGal: $rmsAccGal, dominantFreqHz: $dominantFreqHz, hvsrF0Hz: $hvsrF0Hz, hvsrA0: $hvsrA0)';
}


}

/// @nodoc
abstract mixin class _$EngineeringMetricsCopyWith<$Res> implements $EngineeringMetricsCopyWith<$Res> {
  factory _$EngineeringMetricsCopyWith(_EngineeringMetrics value, $Res Function(_EngineeringMetrics) _then) = __$EngineeringMetricsCopyWithImpl;
@override @useResult
$Res call({
 double ariasTotalMS, AxisPeaks ariasAxisMS, double cavCmS, double cavGS, AxisPeaks cavAxisCmS, double d5To95S, double t5S, double t75S, double t95S, double d5To75S, double bracketed5GalS, double bracketed005GS, double rmsAccGal, AxisPeaks dominantFreqHz, double? hvsrF0Hz, double? hvsrA0
});


@override $AxisPeaksCopyWith<$Res> get ariasAxisMS;@override $AxisPeaksCopyWith<$Res> get cavAxisCmS;@override $AxisPeaksCopyWith<$Res> get dominantFreqHz;

}
/// @nodoc
class __$EngineeringMetricsCopyWithImpl<$Res>
    implements _$EngineeringMetricsCopyWith<$Res> {
  __$EngineeringMetricsCopyWithImpl(this._self, this._then);

  final _EngineeringMetrics _self;
  final $Res Function(_EngineeringMetrics) _then;

/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ariasTotalMS = null,Object? ariasAxisMS = null,Object? cavCmS = null,Object? cavGS = null,Object? cavAxisCmS = null,Object? d5To95S = null,Object? t5S = null,Object? t75S = null,Object? t95S = null,Object? d5To75S = null,Object? bracketed5GalS = null,Object? bracketed005GS = null,Object? rmsAccGal = null,Object? dominantFreqHz = null,Object? hvsrF0Hz = freezed,Object? hvsrA0 = freezed,}) {
  return _then(_EngineeringMetrics(
ariasTotalMS: null == ariasTotalMS ? _self.ariasTotalMS : ariasTotalMS // ignore: cast_nullable_to_non_nullable
as double,ariasAxisMS: null == ariasAxisMS ? _self.ariasAxisMS : ariasAxisMS // ignore: cast_nullable_to_non_nullable
as AxisPeaks,cavCmS: null == cavCmS ? _self.cavCmS : cavCmS // ignore: cast_nullable_to_non_nullable
as double,cavGS: null == cavGS ? _self.cavGS : cavGS // ignore: cast_nullable_to_non_nullable
as double,cavAxisCmS: null == cavAxisCmS ? _self.cavAxisCmS : cavAxisCmS // ignore: cast_nullable_to_non_nullable
as AxisPeaks,d5To95S: null == d5To95S ? _self.d5To95S : d5To95S // ignore: cast_nullable_to_non_nullable
as double,t5S: null == t5S ? _self.t5S : t5S // ignore: cast_nullable_to_non_nullable
as double,t75S: null == t75S ? _self.t75S : t75S // ignore: cast_nullable_to_non_nullable
as double,t95S: null == t95S ? _self.t95S : t95S // ignore: cast_nullable_to_non_nullable
as double,d5To75S: null == d5To75S ? _self.d5To75S : d5To75S // ignore: cast_nullable_to_non_nullable
as double,bracketed5GalS: null == bracketed5GalS ? _self.bracketed5GalS : bracketed5GalS // ignore: cast_nullable_to_non_nullable
as double,bracketed005GS: null == bracketed005GS ? _self.bracketed005GS : bracketed005GS // ignore: cast_nullable_to_non_nullable
as double,rmsAccGal: null == rmsAccGal ? _self.rmsAccGal : rmsAccGal // ignore: cast_nullable_to_non_nullable
as double,dominantFreqHz: null == dominantFreqHz ? _self.dominantFreqHz : dominantFreqHz // ignore: cast_nullable_to_non_nullable
as AxisPeaks,hvsrF0Hz: freezed == hvsrF0Hz ? _self.hvsrF0Hz : hvsrF0Hz // ignore: cast_nullable_to_non_nullable
as double?,hvsrA0: freezed == hvsrA0 ? _self.hvsrA0 : hvsrA0 // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get ariasAxisMS {
  
  return $AxisPeaksCopyWith<$Res>(_self.ariasAxisMS, (value) {
    return _then(_self.copyWith(ariasAxisMS: value));
  });
}/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get cavAxisCmS {
  
  return $AxisPeaksCopyWith<$Res>(_self.cavAxisCmS, (value) {
    return _then(_self.copyWith(cavAxisCmS: value));
  });
}/// Create a copy of EngineeringMetrics
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AxisPeaksCopyWith<$Res> get dominantFreqHz {
  
  return $AxisPeaksCopyWith<$Res>(_self.dominantFreqHz, (value) {
    return _then(_self.copyWith(dominantFreqHz: value));
  });
}
}

/// @nodoc
mixin _$PlotSeries {

 List<double> get tS; List<double> get ns; List<double> get ew; List<double> get ud;
/// Create a copy of PlotSeries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlotSeriesCopyWith<PlotSeries> get copyWith => _$PlotSeriesCopyWithImpl<PlotSeries>(this as PlotSeries, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PlotSeries;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlotSeries&&const DeepCollectionEquality().equals(other.tS, _this.tS)&&const DeepCollectionEquality().equals(other.ns, _this.ns)&&const DeepCollectionEquality().equals(other.ew, _this.ew)&&const DeepCollectionEquality().equals(other.ud, _this.ud));
}


@override
int get hashCode {
  final _this = this as PlotSeries;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tS),const DeepCollectionEquality().hash(_this.ns),const DeepCollectionEquality().hash(_this.ew),const DeepCollectionEquality().hash(_this.ud));
}

@override
String toString() {
  final _this = this as PlotSeries;
  return 'PlotSeries(tS: ${_this.tS}, ns: ${_this.ns}, ew: ${_this.ew}, ud: ${_this.ud})';
}


}

/// @nodoc
abstract mixin class $PlotSeriesCopyWith<$Res>  {
  factory $PlotSeriesCopyWith(PlotSeries value, $Res Function(PlotSeries) _then) = _$PlotSeriesCopyWithImpl;
@useResult
$Res call({
 List<double> tS, List<double> ns, List<double> ew, List<double> ud
});




}
/// @nodoc
class _$PlotSeriesCopyWithImpl<$Res>
    implements $PlotSeriesCopyWith<$Res> {
  _$PlotSeriesCopyWithImpl(this._self, this._then);

  final PlotSeries _self;
  final $Res Function(PlotSeries) _then;

/// Create a copy of PlotSeries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tS = null,Object? ns = null,Object? ew = null,Object? ud = null,}) {
  return _then(PlotSeries(
tS: null == tS ? _self.tS : tS // ignore: cast_nullable_to_non_nullable
as List<double>,ns: null == ns ? _self.ns : ns // ignore: cast_nullable_to_non_nullable
as List<double>,ew: null == ew ? _self.ew : ew // ignore: cast_nullable_to_non_nullable
as List<double>,ud: null == ud ? _self.ud : ud // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlotSeries].
extension PlotSeriesPatterns on PlotSeries {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlotSeries value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlotSeries() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlotSeries value)  $default,){
final _that = this;
switch (_that) {
case _PlotSeries():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlotSeries value)?  $default,){
final _that = this;
switch (_that) {
case _PlotSeries() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<double> tS,  List<double> ns,  List<double> ew,  List<double> ud)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlotSeries() when $default != null:
return $default(_that.tS,_that.ns,_that.ew,_that.ud);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<double> tS,  List<double> ns,  List<double> ew,  List<double> ud)  $default,) {final _that = this;
switch (_that) {
case _PlotSeries():
return $default(_that.tS,_that.ns,_that.ew,_that.ud);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<double> tS,  List<double> ns,  List<double> ew,  List<double> ud)?  $default,) {final _that = this;
switch (_that) {
case _PlotSeries() when $default != null:
return $default(_that.tS,_that.ns,_that.ew,_that.ud);case _:
  return null;

}
}

}

/// @nodoc


class _PlotSeries implements PlotSeries {
  const _PlotSeries({this.tS = const <double>[], this.ns = const <double>[], this.ew = const <double>[], this.ud = const <double>[]});
  

@override@JsonKey() final  List<double> tS;
@override@JsonKey() final  List<double> ns;
@override@JsonKey() final  List<double> ew;
@override@JsonKey() final  List<double> ud;

/// Create a copy of PlotSeries
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlotSeriesCopyWith<_PlotSeries> get copyWith => __$PlotSeriesCopyWithImpl<_PlotSeries>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlotSeries&&const DeepCollectionEquality().equals(other.tS, tS)&&const DeepCollectionEquality().equals(other.ns, ns)&&const DeepCollectionEquality().equals(other.ew, ew)&&const DeepCollectionEquality().equals(other.ud, ud));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(tS),const DeepCollectionEquality().hash(ns),const DeepCollectionEquality().hash(ew),const DeepCollectionEquality().hash(ud));
}

@override
String toString() {
    return 'PlotSeries(tS: $tS, ns: $ns, ew: $ew, ud: $ud)';
}


}

/// @nodoc
abstract mixin class _$PlotSeriesCopyWith<$Res> implements $PlotSeriesCopyWith<$Res> {
  factory _$PlotSeriesCopyWith(_PlotSeries value, $Res Function(_PlotSeries) _then) = __$PlotSeriesCopyWithImpl;
@override @useResult
$Res call({
 List<double> tS, List<double> ns, List<double> ew, List<double> ud
});




}
/// @nodoc
class __$PlotSeriesCopyWithImpl<$Res>
    implements _$PlotSeriesCopyWith<$Res> {
  __$PlotSeriesCopyWithImpl(this._self, this._then);

  final _PlotSeries _self;
  final $Res Function(_PlotSeries) _then;

/// Create a copy of PlotSeries
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tS = null,Object? ns = null,Object? ew = null,Object? ud = null,}) {
  return _then(_PlotSeries(
tS: null == tS ? _self.tS : tS // ignore: cast_nullable_to_non_nullable
as List<double>,ns: null == ns ? _self.ns : ns // ignore: cast_nullable_to_non_nullable
as List<double>,ew: null == ew ? _self.ew : ew // ignore: cast_nullable_to_non_nullable
as List<double>,ud: null == ud ? _self.ud : ud // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

/// @nodoc
mixin _$ScalarSeries {

 List<double> get tS; List<double> get values;
/// Create a copy of ScalarSeries
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<ScalarSeries> get copyWith => _$ScalarSeriesCopyWithImpl<ScalarSeries>(this as ScalarSeries, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ScalarSeries;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ScalarSeries&&const DeepCollectionEquality().equals(other.tS, _this.tS)&&const DeepCollectionEquality().equals(other.values, _this.values));
}


@override
int get hashCode {
  final _this = this as ScalarSeries;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.tS),const DeepCollectionEquality().hash(_this.values));
}

@override
String toString() {
  final _this = this as ScalarSeries;
  return 'ScalarSeries(tS: ${_this.tS}, values: ${_this.values})';
}


}

/// @nodoc
abstract mixin class $ScalarSeriesCopyWith<$Res>  {
  factory $ScalarSeriesCopyWith(ScalarSeries value, $Res Function(ScalarSeries) _then) = _$ScalarSeriesCopyWithImpl;
@useResult
$Res call({
 List<double> tS, List<double> values
});




}
/// @nodoc
class _$ScalarSeriesCopyWithImpl<$Res>
    implements $ScalarSeriesCopyWith<$Res> {
  _$ScalarSeriesCopyWithImpl(this._self, this._then);

  final ScalarSeries _self;
  final $Res Function(ScalarSeries) _then;

/// Create a copy of ScalarSeries
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tS = null,Object? values = null,}) {
  return _then(ScalarSeries(
tS: null == tS ? _self.tS : tS // ignore: cast_nullable_to_non_nullable
as List<double>,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [ScalarSeries].
extension ScalarSeriesPatterns on ScalarSeries {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ScalarSeries value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ScalarSeries() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ScalarSeries value)  $default,){
final _that = this;
switch (_that) {
case _ScalarSeries():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ScalarSeries value)?  $default,){
final _that = this;
switch (_that) {
case _ScalarSeries() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<double> tS,  List<double> values)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ScalarSeries() when $default != null:
return $default(_that.tS,_that.values);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<double> tS,  List<double> values)  $default,) {final _that = this;
switch (_that) {
case _ScalarSeries():
return $default(_that.tS,_that.values);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<double> tS,  List<double> values)?  $default,) {final _that = this;
switch (_that) {
case _ScalarSeries() when $default != null:
return $default(_that.tS,_that.values);case _:
  return null;

}
}

}

/// @nodoc


class _ScalarSeries implements ScalarSeries {
  const _ScalarSeries({this.tS = const <double>[], this.values = const <double>[]});
  

@override@JsonKey() final  List<double> tS;
@override@JsonKey() final  List<double> values;

/// Create a copy of ScalarSeries
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ScalarSeriesCopyWith<_ScalarSeries> get copyWith => __$ScalarSeriesCopyWithImpl<_ScalarSeries>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ScalarSeries&&const DeepCollectionEquality().equals(other.tS, tS)&&const DeepCollectionEquality().equals(other.values, values));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(tS),const DeepCollectionEquality().hash(values));
}

@override
String toString() {
    return 'ScalarSeries(tS: $tS, values: $values)';
}


}

/// @nodoc
abstract mixin class _$ScalarSeriesCopyWith<$Res> implements $ScalarSeriesCopyWith<$Res> {
  factory _$ScalarSeriesCopyWith(_ScalarSeries value, $Res Function(_ScalarSeries) _then) = __$ScalarSeriesCopyWithImpl;
@override @useResult
$Res call({
 List<double> tS, List<double> values
});




}
/// @nodoc
class __$ScalarSeriesCopyWithImpl<$Res>
    implements _$ScalarSeriesCopyWith<$Res> {
  __$ScalarSeriesCopyWithImpl(this._self, this._then);

  final _ScalarSeries _self;
  final $Res Function(_ScalarSeries) _then;

/// Create a copy of ScalarSeries
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tS = null,Object? values = null,}) {
  return _then(_ScalarSeries(
tS: null == tS ? _self.tS : tS // ignore: cast_nullable_to_non_nullable
as List<double>,values: null == values ? _self.values : values // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

/// @nodoc
mixin _$FourierData {

 List<double> get freqHz; List<double> get ns; List<double> get ew; List<double> get ud; List<double> get hvsr;
/// Create a copy of FourierData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FourierDataCopyWith<FourierData> get copyWith => _$FourierDataCopyWithImpl<FourierData>(this as FourierData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as FourierData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FourierData&&const DeepCollectionEquality().equals(other.freqHz, _this.freqHz)&&const DeepCollectionEquality().equals(other.ns, _this.ns)&&const DeepCollectionEquality().equals(other.ew, _this.ew)&&const DeepCollectionEquality().equals(other.ud, _this.ud)&&const DeepCollectionEquality().equals(other.hvsr, _this.hvsr));
}


@override
int get hashCode {
  final _this = this as FourierData;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.freqHz),const DeepCollectionEquality().hash(_this.ns),const DeepCollectionEquality().hash(_this.ew),const DeepCollectionEquality().hash(_this.ud),const DeepCollectionEquality().hash(_this.hvsr));
}

@override
String toString() {
  final _this = this as FourierData;
  return 'FourierData(freqHz: ${_this.freqHz}, ns: ${_this.ns}, ew: ${_this.ew}, ud: ${_this.ud}, hvsr: ${_this.hvsr})';
}


}

/// @nodoc
abstract mixin class $FourierDataCopyWith<$Res>  {
  factory $FourierDataCopyWith(FourierData value, $Res Function(FourierData) _then) = _$FourierDataCopyWithImpl;
@useResult
$Res call({
 List<double> freqHz, List<double> ns, List<double> ew, List<double> ud, List<double> hvsr
});




}
/// @nodoc
class _$FourierDataCopyWithImpl<$Res>
    implements $FourierDataCopyWith<$Res> {
  _$FourierDataCopyWithImpl(this._self, this._then);

  final FourierData _self;
  final $Res Function(FourierData) _then;

/// Create a copy of FourierData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? freqHz = null,Object? ns = null,Object? ew = null,Object? ud = null,Object? hvsr = null,}) {
  return _then(FourierData(
freqHz: null == freqHz ? _self.freqHz : freqHz // ignore: cast_nullable_to_non_nullable
as List<double>,ns: null == ns ? _self.ns : ns // ignore: cast_nullable_to_non_nullable
as List<double>,ew: null == ew ? _self.ew : ew // ignore: cast_nullable_to_non_nullable
as List<double>,ud: null == ud ? _self.ud : ud // ignore: cast_nullable_to_non_nullable
as List<double>,hvsr: null == hvsr ? _self.hvsr : hvsr // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [FourierData].
extension FourierDataPatterns on FourierData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FourierData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FourierData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FourierData value)  $default,){
final _that = this;
switch (_that) {
case _FourierData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FourierData value)?  $default,){
final _that = this;
switch (_that) {
case _FourierData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<double> freqHz,  List<double> ns,  List<double> ew,  List<double> ud,  List<double> hvsr)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FourierData() when $default != null:
return $default(_that.freqHz,_that.ns,_that.ew,_that.ud,_that.hvsr);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<double> freqHz,  List<double> ns,  List<double> ew,  List<double> ud,  List<double> hvsr)  $default,) {final _that = this;
switch (_that) {
case _FourierData():
return $default(_that.freqHz,_that.ns,_that.ew,_that.ud,_that.hvsr);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<double> freqHz,  List<double> ns,  List<double> ew,  List<double> ud,  List<double> hvsr)?  $default,) {final _that = this;
switch (_that) {
case _FourierData() when $default != null:
return $default(_that.freqHz,_that.ns,_that.ew,_that.ud,_that.hvsr);case _:
  return null;

}
}

}

/// @nodoc


class _FourierData implements FourierData {
  const _FourierData({this.freqHz = const <double>[], this.ns = const <double>[], this.ew = const <double>[], this.ud = const <double>[], this.hvsr = const <double>[]});
  

@override@JsonKey() final  List<double> freqHz;
@override@JsonKey() final  List<double> ns;
@override@JsonKey() final  List<double> ew;
@override@JsonKey() final  List<double> ud;
@override@JsonKey() final  List<double> hvsr;

/// Create a copy of FourierData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FourierDataCopyWith<_FourierData> get copyWith => __$FourierDataCopyWithImpl<_FourierData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FourierData&&const DeepCollectionEquality().equals(other.freqHz, freqHz)&&const DeepCollectionEquality().equals(other.ns, ns)&&const DeepCollectionEquality().equals(other.ew, ew)&&const DeepCollectionEquality().equals(other.ud, ud)&&const DeepCollectionEquality().equals(other.hvsr, hvsr));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(freqHz),const DeepCollectionEquality().hash(ns),const DeepCollectionEquality().hash(ew),const DeepCollectionEquality().hash(ud),const DeepCollectionEquality().hash(hvsr));
}

@override
String toString() {
    return 'FourierData(freqHz: $freqHz, ns: $ns, ew: $ew, ud: $ud, hvsr: $hvsr)';
}


}

/// @nodoc
abstract mixin class _$FourierDataCopyWith<$Res> implements $FourierDataCopyWith<$Res> {
  factory _$FourierDataCopyWith(_FourierData value, $Res Function(_FourierData) _then) = __$FourierDataCopyWithImpl;
@override @useResult
$Res call({
 List<double> freqHz, List<double> ns, List<double> ew, List<double> ud, List<double> hvsr
});




}
/// @nodoc
class __$FourierDataCopyWithImpl<$Res>
    implements _$FourierDataCopyWith<$Res> {
  __$FourierDataCopyWithImpl(this._self, this._then);

  final _FourierData _self;
  final $Res Function(_FourierData) _then;

/// Create a copy of FourierData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? freqHz = null,Object? ns = null,Object? ew = null,Object? ud = null,Object? hvsr = null,}) {
  return _then(_FourierData(
freqHz: null == freqHz ? _self.freqHz : freqHz // ignore: cast_nullable_to_non_nullable
as List<double>,ns: null == ns ? _self.ns : ns // ignore: cast_nullable_to_non_nullable
as List<double>,ew: null == ew ? _self.ew : ew // ignore: cast_nullable_to_non_nullable
as List<double>,ud: null == ud ? _self.ud : ud // ignore: cast_nullable_to_non_nullable
as List<double>,hvsr: null == hvsr ? _self.hvsr : hvsr // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

/// @nodoc
mixin _$ResponseSpectraData {

 List<double> get periodsS; List<double> get svNs; List<double> get svEw; List<double> get svUd; List<double> get svH; List<double> get saNsGal; List<double> get saEwGal; List<double> get saUdGal; List<double> get saHGal;
/// Create a copy of ResponseSpectraData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseSpectraDataCopyWith<ResponseSpectraData> get copyWith => _$ResponseSpectraDataCopyWithImpl<ResponseSpectraData>(this as ResponseSpectraData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResponseSpectraData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponseSpectraData&&const DeepCollectionEquality().equals(other.periodsS, _this.periodsS)&&const DeepCollectionEquality().equals(other.svNs, _this.svNs)&&const DeepCollectionEquality().equals(other.svEw, _this.svEw)&&const DeepCollectionEquality().equals(other.svUd, _this.svUd)&&const DeepCollectionEquality().equals(other.svH, _this.svH)&&const DeepCollectionEquality().equals(other.saNsGal, _this.saNsGal)&&const DeepCollectionEquality().equals(other.saEwGal, _this.saEwGal)&&const DeepCollectionEquality().equals(other.saUdGal, _this.saUdGal)&&const DeepCollectionEquality().equals(other.saHGal, _this.saHGal));
}


@override
int get hashCode {
  final _this = this as ResponseSpectraData;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.periodsS),const DeepCollectionEquality().hash(_this.svNs),const DeepCollectionEquality().hash(_this.svEw),const DeepCollectionEquality().hash(_this.svUd),const DeepCollectionEquality().hash(_this.svH),const DeepCollectionEquality().hash(_this.saNsGal),const DeepCollectionEquality().hash(_this.saEwGal),const DeepCollectionEquality().hash(_this.saUdGal),const DeepCollectionEquality().hash(_this.saHGal));
}

@override
String toString() {
  final _this = this as ResponseSpectraData;
  return 'ResponseSpectraData(periodsS: ${_this.periodsS}, svNs: ${_this.svNs}, svEw: ${_this.svEw}, svUd: ${_this.svUd}, svH: ${_this.svH}, saNsGal: ${_this.saNsGal}, saEwGal: ${_this.saEwGal}, saUdGal: ${_this.saUdGal}, saHGal: ${_this.saHGal})';
}


}

/// @nodoc
abstract mixin class $ResponseSpectraDataCopyWith<$Res>  {
  factory $ResponseSpectraDataCopyWith(ResponseSpectraData value, $Res Function(ResponseSpectraData) _then) = _$ResponseSpectraDataCopyWithImpl;
@useResult
$Res call({
 List<double> periodsS, List<double> svNs, List<double> svEw, List<double> svUd, List<double> svH, List<double> saNsGal, List<double> saEwGal, List<double> saUdGal, List<double> saHGal
});




}
/// @nodoc
class _$ResponseSpectraDataCopyWithImpl<$Res>
    implements $ResponseSpectraDataCopyWith<$Res> {
  _$ResponseSpectraDataCopyWithImpl(this._self, this._then);

  final ResponseSpectraData _self;
  final $Res Function(ResponseSpectraData) _then;

/// Create a copy of ResponseSpectraData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? periodsS = null,Object? svNs = null,Object? svEw = null,Object? svUd = null,Object? svH = null,Object? saNsGal = null,Object? saEwGal = null,Object? saUdGal = null,Object? saHGal = null,}) {
  return _then(ResponseSpectraData(
periodsS: null == periodsS ? _self.periodsS : periodsS // ignore: cast_nullable_to_non_nullable
as List<double>,svNs: null == svNs ? _self.svNs : svNs // ignore: cast_nullable_to_non_nullable
as List<double>,svEw: null == svEw ? _self.svEw : svEw // ignore: cast_nullable_to_non_nullable
as List<double>,svUd: null == svUd ? _self.svUd : svUd // ignore: cast_nullable_to_non_nullable
as List<double>,svH: null == svH ? _self.svH : svH // ignore: cast_nullable_to_non_nullable
as List<double>,saNsGal: null == saNsGal ? _self.saNsGal : saNsGal // ignore: cast_nullable_to_non_nullable
as List<double>,saEwGal: null == saEwGal ? _self.saEwGal : saEwGal // ignore: cast_nullable_to_non_nullable
as List<double>,saUdGal: null == saUdGal ? _self.saUdGal : saUdGal // ignore: cast_nullable_to_non_nullable
as List<double>,saHGal: null == saHGal ? _self.saHGal : saHGal // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}

}


/// Adds pattern-matching-related methods to [ResponseSpectraData].
extension ResponseSpectraDataPatterns on ResponseSpectraData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResponseSpectraData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResponseSpectraData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResponseSpectraData value)  $default,){
final _that = this;
switch (_that) {
case _ResponseSpectraData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResponseSpectraData value)?  $default,){
final _that = this;
switch (_that) {
case _ResponseSpectraData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<double> periodsS,  List<double> svNs,  List<double> svEw,  List<double> svUd,  List<double> svH,  List<double> saNsGal,  List<double> saEwGal,  List<double> saUdGal,  List<double> saHGal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResponseSpectraData() when $default != null:
return $default(_that.periodsS,_that.svNs,_that.svEw,_that.svUd,_that.svH,_that.saNsGal,_that.saEwGal,_that.saUdGal,_that.saHGal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<double> periodsS,  List<double> svNs,  List<double> svEw,  List<double> svUd,  List<double> svH,  List<double> saNsGal,  List<double> saEwGal,  List<double> saUdGal,  List<double> saHGal)  $default,) {final _that = this;
switch (_that) {
case _ResponseSpectraData():
return $default(_that.periodsS,_that.svNs,_that.svEw,_that.svUd,_that.svH,_that.saNsGal,_that.saEwGal,_that.saUdGal,_that.saHGal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<double> periodsS,  List<double> svNs,  List<double> svEw,  List<double> svUd,  List<double> svH,  List<double> saNsGal,  List<double> saEwGal,  List<double> saUdGal,  List<double> saHGal)?  $default,) {final _that = this;
switch (_that) {
case _ResponseSpectraData() when $default != null:
return $default(_that.periodsS,_that.svNs,_that.svEw,_that.svUd,_that.svH,_that.saNsGal,_that.saEwGal,_that.saUdGal,_that.saHGal);case _:
  return null;

}
}

}

/// @nodoc


class _ResponseSpectraData implements ResponseSpectraData {
  const _ResponseSpectraData({this.periodsS = const <double>[], this.svNs = const <double>[], this.svEw = const <double>[], this.svUd = const <double>[], this.svH = const <double>[], this.saNsGal = const <double>[], this.saEwGal = const <double>[], this.saUdGal = const <double>[], this.saHGal = const <double>[]});
  

@override@JsonKey() final  List<double> periodsS;
@override@JsonKey() final  List<double> svNs;
@override@JsonKey() final  List<double> svEw;
@override@JsonKey() final  List<double> svUd;
@override@JsonKey() final  List<double> svH;
@override@JsonKey() final  List<double> saNsGal;
@override@JsonKey() final  List<double> saEwGal;
@override@JsonKey() final  List<double> saUdGal;
@override@JsonKey() final  List<double> saHGal;

/// Create a copy of ResponseSpectraData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponseSpectraDataCopyWith<_ResponseSpectraData> get copyWith => __$ResponseSpectraDataCopyWithImpl<_ResponseSpectraData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResponseSpectraData&&const DeepCollectionEquality().equals(other.periodsS, periodsS)&&const DeepCollectionEquality().equals(other.svNs, svNs)&&const DeepCollectionEquality().equals(other.svEw, svEw)&&const DeepCollectionEquality().equals(other.svUd, svUd)&&const DeepCollectionEquality().equals(other.svH, svH)&&const DeepCollectionEquality().equals(other.saNsGal, saNsGal)&&const DeepCollectionEquality().equals(other.saEwGal, saEwGal)&&const DeepCollectionEquality().equals(other.saUdGal, saUdGal)&&const DeepCollectionEquality().equals(other.saHGal, saHGal));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(periodsS),const DeepCollectionEquality().hash(svNs),const DeepCollectionEquality().hash(svEw),const DeepCollectionEquality().hash(svUd),const DeepCollectionEquality().hash(svH),const DeepCollectionEquality().hash(saNsGal),const DeepCollectionEquality().hash(saEwGal),const DeepCollectionEquality().hash(saUdGal),const DeepCollectionEquality().hash(saHGal));
}

@override
String toString() {
    return 'ResponseSpectraData(periodsS: $periodsS, svNs: $svNs, svEw: $svEw, svUd: $svUd, svH: $svH, saNsGal: $saNsGal, saEwGal: $saEwGal, saUdGal: $saUdGal, saHGal: $saHGal)';
}


}

/// @nodoc
abstract mixin class _$ResponseSpectraDataCopyWith<$Res> implements $ResponseSpectraDataCopyWith<$Res> {
  factory _$ResponseSpectraDataCopyWith(_ResponseSpectraData value, $Res Function(_ResponseSpectraData) _then) = __$ResponseSpectraDataCopyWithImpl;
@override @useResult
$Res call({
 List<double> periodsS, List<double> svNs, List<double> svEw, List<double> svUd, List<double> svH, List<double> saNsGal, List<double> saEwGal, List<double> saUdGal, List<double> saHGal
});




}
/// @nodoc
class __$ResponseSpectraDataCopyWithImpl<$Res>
    implements _$ResponseSpectraDataCopyWith<$Res> {
  __$ResponseSpectraDataCopyWithImpl(this._self, this._then);

  final _ResponseSpectraData _self;
  final $Res Function(_ResponseSpectraData) _then;

/// Create a copy of ResponseSpectraData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? periodsS = null,Object? svNs = null,Object? svEw = null,Object? svUd = null,Object? svH = null,Object? saNsGal = null,Object? saEwGal = null,Object? saUdGal = null,Object? saHGal = null,}) {
  return _then(_ResponseSpectraData(
periodsS: null == periodsS ? _self.periodsS : periodsS // ignore: cast_nullable_to_non_nullable
as List<double>,svNs: null == svNs ? _self.svNs : svNs // ignore: cast_nullable_to_non_nullable
as List<double>,svEw: null == svEw ? _self.svEw : svEw // ignore: cast_nullable_to_non_nullable
as List<double>,svUd: null == svUd ? _self.svUd : svUd // ignore: cast_nullable_to_non_nullable
as List<double>,svH: null == svH ? _self.svH : svH // ignore: cast_nullable_to_non_nullable
as List<double>,saNsGal: null == saNsGal ? _self.saNsGal : saNsGal // ignore: cast_nullable_to_non_nullable
as List<double>,saEwGal: null == saEwGal ? _self.saEwGal : saEwGal // ignore: cast_nullable_to_non_nullable
as List<double>,saUdGal: null == saUdGal ? _self.saUdGal : saUdGal // ignore: cast_nullable_to_non_nullable
as List<double>,saHGal: null == saHGal ? _self.saHGal : saHGal // ignore: cast_nullable_to_non_nullable
as List<double>,
  ));
}


}

/// @nodoc
mixin _$GroundMotionAnalysis {

 double get sampleRate; double get durationS; int get sampleCount; bool get triaxial; CwaAnalysis get cwa; CwaOldAnalysis get cwaOld; JmaAnalysis get jma; LpgmAnalysis get lpgm; CsisAnalysis get csis; NiedAnalysis get nied; MmiAnalysis get mmi; List<TierDuration> get durations; EngineeringMetrics get engineering; PlotSeries get accPlot; PlotSeries get velPlot; PlotSeries get dispPlot; ScalarSeries get pgaPlot; ScalarSeries get pgvPlot; ScalarSeries get jmaRtPlot; ScalarSeries get husidPlot; FourierData get fourier; ResponseSpectraData get responseSpectra;
/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GroundMotionAnalysisCopyWith<GroundMotionAnalysis> get copyWith => _$GroundMotionAnalysisCopyWithImpl<GroundMotionAnalysis>(this as GroundMotionAnalysis, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GroundMotionAnalysis;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GroundMotionAnalysis&&(identical(other.sampleRate, _this.sampleRate) || other.sampleRate == _this.sampleRate)&&(identical(other.durationS, _this.durationS) || other.durationS == _this.durationS)&&(identical(other.sampleCount, _this.sampleCount) || other.sampleCount == _this.sampleCount)&&(identical(other.triaxial, _this.triaxial) || other.triaxial == _this.triaxial)&&(identical(other.cwa, _this.cwa) || other.cwa == _this.cwa)&&(identical(other.cwaOld, _this.cwaOld) || other.cwaOld == _this.cwaOld)&&(identical(other.jma, _this.jma) || other.jma == _this.jma)&&(identical(other.lpgm, _this.lpgm) || other.lpgm == _this.lpgm)&&(identical(other.csis, _this.csis) || other.csis == _this.csis)&&(identical(other.nied, _this.nied) || other.nied == _this.nied)&&(identical(other.mmi, _this.mmi) || other.mmi == _this.mmi)&&const DeepCollectionEquality().equals(other.durations, _this.durations)&&(identical(other.engineering, _this.engineering) || other.engineering == _this.engineering)&&(identical(other.accPlot, _this.accPlot) || other.accPlot == _this.accPlot)&&(identical(other.velPlot, _this.velPlot) || other.velPlot == _this.velPlot)&&(identical(other.dispPlot, _this.dispPlot) || other.dispPlot == _this.dispPlot)&&(identical(other.pgaPlot, _this.pgaPlot) || other.pgaPlot == _this.pgaPlot)&&(identical(other.pgvPlot, _this.pgvPlot) || other.pgvPlot == _this.pgvPlot)&&(identical(other.jmaRtPlot, _this.jmaRtPlot) || other.jmaRtPlot == _this.jmaRtPlot)&&(identical(other.husidPlot, _this.husidPlot) || other.husidPlot == _this.husidPlot)&&(identical(other.fourier, _this.fourier) || other.fourier == _this.fourier)&&(identical(other.responseSpectra, _this.responseSpectra) || other.responseSpectra == _this.responseSpectra));
}


@override
int get hashCode {
  final _this = this as GroundMotionAnalysis;
  return Object.hashAll([runtimeType,_this.sampleRate,_this.durationS,_this.sampleCount,_this.triaxial,_this.cwa,_this.cwaOld,_this.jma,_this.lpgm,_this.csis,_this.nied,_this.mmi,const DeepCollectionEquality().hash(_this.durations),_this.engineering,_this.accPlot,_this.velPlot,_this.dispPlot,_this.pgaPlot,_this.pgvPlot,_this.jmaRtPlot,_this.husidPlot,_this.fourier,_this.responseSpectra]);
}

@override
String toString() {
  final _this = this as GroundMotionAnalysis;
  return 'GroundMotionAnalysis(sampleRate: ${_this.sampleRate}, durationS: ${_this.durationS}, sampleCount: ${_this.sampleCount}, triaxial: ${_this.triaxial}, cwa: ${_this.cwa}, cwaOld: ${_this.cwaOld}, jma: ${_this.jma}, lpgm: ${_this.lpgm}, csis: ${_this.csis}, nied: ${_this.nied}, mmi: ${_this.mmi}, durations: ${_this.durations}, engineering: ${_this.engineering}, accPlot: ${_this.accPlot}, velPlot: ${_this.velPlot}, dispPlot: ${_this.dispPlot}, pgaPlot: ${_this.pgaPlot}, pgvPlot: ${_this.pgvPlot}, jmaRtPlot: ${_this.jmaRtPlot}, husidPlot: ${_this.husidPlot}, fourier: ${_this.fourier}, responseSpectra: ${_this.responseSpectra})';
}


}

/// @nodoc
abstract mixin class $GroundMotionAnalysisCopyWith<$Res>  {
  factory $GroundMotionAnalysisCopyWith(GroundMotionAnalysis value, $Res Function(GroundMotionAnalysis) _then) = _$GroundMotionAnalysisCopyWithImpl;
@useResult
$Res call({
 double sampleRate, double durationS, int sampleCount, bool triaxial, CwaAnalysis cwa, CwaOldAnalysis cwaOld, JmaAnalysis jma, LpgmAnalysis lpgm, CsisAnalysis csis, NiedAnalysis nied, MmiAnalysis mmi, List<TierDuration> durations, EngineeringMetrics engineering, PlotSeries accPlot, PlotSeries velPlot, PlotSeries dispPlot, ScalarSeries pgaPlot, ScalarSeries pgvPlot, ScalarSeries jmaRtPlot, ScalarSeries husidPlot, FourierData fourier, ResponseSpectraData responseSpectra
});


$CwaAnalysisCopyWith<$Res> get cwa;$CwaOldAnalysisCopyWith<$Res> get cwaOld;$JmaAnalysisCopyWith<$Res> get jma;$LpgmAnalysisCopyWith<$Res> get lpgm;$CsisAnalysisCopyWith<$Res> get csis;$NiedAnalysisCopyWith<$Res> get nied;$MmiAnalysisCopyWith<$Res> get mmi;$EngineeringMetricsCopyWith<$Res> get engineering;$PlotSeriesCopyWith<$Res> get accPlot;$PlotSeriesCopyWith<$Res> get velPlot;$PlotSeriesCopyWith<$Res> get dispPlot;$ScalarSeriesCopyWith<$Res> get pgaPlot;$ScalarSeriesCopyWith<$Res> get pgvPlot;$ScalarSeriesCopyWith<$Res> get jmaRtPlot;$ScalarSeriesCopyWith<$Res> get husidPlot;$FourierDataCopyWith<$Res> get fourier;$ResponseSpectraDataCopyWith<$Res> get responseSpectra;

}
/// @nodoc
class _$GroundMotionAnalysisCopyWithImpl<$Res>
    implements $GroundMotionAnalysisCopyWith<$Res> {
  _$GroundMotionAnalysisCopyWithImpl(this._self, this._then);

  final GroundMotionAnalysis _self;
  final $Res Function(GroundMotionAnalysis) _then;

/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sampleRate = null,Object? durationS = null,Object? sampleCount = null,Object? triaxial = null,Object? cwa = null,Object? cwaOld = null,Object? jma = null,Object? lpgm = null,Object? csis = null,Object? nied = null,Object? mmi = null,Object? durations = null,Object? engineering = null,Object? accPlot = null,Object? velPlot = null,Object? dispPlot = null,Object? pgaPlot = null,Object? pgvPlot = null,Object? jmaRtPlot = null,Object? husidPlot = null,Object? fourier = null,Object? responseSpectra = null,}) {
  return _then(GroundMotionAnalysis(
sampleRate: null == sampleRate ? _self.sampleRate : sampleRate // ignore: cast_nullable_to_non_nullable
as double,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,sampleCount: null == sampleCount ? _self.sampleCount : sampleCount // ignore: cast_nullable_to_non_nullable
as int,triaxial: null == triaxial ? _self.triaxial : triaxial // ignore: cast_nullable_to_non_nullable
as bool,cwa: null == cwa ? _self.cwa : cwa // ignore: cast_nullable_to_non_nullable
as CwaAnalysis,cwaOld: null == cwaOld ? _self.cwaOld : cwaOld // ignore: cast_nullable_to_non_nullable
as CwaOldAnalysis,jma: null == jma ? _self.jma : jma // ignore: cast_nullable_to_non_nullable
as JmaAnalysis,lpgm: null == lpgm ? _self.lpgm : lpgm // ignore: cast_nullable_to_non_nullable
as LpgmAnalysis,csis: null == csis ? _self.csis : csis // ignore: cast_nullable_to_non_nullable
as CsisAnalysis,nied: null == nied ? _self.nied : nied // ignore: cast_nullable_to_non_nullable
as NiedAnalysis,mmi: null == mmi ? _self.mmi : mmi // ignore: cast_nullable_to_non_nullable
as MmiAnalysis,durations: null == durations ? _self.durations : durations // ignore: cast_nullable_to_non_nullable
as List<TierDuration>,engineering: null == engineering ? _self.engineering : engineering // ignore: cast_nullable_to_non_nullable
as EngineeringMetrics,accPlot: null == accPlot ? _self.accPlot : accPlot // ignore: cast_nullable_to_non_nullable
as PlotSeries,velPlot: null == velPlot ? _self.velPlot : velPlot // ignore: cast_nullable_to_non_nullable
as PlotSeries,dispPlot: null == dispPlot ? _self.dispPlot : dispPlot // ignore: cast_nullable_to_non_nullable
as PlotSeries,pgaPlot: null == pgaPlot ? _self.pgaPlot : pgaPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,pgvPlot: null == pgvPlot ? _self.pgvPlot : pgvPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,jmaRtPlot: null == jmaRtPlot ? _self.jmaRtPlot : jmaRtPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,husidPlot: null == husidPlot ? _self.husidPlot : husidPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,fourier: null == fourier ? _self.fourier : fourier // ignore: cast_nullable_to_non_nullable
as FourierData,responseSpectra: null == responseSpectra ? _self.responseSpectra : responseSpectra // ignore: cast_nullable_to_non_nullable
as ResponseSpectraData,
  ));
}
/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CwaAnalysisCopyWith<$Res> get cwa {
  
  return $CwaAnalysisCopyWith<$Res>(_self.cwa, (value) {
    return _then(_self.copyWith(cwa: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CwaOldAnalysisCopyWith<$Res> get cwaOld {
  
  return $CwaOldAnalysisCopyWith<$Res>(_self.cwaOld, (value) {
    return _then(_self.copyWith(cwaOld: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JmaAnalysisCopyWith<$Res> get jma {
  
  return $JmaAnalysisCopyWith<$Res>(_self.jma, (value) {
    return _then(_self.copyWith(jma: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LpgmAnalysisCopyWith<$Res> get lpgm {
  
  return $LpgmAnalysisCopyWith<$Res>(_self.lpgm, (value) {
    return _then(_self.copyWith(lpgm: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CsisAnalysisCopyWith<$Res> get csis {
  
  return $CsisAnalysisCopyWith<$Res>(_self.csis, (value) {
    return _then(_self.copyWith(csis: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NiedAnalysisCopyWith<$Res> get nied {
  
  return $NiedAnalysisCopyWith<$Res>(_self.nied, (value) {
    return _then(_self.copyWith(nied: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MmiAnalysisCopyWith<$Res> get mmi {
  
  return $MmiAnalysisCopyWith<$Res>(_self.mmi, (value) {
    return _then(_self.copyWith(mmi: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EngineeringMetricsCopyWith<$Res> get engineering {
  
  return $EngineeringMetricsCopyWith<$Res>(_self.engineering, (value) {
    return _then(_self.copyWith(engineering: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotSeriesCopyWith<$Res> get accPlot {
  
  return $PlotSeriesCopyWith<$Res>(_self.accPlot, (value) {
    return _then(_self.copyWith(accPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotSeriesCopyWith<$Res> get velPlot {
  
  return $PlotSeriesCopyWith<$Res>(_self.velPlot, (value) {
    return _then(_self.copyWith(velPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotSeriesCopyWith<$Res> get dispPlot {
  
  return $PlotSeriesCopyWith<$Res>(_self.dispPlot, (value) {
    return _then(_self.copyWith(dispPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get pgaPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.pgaPlot, (value) {
    return _then(_self.copyWith(pgaPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get pgvPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.pgvPlot, (value) {
    return _then(_self.copyWith(pgvPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get jmaRtPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.jmaRtPlot, (value) {
    return _then(_self.copyWith(jmaRtPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get husidPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.husidPlot, (value) {
    return _then(_self.copyWith(husidPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FourierDataCopyWith<$Res> get fourier {
  
  return $FourierDataCopyWith<$Res>(_self.fourier, (value) {
    return _then(_self.copyWith(fourier: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseSpectraDataCopyWith<$Res> get responseSpectra {
  
  return $ResponseSpectraDataCopyWith<$Res>(_self.responseSpectra, (value) {
    return _then(_self.copyWith(responseSpectra: value));
  });
}
}


/// Adds pattern-matching-related methods to [GroundMotionAnalysis].
extension GroundMotionAnalysisPatterns on GroundMotionAnalysis {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GroundMotionAnalysis value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GroundMotionAnalysis() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GroundMotionAnalysis value)  $default,){
final _that = this;
switch (_that) {
case _GroundMotionAnalysis():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GroundMotionAnalysis value)?  $default,){
final _that = this;
switch (_that) {
case _GroundMotionAnalysis() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double sampleRate,  double durationS,  int sampleCount,  bool triaxial,  CwaAnalysis cwa,  CwaOldAnalysis cwaOld,  JmaAnalysis jma,  LpgmAnalysis lpgm,  CsisAnalysis csis,  NiedAnalysis nied,  MmiAnalysis mmi,  List<TierDuration> durations,  EngineeringMetrics engineering,  PlotSeries accPlot,  PlotSeries velPlot,  PlotSeries dispPlot,  ScalarSeries pgaPlot,  ScalarSeries pgvPlot,  ScalarSeries jmaRtPlot,  ScalarSeries husidPlot,  FourierData fourier,  ResponseSpectraData responseSpectra)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GroundMotionAnalysis() when $default != null:
return $default(_that.sampleRate,_that.durationS,_that.sampleCount,_that.triaxial,_that.cwa,_that.cwaOld,_that.jma,_that.lpgm,_that.csis,_that.nied,_that.mmi,_that.durations,_that.engineering,_that.accPlot,_that.velPlot,_that.dispPlot,_that.pgaPlot,_that.pgvPlot,_that.jmaRtPlot,_that.husidPlot,_that.fourier,_that.responseSpectra);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double sampleRate,  double durationS,  int sampleCount,  bool triaxial,  CwaAnalysis cwa,  CwaOldAnalysis cwaOld,  JmaAnalysis jma,  LpgmAnalysis lpgm,  CsisAnalysis csis,  NiedAnalysis nied,  MmiAnalysis mmi,  List<TierDuration> durations,  EngineeringMetrics engineering,  PlotSeries accPlot,  PlotSeries velPlot,  PlotSeries dispPlot,  ScalarSeries pgaPlot,  ScalarSeries pgvPlot,  ScalarSeries jmaRtPlot,  ScalarSeries husidPlot,  FourierData fourier,  ResponseSpectraData responseSpectra)  $default,) {final _that = this;
switch (_that) {
case _GroundMotionAnalysis():
return $default(_that.sampleRate,_that.durationS,_that.sampleCount,_that.triaxial,_that.cwa,_that.cwaOld,_that.jma,_that.lpgm,_that.csis,_that.nied,_that.mmi,_that.durations,_that.engineering,_that.accPlot,_that.velPlot,_that.dispPlot,_that.pgaPlot,_that.pgvPlot,_that.jmaRtPlot,_that.husidPlot,_that.fourier,_that.responseSpectra);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double sampleRate,  double durationS,  int sampleCount,  bool triaxial,  CwaAnalysis cwa,  CwaOldAnalysis cwaOld,  JmaAnalysis jma,  LpgmAnalysis lpgm,  CsisAnalysis csis,  NiedAnalysis nied,  MmiAnalysis mmi,  List<TierDuration> durations,  EngineeringMetrics engineering,  PlotSeries accPlot,  PlotSeries velPlot,  PlotSeries dispPlot,  ScalarSeries pgaPlot,  ScalarSeries pgvPlot,  ScalarSeries jmaRtPlot,  ScalarSeries husidPlot,  FourierData fourier,  ResponseSpectraData responseSpectra)?  $default,) {final _that = this;
switch (_that) {
case _GroundMotionAnalysis() when $default != null:
return $default(_that.sampleRate,_that.durationS,_that.sampleCount,_that.triaxial,_that.cwa,_that.cwaOld,_that.jma,_that.lpgm,_that.csis,_that.nied,_that.mmi,_that.durations,_that.engineering,_that.accPlot,_that.velPlot,_that.dispPlot,_that.pgaPlot,_that.pgvPlot,_that.jmaRtPlot,_that.husidPlot,_that.fourier,_that.responseSpectra);case _:
  return null;

}
}

}

/// @nodoc


class _GroundMotionAnalysis implements GroundMotionAnalysis {
  const _GroundMotionAnalysis({required this.sampleRate, required this.durationS, required this.sampleCount, required this.triaxial, required this.cwa, required this.cwaOld, required this.jma, required this.lpgm, required this.csis, required this.nied, required this.mmi, required this.durations, required this.engineering, required this.accPlot, required this.velPlot, required this.dispPlot, required this.pgaPlot, required this.pgvPlot, required this.jmaRtPlot, required this.husidPlot, required this.fourier, required this.responseSpectra});
  

@override final  double sampleRate;
@override final  double durationS;
@override final  int sampleCount;
@override final  bool triaxial;
@override final  CwaAnalysis cwa;
@override final  CwaOldAnalysis cwaOld;
@override final  JmaAnalysis jma;
@override final  LpgmAnalysis lpgm;
@override final  CsisAnalysis csis;
@override final  NiedAnalysis nied;
@override final  MmiAnalysis mmi;
@override final  List<TierDuration> durations;
@override final  EngineeringMetrics engineering;
@override final  PlotSeries accPlot;
@override final  PlotSeries velPlot;
@override final  PlotSeries dispPlot;
@override final  ScalarSeries pgaPlot;
@override final  ScalarSeries pgvPlot;
@override final  ScalarSeries jmaRtPlot;
@override final  ScalarSeries husidPlot;
@override final  FourierData fourier;
@override final  ResponseSpectraData responseSpectra;

/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GroundMotionAnalysisCopyWith<_GroundMotionAnalysis> get copyWith => __$GroundMotionAnalysisCopyWithImpl<_GroundMotionAnalysis>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GroundMotionAnalysis&&(identical(other.sampleRate, sampleRate) || other.sampleRate == sampleRate)&&(identical(other.durationS, durationS) || other.durationS == durationS)&&(identical(other.sampleCount, sampleCount) || other.sampleCount == sampleCount)&&(identical(other.triaxial, triaxial) || other.triaxial == triaxial)&&(identical(other.cwa, cwa) || other.cwa == cwa)&&(identical(other.cwaOld, cwaOld) || other.cwaOld == cwaOld)&&(identical(other.jma, jma) || other.jma == jma)&&(identical(other.lpgm, lpgm) || other.lpgm == lpgm)&&(identical(other.csis, csis) || other.csis == csis)&&(identical(other.nied, nied) || other.nied == nied)&&(identical(other.mmi, mmi) || other.mmi == mmi)&&const DeepCollectionEquality().equals(other.durations, durations)&&(identical(other.engineering, engineering) || other.engineering == engineering)&&(identical(other.accPlot, accPlot) || other.accPlot == accPlot)&&(identical(other.velPlot, velPlot) || other.velPlot == velPlot)&&(identical(other.dispPlot, dispPlot) || other.dispPlot == dispPlot)&&(identical(other.pgaPlot, pgaPlot) || other.pgaPlot == pgaPlot)&&(identical(other.pgvPlot, pgvPlot) || other.pgvPlot == pgvPlot)&&(identical(other.jmaRtPlot, jmaRtPlot) || other.jmaRtPlot == jmaRtPlot)&&(identical(other.husidPlot, husidPlot) || other.husidPlot == husidPlot)&&(identical(other.fourier, fourier) || other.fourier == fourier)&&(identical(other.responseSpectra, responseSpectra) || other.responseSpectra == responseSpectra));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,sampleRate,durationS,sampleCount,triaxial,cwa,cwaOld,jma,lpgm,csis,nied,mmi,const DeepCollectionEquality().hash(durations),engineering,accPlot,velPlot,dispPlot,pgaPlot,pgvPlot,jmaRtPlot,husidPlot,fourier,responseSpectra]);
}

@override
String toString() {
    return 'GroundMotionAnalysis(sampleRate: $sampleRate, durationS: $durationS, sampleCount: $sampleCount, triaxial: $triaxial, cwa: $cwa, cwaOld: $cwaOld, jma: $jma, lpgm: $lpgm, csis: $csis, nied: $nied, mmi: $mmi, durations: $durations, engineering: $engineering, accPlot: $accPlot, velPlot: $velPlot, dispPlot: $dispPlot, pgaPlot: $pgaPlot, pgvPlot: $pgvPlot, jmaRtPlot: $jmaRtPlot, husidPlot: $husidPlot, fourier: $fourier, responseSpectra: $responseSpectra)';
}


}

/// @nodoc
abstract mixin class _$GroundMotionAnalysisCopyWith<$Res> implements $GroundMotionAnalysisCopyWith<$Res> {
  factory _$GroundMotionAnalysisCopyWith(_GroundMotionAnalysis value, $Res Function(_GroundMotionAnalysis) _then) = __$GroundMotionAnalysisCopyWithImpl;
@override @useResult
$Res call({
 double sampleRate, double durationS, int sampleCount, bool triaxial, CwaAnalysis cwa, CwaOldAnalysis cwaOld, JmaAnalysis jma, LpgmAnalysis lpgm, CsisAnalysis csis, NiedAnalysis nied, MmiAnalysis mmi, List<TierDuration> durations, EngineeringMetrics engineering, PlotSeries accPlot, PlotSeries velPlot, PlotSeries dispPlot, ScalarSeries pgaPlot, ScalarSeries pgvPlot, ScalarSeries jmaRtPlot, ScalarSeries husidPlot, FourierData fourier, ResponseSpectraData responseSpectra
});


@override $CwaAnalysisCopyWith<$Res> get cwa;@override $CwaOldAnalysisCopyWith<$Res> get cwaOld;@override $JmaAnalysisCopyWith<$Res> get jma;@override $LpgmAnalysisCopyWith<$Res> get lpgm;@override $CsisAnalysisCopyWith<$Res> get csis;@override $NiedAnalysisCopyWith<$Res> get nied;@override $MmiAnalysisCopyWith<$Res> get mmi;@override $EngineeringMetricsCopyWith<$Res> get engineering;@override $PlotSeriesCopyWith<$Res> get accPlot;@override $PlotSeriesCopyWith<$Res> get velPlot;@override $PlotSeriesCopyWith<$Res> get dispPlot;@override $ScalarSeriesCopyWith<$Res> get pgaPlot;@override $ScalarSeriesCopyWith<$Res> get pgvPlot;@override $ScalarSeriesCopyWith<$Res> get jmaRtPlot;@override $ScalarSeriesCopyWith<$Res> get husidPlot;@override $FourierDataCopyWith<$Res> get fourier;@override $ResponseSpectraDataCopyWith<$Res> get responseSpectra;

}
/// @nodoc
class __$GroundMotionAnalysisCopyWithImpl<$Res>
    implements _$GroundMotionAnalysisCopyWith<$Res> {
  __$GroundMotionAnalysisCopyWithImpl(this._self, this._then);

  final _GroundMotionAnalysis _self;
  final $Res Function(_GroundMotionAnalysis) _then;

/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sampleRate = null,Object? durationS = null,Object? sampleCount = null,Object? triaxial = null,Object? cwa = null,Object? cwaOld = null,Object? jma = null,Object? lpgm = null,Object? csis = null,Object? nied = null,Object? mmi = null,Object? durations = null,Object? engineering = null,Object? accPlot = null,Object? velPlot = null,Object? dispPlot = null,Object? pgaPlot = null,Object? pgvPlot = null,Object? jmaRtPlot = null,Object? husidPlot = null,Object? fourier = null,Object? responseSpectra = null,}) {
  return _then(_GroundMotionAnalysis(
sampleRate: null == sampleRate ? _self.sampleRate : sampleRate // ignore: cast_nullable_to_non_nullable
as double,durationS: null == durationS ? _self.durationS : durationS // ignore: cast_nullable_to_non_nullable
as double,sampleCount: null == sampleCount ? _self.sampleCount : sampleCount // ignore: cast_nullable_to_non_nullable
as int,triaxial: null == triaxial ? _self.triaxial : triaxial // ignore: cast_nullable_to_non_nullable
as bool,cwa: null == cwa ? _self.cwa : cwa // ignore: cast_nullable_to_non_nullable
as CwaAnalysis,cwaOld: null == cwaOld ? _self.cwaOld : cwaOld // ignore: cast_nullable_to_non_nullable
as CwaOldAnalysis,jma: null == jma ? _self.jma : jma // ignore: cast_nullable_to_non_nullable
as JmaAnalysis,lpgm: null == lpgm ? _self.lpgm : lpgm // ignore: cast_nullable_to_non_nullable
as LpgmAnalysis,csis: null == csis ? _self.csis : csis // ignore: cast_nullable_to_non_nullable
as CsisAnalysis,nied: null == nied ? _self.nied : nied // ignore: cast_nullable_to_non_nullable
as NiedAnalysis,mmi: null == mmi ? _self.mmi : mmi // ignore: cast_nullable_to_non_nullable
as MmiAnalysis,durations: null == durations ? _self.durations : durations // ignore: cast_nullable_to_non_nullable
as List<TierDuration>,engineering: null == engineering ? _self.engineering : engineering // ignore: cast_nullable_to_non_nullable
as EngineeringMetrics,accPlot: null == accPlot ? _self.accPlot : accPlot // ignore: cast_nullable_to_non_nullable
as PlotSeries,velPlot: null == velPlot ? _self.velPlot : velPlot // ignore: cast_nullable_to_non_nullable
as PlotSeries,dispPlot: null == dispPlot ? _self.dispPlot : dispPlot // ignore: cast_nullable_to_non_nullable
as PlotSeries,pgaPlot: null == pgaPlot ? _self.pgaPlot : pgaPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,pgvPlot: null == pgvPlot ? _self.pgvPlot : pgvPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,jmaRtPlot: null == jmaRtPlot ? _self.jmaRtPlot : jmaRtPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,husidPlot: null == husidPlot ? _self.husidPlot : husidPlot // ignore: cast_nullable_to_non_nullable
as ScalarSeries,fourier: null == fourier ? _self.fourier : fourier // ignore: cast_nullable_to_non_nullable
as FourierData,responseSpectra: null == responseSpectra ? _self.responseSpectra : responseSpectra // ignore: cast_nullable_to_non_nullable
as ResponseSpectraData,
  ));
}

/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CwaAnalysisCopyWith<$Res> get cwa {
  
  return $CwaAnalysisCopyWith<$Res>(_self.cwa, (value) {
    return _then(_self.copyWith(cwa: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CwaOldAnalysisCopyWith<$Res> get cwaOld {
  
  return $CwaOldAnalysisCopyWith<$Res>(_self.cwaOld, (value) {
    return _then(_self.copyWith(cwaOld: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$JmaAnalysisCopyWith<$Res> get jma {
  
  return $JmaAnalysisCopyWith<$Res>(_self.jma, (value) {
    return _then(_self.copyWith(jma: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LpgmAnalysisCopyWith<$Res> get lpgm {
  
  return $LpgmAnalysisCopyWith<$Res>(_self.lpgm, (value) {
    return _then(_self.copyWith(lpgm: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CsisAnalysisCopyWith<$Res> get csis {
  
  return $CsisAnalysisCopyWith<$Res>(_self.csis, (value) {
    return _then(_self.copyWith(csis: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NiedAnalysisCopyWith<$Res> get nied {
  
  return $NiedAnalysisCopyWith<$Res>(_self.nied, (value) {
    return _then(_self.copyWith(nied: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MmiAnalysisCopyWith<$Res> get mmi {
  
  return $MmiAnalysisCopyWith<$Res>(_self.mmi, (value) {
    return _then(_self.copyWith(mmi: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EngineeringMetricsCopyWith<$Res> get engineering {
  
  return $EngineeringMetricsCopyWith<$Res>(_self.engineering, (value) {
    return _then(_self.copyWith(engineering: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotSeriesCopyWith<$Res> get accPlot {
  
  return $PlotSeriesCopyWith<$Res>(_self.accPlot, (value) {
    return _then(_self.copyWith(accPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotSeriesCopyWith<$Res> get velPlot {
  
  return $PlotSeriesCopyWith<$Res>(_self.velPlot, (value) {
    return _then(_self.copyWith(velPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PlotSeriesCopyWith<$Res> get dispPlot {
  
  return $PlotSeriesCopyWith<$Res>(_self.dispPlot, (value) {
    return _then(_self.copyWith(dispPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get pgaPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.pgaPlot, (value) {
    return _then(_self.copyWith(pgaPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get pgvPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.pgvPlot, (value) {
    return _then(_self.copyWith(pgvPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get jmaRtPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.jmaRtPlot, (value) {
    return _then(_self.copyWith(jmaRtPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ScalarSeriesCopyWith<$Res> get husidPlot {
  
  return $ScalarSeriesCopyWith<$Res>(_self.husidPlot, (value) {
    return _then(_self.copyWith(husidPlot: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FourierDataCopyWith<$Res> get fourier {
  
  return $FourierDataCopyWith<$Res>(_self.fourier, (value) {
    return _then(_self.copyWith(fourier: value));
  });
}/// Create a copy of GroundMotionAnalysis
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseSpectraDataCopyWith<$Res> get responseSpectra {
  
  return $ResponseSpectraDataCopyWith<$Res>(_self.responseSpectra, (value) {
    return _then(_self.copyWith(responseSpectra: value));
  });
}
}

/// @nodoc
mixin _$ChannelAnalysisReport {

 String get requestedNslc; String get net; String get sta; String get loc; String get band; String get stationName; double? get lat; double? get lon; double get startEpoch; double get endEpoch; CalibrationMode get calibrationMode; bool get calibrated; List<String> get warnings; List<ComponentCalibrationInfo> get components; GroundMotionAnalysis? get analysis;
/// Create a copy of ChannelAnalysisReport
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelAnalysisReportCopyWith<ChannelAnalysisReport> get copyWith => _$ChannelAnalysisReportCopyWithImpl<ChannelAnalysisReport>(this as ChannelAnalysisReport, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelAnalysisReport;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelAnalysisReport&&(identical(other.requestedNslc, _this.requestedNslc) || other.requestedNslc == _this.requestedNslc)&&(identical(other.net, _this.net) || other.net == _this.net)&&(identical(other.sta, _this.sta) || other.sta == _this.sta)&&(identical(other.loc, _this.loc) || other.loc == _this.loc)&&(identical(other.band, _this.band) || other.band == _this.band)&&(identical(other.stationName, _this.stationName) || other.stationName == _this.stationName)&&(identical(other.lat, _this.lat) || other.lat == _this.lat)&&(identical(other.lon, _this.lon) || other.lon == _this.lon)&&(identical(other.startEpoch, _this.startEpoch) || other.startEpoch == _this.startEpoch)&&(identical(other.endEpoch, _this.endEpoch) || other.endEpoch == _this.endEpoch)&&(identical(other.calibrationMode, _this.calibrationMode) || other.calibrationMode == _this.calibrationMode)&&(identical(other.calibrated, _this.calibrated) || other.calibrated == _this.calibrated)&&const DeepCollectionEquality().equals(other.warnings, _this.warnings)&&const DeepCollectionEquality().equals(other.components, _this.components)&&(identical(other.analysis, _this.analysis) || other.analysis == _this.analysis));
}


@override
int get hashCode {
  final _this = this as ChannelAnalysisReport;
  return Object.hash(runtimeType,_this.requestedNslc,_this.net,_this.sta,_this.loc,_this.band,_this.stationName,_this.lat,_this.lon,_this.startEpoch,_this.endEpoch,_this.calibrationMode,_this.calibrated,const DeepCollectionEquality().hash(_this.warnings),const DeepCollectionEquality().hash(_this.components),_this.analysis);
}

@override
String toString() {
  final _this = this as ChannelAnalysisReport;
  return 'ChannelAnalysisReport(requestedNslc: ${_this.requestedNslc}, net: ${_this.net}, sta: ${_this.sta}, loc: ${_this.loc}, band: ${_this.band}, stationName: ${_this.stationName}, lat: ${_this.lat}, lon: ${_this.lon}, startEpoch: ${_this.startEpoch}, endEpoch: ${_this.endEpoch}, calibrationMode: ${_this.calibrationMode}, calibrated: ${_this.calibrated}, warnings: ${_this.warnings}, components: ${_this.components}, analysis: ${_this.analysis})';
}


}

/// @nodoc
abstract mixin class $ChannelAnalysisReportCopyWith<$Res>  {
  factory $ChannelAnalysisReportCopyWith(ChannelAnalysisReport value, $Res Function(ChannelAnalysisReport) _then) = _$ChannelAnalysisReportCopyWithImpl;
@useResult
$Res call({
 String requestedNslc, String net, String sta, String loc, String band, String stationName, double? lat, double? lon, double startEpoch, double endEpoch, CalibrationMode calibrationMode, bool calibrated, List<String> warnings, List<ComponentCalibrationInfo> components, GroundMotionAnalysis? analysis
});


$GroundMotionAnalysisCopyWith<$Res>? get analysis;

}
/// @nodoc
class _$ChannelAnalysisReportCopyWithImpl<$Res>
    implements $ChannelAnalysisReportCopyWith<$Res> {
  _$ChannelAnalysisReportCopyWithImpl(this._self, this._then);

  final ChannelAnalysisReport _self;
  final $Res Function(ChannelAnalysisReport) _then;

/// Create a copy of ChannelAnalysisReport
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? requestedNslc = null,Object? net = null,Object? sta = null,Object? loc = null,Object? band = null,Object? stationName = null,Object? lat = freezed,Object? lon = freezed,Object? startEpoch = null,Object? endEpoch = null,Object? calibrationMode = null,Object? calibrated = null,Object? warnings = null,Object? components = null,Object? analysis = freezed,}) {
  return _then(ChannelAnalysisReport(
requestedNslc: null == requestedNslc ? _self.requestedNslc : requestedNslc // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,band: null == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as String,stationName: null == stationName ? _self.stationName : stationName // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,startEpoch: null == startEpoch ? _self.startEpoch : startEpoch // ignore: cast_nullable_to_non_nullable
as double,endEpoch: null == endEpoch ? _self.endEpoch : endEpoch // ignore: cast_nullable_to_non_nullable
as double,calibrationMode: null == calibrationMode ? _self.calibrationMode : calibrationMode // ignore: cast_nullable_to_non_nullable
as CalibrationMode,calibrated: null == calibrated ? _self.calibrated : calibrated // ignore: cast_nullable_to_non_nullable
as bool,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,components: null == components ? _self.components : components // ignore: cast_nullable_to_non_nullable
as List<ComponentCalibrationInfo>,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as GroundMotionAnalysis?,
  ));
}
/// Create a copy of ChannelAnalysisReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroundMotionAnalysisCopyWith<$Res>? get analysis {
    if (_self.analysis == null) {
    return null;
  }

  return $GroundMotionAnalysisCopyWith<$Res>(_self.analysis!, (value) {
    return _then(_self.copyWith(analysis: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChannelAnalysisReport].
extension ChannelAnalysisReportPatterns on ChannelAnalysisReport {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelAnalysisReport value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelAnalysisReport() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelAnalysisReport value)  $default,){
final _that = this;
switch (_that) {
case _ChannelAnalysisReport():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelAnalysisReport value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelAnalysisReport() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String requestedNslc,  String net,  String sta,  String loc,  String band,  String stationName,  double? lat,  double? lon,  double startEpoch,  double endEpoch,  CalibrationMode calibrationMode,  bool calibrated,  List<String> warnings,  List<ComponentCalibrationInfo> components,  GroundMotionAnalysis? analysis)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelAnalysisReport() when $default != null:
return $default(_that.requestedNslc,_that.net,_that.sta,_that.loc,_that.band,_that.stationName,_that.lat,_that.lon,_that.startEpoch,_that.endEpoch,_that.calibrationMode,_that.calibrated,_that.warnings,_that.components,_that.analysis);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String requestedNslc,  String net,  String sta,  String loc,  String band,  String stationName,  double? lat,  double? lon,  double startEpoch,  double endEpoch,  CalibrationMode calibrationMode,  bool calibrated,  List<String> warnings,  List<ComponentCalibrationInfo> components,  GroundMotionAnalysis? analysis)  $default,) {final _that = this;
switch (_that) {
case _ChannelAnalysisReport():
return $default(_that.requestedNslc,_that.net,_that.sta,_that.loc,_that.band,_that.stationName,_that.lat,_that.lon,_that.startEpoch,_that.endEpoch,_that.calibrationMode,_that.calibrated,_that.warnings,_that.components,_that.analysis);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String requestedNslc,  String net,  String sta,  String loc,  String band,  String stationName,  double? lat,  double? lon,  double startEpoch,  double endEpoch,  CalibrationMode calibrationMode,  bool calibrated,  List<String> warnings,  List<ComponentCalibrationInfo> components,  GroundMotionAnalysis? analysis)?  $default,) {final _that = this;
switch (_that) {
case _ChannelAnalysisReport() when $default != null:
return $default(_that.requestedNslc,_that.net,_that.sta,_that.loc,_that.band,_that.stationName,_that.lat,_that.lon,_that.startEpoch,_that.endEpoch,_that.calibrationMode,_that.calibrated,_that.warnings,_that.components,_that.analysis);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelAnalysisReport implements ChannelAnalysisReport {
  const _ChannelAnalysisReport({required this.requestedNslc, required this.net, required this.sta, required this.loc, required this.band, required this.stationName, required this.lat, required this.lon, required this.startEpoch, required this.endEpoch, required this.calibrationMode, required this.calibrated, required this.warnings, required this.components, required this.analysis});
  

@override final  String requestedNslc;
@override final  String net;
@override final  String sta;
@override final  String loc;
@override final  String band;
@override final  String stationName;
@override final  double? lat;
@override final  double? lon;
@override final  double startEpoch;
@override final  double endEpoch;
@override final  CalibrationMode calibrationMode;
@override final  bool calibrated;
@override final  List<String> warnings;
@override final  List<ComponentCalibrationInfo> components;
@override final  GroundMotionAnalysis? analysis;

/// Create a copy of ChannelAnalysisReport
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelAnalysisReportCopyWith<_ChannelAnalysisReport> get copyWith => __$ChannelAnalysisReportCopyWithImpl<_ChannelAnalysisReport>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelAnalysisReport&&(identical(other.requestedNslc, requestedNslc) || other.requestedNslc == requestedNslc)&&(identical(other.net, net) || other.net == net)&&(identical(other.sta, sta) || other.sta == sta)&&(identical(other.loc, loc) || other.loc == loc)&&(identical(other.band, band) || other.band == band)&&(identical(other.stationName, stationName) || other.stationName == stationName)&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.startEpoch, startEpoch) || other.startEpoch == startEpoch)&&(identical(other.endEpoch, endEpoch) || other.endEpoch == endEpoch)&&(identical(other.calibrationMode, calibrationMode) || other.calibrationMode == calibrationMode)&&(identical(other.calibrated, calibrated) || other.calibrated == calibrated)&&const DeepCollectionEquality().equals(other.warnings, warnings)&&const DeepCollectionEquality().equals(other.components, components)&&(identical(other.analysis, analysis) || other.analysis == analysis));
}


@override
int get hashCode {
    return Object.hash(runtimeType,requestedNslc,net,sta,loc,band,stationName,lat,lon,startEpoch,endEpoch,calibrationMode,calibrated,const DeepCollectionEquality().hash(warnings),const DeepCollectionEquality().hash(components),analysis);
}

@override
String toString() {
    return 'ChannelAnalysisReport(requestedNslc: $requestedNslc, net: $net, sta: $sta, loc: $loc, band: $band, stationName: $stationName, lat: $lat, lon: $lon, startEpoch: $startEpoch, endEpoch: $endEpoch, calibrationMode: $calibrationMode, calibrated: $calibrated, warnings: $warnings, components: $components, analysis: $analysis)';
}


}

/// @nodoc
abstract mixin class _$ChannelAnalysisReportCopyWith<$Res> implements $ChannelAnalysisReportCopyWith<$Res> {
  factory _$ChannelAnalysisReportCopyWith(_ChannelAnalysisReport value, $Res Function(_ChannelAnalysisReport) _then) = __$ChannelAnalysisReportCopyWithImpl;
@override @useResult
$Res call({
 String requestedNslc, String net, String sta, String loc, String band, String stationName, double? lat, double? lon, double startEpoch, double endEpoch, CalibrationMode calibrationMode, bool calibrated, List<String> warnings, List<ComponentCalibrationInfo> components, GroundMotionAnalysis? analysis
});


@override $GroundMotionAnalysisCopyWith<$Res>? get analysis;

}
/// @nodoc
class __$ChannelAnalysisReportCopyWithImpl<$Res>
    implements _$ChannelAnalysisReportCopyWith<$Res> {
  __$ChannelAnalysisReportCopyWithImpl(this._self, this._then);

  final _ChannelAnalysisReport _self;
  final $Res Function(_ChannelAnalysisReport) _then;

/// Create a copy of ChannelAnalysisReport
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? requestedNslc = null,Object? net = null,Object? sta = null,Object? loc = null,Object? band = null,Object? stationName = null,Object? lat = freezed,Object? lon = freezed,Object? startEpoch = null,Object? endEpoch = null,Object? calibrationMode = null,Object? calibrated = null,Object? warnings = null,Object? components = null,Object? analysis = freezed,}) {
  return _then(_ChannelAnalysisReport(
requestedNslc: null == requestedNslc ? _self.requestedNslc : requestedNslc // ignore: cast_nullable_to_non_nullable
as String,net: null == net ? _self.net : net // ignore: cast_nullable_to_non_nullable
as String,sta: null == sta ? _self.sta : sta // ignore: cast_nullable_to_non_nullable
as String,loc: null == loc ? _self.loc : loc // ignore: cast_nullable_to_non_nullable
as String,band: null == band ? _self.band : band // ignore: cast_nullable_to_non_nullable
as String,stationName: null == stationName ? _self.stationName : stationName // ignore: cast_nullable_to_non_nullable
as String,lat: freezed == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double?,lon: freezed == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double?,startEpoch: null == startEpoch ? _self.startEpoch : startEpoch // ignore: cast_nullable_to_non_nullable
as double,endEpoch: null == endEpoch ? _self.endEpoch : endEpoch // ignore: cast_nullable_to_non_nullable
as double,calibrationMode: null == calibrationMode ? _self.calibrationMode : calibrationMode // ignore: cast_nullable_to_non_nullable
as CalibrationMode,calibrated: null == calibrated ? _self.calibrated : calibrated // ignore: cast_nullable_to_non_nullable
as bool,warnings: null == warnings ? _self.warnings : warnings // ignore: cast_nullable_to_non_nullable
as List<String>,components: null == components ? _self.components : components // ignore: cast_nullable_to_non_nullable
as List<ComponentCalibrationInfo>,analysis: freezed == analysis ? _self.analysis : analysis // ignore: cast_nullable_to_non_nullable
as GroundMotionAnalysis?,
  ));
}

/// Create a copy of ChannelAnalysisReport
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GroundMotionAnalysisCopyWith<$Res>? get analysis {
    if (_self.analysis == null) {
    return null;
  }

  return $GroundMotionAnalysisCopyWith<$Res>(_self.analysis!, (value) {
    return _then(_self.copyWith(analysis: value));
  });
}
}

// dart format on
