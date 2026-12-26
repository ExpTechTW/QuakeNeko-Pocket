// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'backup.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BackupProblem {

 BackupProblemCode get code; ProblemSeverity get severity; String? get section; String? get path; String get message;
/// Create a copy of BackupProblem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupProblemCopyWith<BackupProblem> get copyWith => _$BackupProblemCopyWithImpl<BackupProblem>(this as BackupProblem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupProblem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupProblem&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.message, _this.message) || other.message == _this.message));
}


@override
int get hashCode {
  final _this = this as BackupProblem;
  return Object.hash(runtimeType,_this.code,_this.severity,_this.section,_this.path,_this.message);
}

@override
String toString() {
  final _this = this as BackupProblem;
  return 'BackupProblem(code: ${_this.code}, severity: ${_this.severity}, section: ${_this.section}, path: ${_this.path}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $BackupProblemCopyWith<$Res>  {
  factory $BackupProblemCopyWith(BackupProblem value, $Res Function(BackupProblem) _then) = _$BackupProblemCopyWithImpl;
@useResult
$Res call({
 BackupProblemCode code, ProblemSeverity severity, String? section, String? path, String message
});




}
/// @nodoc
class _$BackupProblemCopyWithImpl<$Res>
    implements $BackupProblemCopyWith<$Res> {
  _$BackupProblemCopyWithImpl(this._self, this._then);

  final BackupProblem _self;
  final $Res Function(BackupProblem) _then;

/// Create a copy of BackupProblem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? severity = null,Object? section = freezed,Object? path = freezed,Object? message = null,}) {
  return _then(BackupProblem(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as BackupProblemCode,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as ProblemSeverity,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupProblem].
extension BackupProblemPatterns on BackupProblem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupProblem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupProblem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupProblem value)  $default,){
final _that = this;
switch (_that) {
case _BackupProblem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupProblem value)?  $default,){
final _that = this;
switch (_that) {
case _BackupProblem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( BackupProblemCode code,  ProblemSeverity severity,  String? section,  String? path,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupProblem() when $default != null:
return $default(_that.code,_that.severity,_that.section,_that.path,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( BackupProblemCode code,  ProblemSeverity severity,  String? section,  String? path,  String message)  $default,) {final _that = this;
switch (_that) {
case _BackupProblem():
return $default(_that.code,_that.severity,_that.section,_that.path,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( BackupProblemCode code,  ProblemSeverity severity,  String? section,  String? path,  String message)?  $default,) {final _that = this;
switch (_that) {
case _BackupProblem() when $default != null:
return $default(_that.code,_that.severity,_that.section,_that.path,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _BackupProblem implements BackupProblem {
  const _BackupProblem({required this.code, required this.severity, this.section, this.path, required this.message});
  

@override final  BackupProblemCode code;
@override final  ProblemSeverity severity;
@override final  String? section;
@override final  String? path;
@override final  String message;

/// Create a copy of BackupProblem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupProblemCopyWith<_BackupProblem> get copyWith => __$BackupProblemCopyWithImpl<_BackupProblem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupProblem&&(identical(other.code, code) || other.code == code)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.section, section) || other.section == section)&&(identical(other.path, path) || other.path == path)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,severity,section,path,message);
}

@override
String toString() {
    return 'BackupProblem(code: $code, severity: $severity, section: $section, path: $path, message: $message)';
}


}

/// @nodoc
abstract mixin class _$BackupProblemCopyWith<$Res> implements $BackupProblemCopyWith<$Res> {
  factory _$BackupProblemCopyWith(_BackupProblem value, $Res Function(_BackupProblem) _then) = __$BackupProblemCopyWithImpl;
@override @useResult
$Res call({
 BackupProblemCode code, ProblemSeverity severity, String? section, String? path, String message
});




}
/// @nodoc
class __$BackupProblemCopyWithImpl<$Res>
    implements _$BackupProblemCopyWith<$Res> {
  __$BackupProblemCopyWithImpl(this._self, this._then);

  final _BackupProblem _self;
  final $Res Function(_BackupProblem) _then;

/// Create a copy of BackupProblem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? severity = null,Object? section = freezed,Object? path = freezed,Object? message = null,}) {
  return _then(_BackupProblem(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as BackupProblemCode,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as ProblemSeverity,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as String?,path: freezed == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String?,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BackupSummary {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummary);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupSummary()';
}


}

/// @nodoc
class $BackupSummaryCopyWith<$Res>  {
$BackupSummaryCopyWith(BackupSummary _, $Res Function(BackupSummary) __);
}


/// Adds pattern-matching-related methods to [BackupSummary].
extension BackupSummaryPatterns on BackupSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupSummaryGeneral value)?  general,TResult Function( BackupSummaryNtpServer value)?  ntpServer,TResult Function( BackupSummaryNtpBuiltIn value)?  ntpBuiltIn,TResult Function( BackupSummarySources value)?  sources,TResult Function( BackupSummarySubscriptions value)?  subscriptions,TResult Function( BackupSummaryStations value)?  stations,TResult Function( BackupSummaryMonitor value)?  monitor,TResult Function( BackupSummaryLocate value)?  locate,TResult Function( BackupSummaryDisplay value)?  display,TResult Function( BackupSummaryChannelPrefs value)?  channelPrefs,TResult Function( BackupSummaryMap value)?  map,TResult Function( BackupSummaryKeybindings value)?  keybindings,TResult Function( BackupSummaryWorkspace value)?  workspace,TResult Function( BackupSummaryWindow value)?  window,TResult Function( BackupSummaryResponses value)?  responses,TResult Function( BackupSummaryNewerSchema value)?  newerSchema,TResult Function( BackupSummaryEmpty value)?  empty,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupSummaryGeneral() when general != null:
return general(_that);case BackupSummaryNtpServer() when ntpServer != null:
return ntpServer(_that);case BackupSummaryNtpBuiltIn() when ntpBuiltIn != null:
return ntpBuiltIn(_that);case BackupSummarySources() when sources != null:
return sources(_that);case BackupSummarySubscriptions() when subscriptions != null:
return subscriptions(_that);case BackupSummaryStations() when stations != null:
return stations(_that);case BackupSummaryMonitor() when monitor != null:
return monitor(_that);case BackupSummaryLocate() when locate != null:
return locate(_that);case BackupSummaryDisplay() when display != null:
return display(_that);case BackupSummaryChannelPrefs() when channelPrefs != null:
return channelPrefs(_that);case BackupSummaryMap() when map != null:
return map(_that);case BackupSummaryKeybindings() when keybindings != null:
return keybindings(_that);case BackupSummaryWorkspace() when workspace != null:
return workspace(_that);case BackupSummaryWindow() when window != null:
return window(_that);case BackupSummaryResponses() when responses != null:
return responses(_that);case BackupSummaryNewerSchema() when newerSchema != null:
return newerSchema(_that);case BackupSummaryEmpty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupSummaryGeneral value)  general,required TResult Function( BackupSummaryNtpServer value)  ntpServer,required TResult Function( BackupSummaryNtpBuiltIn value)  ntpBuiltIn,required TResult Function( BackupSummarySources value)  sources,required TResult Function( BackupSummarySubscriptions value)  subscriptions,required TResult Function( BackupSummaryStations value)  stations,required TResult Function( BackupSummaryMonitor value)  monitor,required TResult Function( BackupSummaryLocate value)  locate,required TResult Function( BackupSummaryDisplay value)  display,required TResult Function( BackupSummaryChannelPrefs value)  channelPrefs,required TResult Function( BackupSummaryMap value)  map,required TResult Function( BackupSummaryKeybindings value)  keybindings,required TResult Function( BackupSummaryWorkspace value)  workspace,required TResult Function( BackupSummaryWindow value)  window,required TResult Function( BackupSummaryResponses value)  responses,required TResult Function( BackupSummaryNewerSchema value)  newerSchema,required TResult Function( BackupSummaryEmpty value)  empty,}){
final _that = this;
switch (_that) {
case BackupSummaryGeneral():
return general(_that);case BackupSummaryNtpServer():
return ntpServer(_that);case BackupSummaryNtpBuiltIn():
return ntpBuiltIn(_that);case BackupSummarySources():
return sources(_that);case BackupSummarySubscriptions():
return subscriptions(_that);case BackupSummaryStations():
return stations(_that);case BackupSummaryMonitor():
return monitor(_that);case BackupSummaryLocate():
return locate(_that);case BackupSummaryDisplay():
return display(_that);case BackupSummaryChannelPrefs():
return channelPrefs(_that);case BackupSummaryMap():
return map(_that);case BackupSummaryKeybindings():
return keybindings(_that);case BackupSummaryWorkspace():
return workspace(_that);case BackupSummaryWindow():
return window(_that);case BackupSummaryResponses():
return responses(_that);case BackupSummaryNewerSchema():
return newerSchema(_that);case BackupSummaryEmpty():
return empty(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupSummaryGeneral value)?  general,TResult? Function( BackupSummaryNtpServer value)?  ntpServer,TResult? Function( BackupSummaryNtpBuiltIn value)?  ntpBuiltIn,TResult? Function( BackupSummarySources value)?  sources,TResult? Function( BackupSummarySubscriptions value)?  subscriptions,TResult? Function( BackupSummaryStations value)?  stations,TResult? Function( BackupSummaryMonitor value)?  monitor,TResult? Function( BackupSummaryLocate value)?  locate,TResult? Function( BackupSummaryDisplay value)?  display,TResult? Function( BackupSummaryChannelPrefs value)?  channelPrefs,TResult? Function( BackupSummaryMap value)?  map,TResult? Function( BackupSummaryKeybindings value)?  keybindings,TResult? Function( BackupSummaryWorkspace value)?  workspace,TResult? Function( BackupSummaryWindow value)?  window,TResult? Function( BackupSummaryResponses value)?  responses,TResult? Function( BackupSummaryNewerSchema value)?  newerSchema,TResult? Function( BackupSummaryEmpty value)?  empty,}){
final _that = this;
switch (_that) {
case BackupSummaryGeneral() when general != null:
return general(_that);case BackupSummaryNtpServer() when ntpServer != null:
return ntpServer(_that);case BackupSummaryNtpBuiltIn() when ntpBuiltIn != null:
return ntpBuiltIn(_that);case BackupSummarySources() when sources != null:
return sources(_that);case BackupSummarySubscriptions() when subscriptions != null:
return subscriptions(_that);case BackupSummaryStations() when stations != null:
return stations(_that);case BackupSummaryMonitor() when monitor != null:
return monitor(_that);case BackupSummaryLocate() when locate != null:
return locate(_that);case BackupSummaryDisplay() when display != null:
return display(_that);case BackupSummaryChannelPrefs() when channelPrefs != null:
return channelPrefs(_that);case BackupSummaryMap() when map != null:
return map(_that);case BackupSummaryKeybindings() when keybindings != null:
return keybindings(_that);case BackupSummaryWorkspace() when workspace != null:
return workspace(_that);case BackupSummaryWindow() when window != null:
return window(_that);case BackupSummaryResponses() when responses != null:
return responses(_that);case BackupSummaryNewerSchema() when newerSchema != null:
return newerSchema(_that);case BackupSummaryEmpty() when empty != null:
return empty(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme)?  general,TResult Function( String host)?  ntpServer,TResult Function()?  ntpBuiltIn,TResult Function( int count,  List<String> names)?  sources,TResult Function( int pinned,  int unpinned)?  subscriptions,TResult Function( int historyStations,  PickerMode picker)?  stations,TResult Function( double stepS,  double windowS,  double notifyMagnitude)?  monitor,TResult Function( String model,  bool stationTerms)?  locate,TResult Function( Density density,  PickDisplay pickDisplay,  SpectroPalette palette,  double spectroWindowS)?  display,TResult Function( int channels)?  channelPrefs,TResult Function( MapBase base)?  map,TResult Function( int overrides)?  keybindings,TResult Function( int rows)?  workspace,TResult Function( int windows)?  window,TResult Function( int epochs,  int imported,  int downloaded,  int stations)?  responses,TResult Function( int schema)?  newerSchema,TResult Function()?  empty,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupSummaryGeneral() when general != null:
return general(_that.locale,_that.timezone,_that.theme);case BackupSummaryNtpServer() when ntpServer != null:
return ntpServer(_that.host);case BackupSummaryNtpBuiltIn() when ntpBuiltIn != null:
return ntpBuiltIn();case BackupSummarySources() when sources != null:
return sources(_that.count,_that.names);case BackupSummarySubscriptions() when subscriptions != null:
return subscriptions(_that.pinned,_that.unpinned);case BackupSummaryStations() when stations != null:
return stations(_that.historyStations,_that.picker);case BackupSummaryMonitor() when monitor != null:
return monitor(_that.stepS,_that.windowS,_that.notifyMagnitude);case BackupSummaryLocate() when locate != null:
return locate(_that.model,_that.stationTerms);case BackupSummaryDisplay() when display != null:
return display(_that.density,_that.pickDisplay,_that.palette,_that.spectroWindowS);case BackupSummaryChannelPrefs() when channelPrefs != null:
return channelPrefs(_that.channels);case BackupSummaryMap() when map != null:
return map(_that.base);case BackupSummaryKeybindings() when keybindings != null:
return keybindings(_that.overrides);case BackupSummaryWorkspace() when workspace != null:
return workspace(_that.rows);case BackupSummaryWindow() when window != null:
return window(_that.windows);case BackupSummaryResponses() when responses != null:
return responses(_that.epochs,_that.imported,_that.downloaded,_that.stations);case BackupSummaryNewerSchema() when newerSchema != null:
return newerSchema(_that.schema);case BackupSummaryEmpty() when empty != null:
return empty();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme)  general,required TResult Function( String host)  ntpServer,required TResult Function()  ntpBuiltIn,required TResult Function( int count,  List<String> names)  sources,required TResult Function( int pinned,  int unpinned)  subscriptions,required TResult Function( int historyStations,  PickerMode picker)  stations,required TResult Function( double stepS,  double windowS,  double notifyMagnitude)  monitor,required TResult Function( String model,  bool stationTerms)  locate,required TResult Function( Density density,  PickDisplay pickDisplay,  SpectroPalette palette,  double spectroWindowS)  display,required TResult Function( int channels)  channelPrefs,required TResult Function( MapBase base)  map,required TResult Function( int overrides)  keybindings,required TResult Function( int rows)  workspace,required TResult Function( int windows)  window,required TResult Function( int epochs,  int imported,  int downloaded,  int stations)  responses,required TResult Function( int schema)  newerSchema,required TResult Function()  empty,}) {final _that = this;
switch (_that) {
case BackupSummaryGeneral():
return general(_that.locale,_that.timezone,_that.theme);case BackupSummaryNtpServer():
return ntpServer(_that.host);case BackupSummaryNtpBuiltIn():
return ntpBuiltIn();case BackupSummarySources():
return sources(_that.count,_that.names);case BackupSummarySubscriptions():
return subscriptions(_that.pinned,_that.unpinned);case BackupSummaryStations():
return stations(_that.historyStations,_that.picker);case BackupSummaryMonitor():
return monitor(_that.stepS,_that.windowS,_that.notifyMagnitude);case BackupSummaryLocate():
return locate(_that.model,_that.stationTerms);case BackupSummaryDisplay():
return display(_that.density,_that.pickDisplay,_that.palette,_that.spectroWindowS);case BackupSummaryChannelPrefs():
return channelPrefs(_that.channels);case BackupSummaryMap():
return map(_that.base);case BackupSummaryKeybindings():
return keybindings(_that.overrides);case BackupSummaryWorkspace():
return workspace(_that.rows);case BackupSummaryWindow():
return window(_that.windows);case BackupSummaryResponses():
return responses(_that.epochs,_that.imported,_that.downloaded,_that.stations);case BackupSummaryNewerSchema():
return newerSchema(_that.schema);case BackupSummaryEmpty():
return empty();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme)?  general,TResult? Function( String host)?  ntpServer,TResult? Function()?  ntpBuiltIn,TResult? Function( int count,  List<String> names)?  sources,TResult? Function( int pinned,  int unpinned)?  subscriptions,TResult? Function( int historyStations,  PickerMode picker)?  stations,TResult? Function( double stepS,  double windowS,  double notifyMagnitude)?  monitor,TResult? Function( String model,  bool stationTerms)?  locate,TResult? Function( Density density,  PickDisplay pickDisplay,  SpectroPalette palette,  double spectroWindowS)?  display,TResult? Function( int channels)?  channelPrefs,TResult? Function( MapBase base)?  map,TResult? Function( int overrides)?  keybindings,TResult? Function( int rows)?  workspace,TResult? Function( int windows)?  window,TResult? Function( int epochs,  int imported,  int downloaded,  int stations)?  responses,TResult? Function( int schema)?  newerSchema,TResult? Function()?  empty,}) {final _that = this;
switch (_that) {
case BackupSummaryGeneral() when general != null:
return general(_that.locale,_that.timezone,_that.theme);case BackupSummaryNtpServer() when ntpServer != null:
return ntpServer(_that.host);case BackupSummaryNtpBuiltIn() when ntpBuiltIn != null:
return ntpBuiltIn();case BackupSummarySources() when sources != null:
return sources(_that.count,_that.names);case BackupSummarySubscriptions() when subscriptions != null:
return subscriptions(_that.pinned,_that.unpinned);case BackupSummaryStations() when stations != null:
return stations(_that.historyStations,_that.picker);case BackupSummaryMonitor() when monitor != null:
return monitor(_that.stepS,_that.windowS,_that.notifyMagnitude);case BackupSummaryLocate() when locate != null:
return locate(_that.model,_that.stationTerms);case BackupSummaryDisplay() when display != null:
return display(_that.density,_that.pickDisplay,_that.palette,_that.spectroWindowS);case BackupSummaryChannelPrefs() when channelPrefs != null:
return channelPrefs(_that.channels);case BackupSummaryMap() when map != null:
return map(_that.base);case BackupSummaryKeybindings() when keybindings != null:
return keybindings(_that.overrides);case BackupSummaryWorkspace() when workspace != null:
return workspace(_that.rows);case BackupSummaryWindow() when window != null:
return window(_that.windows);case BackupSummaryResponses() when responses != null:
return responses(_that.epochs,_that.imported,_that.downloaded,_that.stations);case BackupSummaryNewerSchema() when newerSchema != null:
return newerSchema(_that.schema);case BackupSummaryEmpty() when empty != null:
return empty();case _:
  return null;

}
}

}

/// @nodoc


class BackupSummaryGeneral implements BackupSummary {
  const BackupSummaryGeneral({required this.locale, required this.timezone, required this.theme});
  

 final  LocaleSetting locale;
 final  TimezoneSetting timezone;
 final  ThemeSetting theme;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryGeneralCopyWith<BackupSummaryGeneral> get copyWith => _$BackupSummaryGeneralCopyWithImpl<BackupSummaryGeneral>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryGeneral&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.theme, theme) || other.theme == theme));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locale,timezone,theme);
}

@override
String toString() {
    return 'BackupSummary.general(locale: $locale, timezone: $timezone, theme: $theme)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryGeneralCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryGeneralCopyWith(BackupSummaryGeneral value, $Res Function(BackupSummaryGeneral) _then) = _$BackupSummaryGeneralCopyWithImpl;
@useResult
$Res call({
 LocaleSetting locale, TimezoneSetting timezone, ThemeSetting theme
});




}
/// @nodoc
class _$BackupSummaryGeneralCopyWithImpl<$Res>
    implements $BackupSummaryGeneralCopyWith<$Res> {
  _$BackupSummaryGeneralCopyWithImpl(this._self, this._then);

  final BackupSummaryGeneral _self;
  final $Res Function(BackupSummaryGeneral) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? locale = null,Object? timezone = null,Object? theme = null,}) {
  return _then(BackupSummaryGeneral(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as LocaleSetting,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as TimezoneSetting,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeSetting,
  ));
}


}

/// @nodoc


class BackupSummaryNtpServer implements BackupSummary {
  const BackupSummaryNtpServer({required this.host});
  

 final  String host;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryNtpServerCopyWith<BackupSummaryNtpServer> get copyWith => _$BackupSummaryNtpServerCopyWithImpl<BackupSummaryNtpServer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryNtpServer&&(identical(other.host, host) || other.host == host));
}


@override
int get hashCode {
    return Object.hash(runtimeType,host);
}

@override
String toString() {
    return 'BackupSummary.ntpServer(host: $host)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryNtpServerCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryNtpServerCopyWith(BackupSummaryNtpServer value, $Res Function(BackupSummaryNtpServer) _then) = _$BackupSummaryNtpServerCopyWithImpl;
@useResult
$Res call({
 String host
});




}
/// @nodoc
class _$BackupSummaryNtpServerCopyWithImpl<$Res>
    implements $BackupSummaryNtpServerCopyWith<$Res> {
  _$BackupSummaryNtpServerCopyWithImpl(this._self, this._then);

  final BackupSummaryNtpServer _self;
  final $Res Function(BackupSummaryNtpServer) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? host = null,}) {
  return _then(BackupSummaryNtpServer(
host: null == host ? _self.host : host // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class BackupSummaryNtpBuiltIn implements BackupSummary {
  const BackupSummaryNtpBuiltIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryNtpBuiltIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupSummary.ntpBuiltIn()';
}


}




/// @nodoc


class BackupSummarySources implements BackupSummary {
  const BackupSummarySources({required this.count, required this.names});
  

 final  int count;
 final  List<String> names;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummarySourcesCopyWith<BackupSummarySources> get copyWith => _$BackupSummarySourcesCopyWithImpl<BackupSummarySources>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummarySources&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.names, names));
}


@override
int get hashCode {
    return Object.hash(runtimeType,count,const DeepCollectionEquality().hash(names));
}

@override
String toString() {
    return 'BackupSummary.sources(count: $count, names: $names)';
}


}

/// @nodoc
abstract mixin class $BackupSummarySourcesCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummarySourcesCopyWith(BackupSummarySources value, $Res Function(BackupSummarySources) _then) = _$BackupSummarySourcesCopyWithImpl;
@useResult
$Res call({
 int count, List<String> names
});




}
/// @nodoc
class _$BackupSummarySourcesCopyWithImpl<$Res>
    implements $BackupSummarySourcesCopyWith<$Res> {
  _$BackupSummarySourcesCopyWithImpl(this._self, this._then);

  final BackupSummarySources _self;
  final $Res Function(BackupSummarySources) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? count = null,Object? names = null,}) {
  return _then(BackupSummarySources(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,names: null == names ? _self.names : names // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class BackupSummarySubscriptions implements BackupSummary {
  const BackupSummarySubscriptions({required this.pinned, required this.unpinned});
  

 final  int pinned;
 final  int unpinned;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummarySubscriptionsCopyWith<BackupSummarySubscriptions> get copyWith => _$BackupSummarySubscriptionsCopyWithImpl<BackupSummarySubscriptions>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummarySubscriptions&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.unpinned, unpinned) || other.unpinned == unpinned));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pinned,unpinned);
}

@override
String toString() {
    return 'BackupSummary.subscriptions(pinned: $pinned, unpinned: $unpinned)';
}


}

/// @nodoc
abstract mixin class $BackupSummarySubscriptionsCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummarySubscriptionsCopyWith(BackupSummarySubscriptions value, $Res Function(BackupSummarySubscriptions) _then) = _$BackupSummarySubscriptionsCopyWithImpl;
@useResult
$Res call({
 int pinned, int unpinned
});




}
/// @nodoc
class _$BackupSummarySubscriptionsCopyWithImpl<$Res>
    implements $BackupSummarySubscriptionsCopyWith<$Res> {
  _$BackupSummarySubscriptionsCopyWithImpl(this._self, this._then);

  final BackupSummarySubscriptions _self;
  final $Res Function(BackupSummarySubscriptions) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pinned = null,Object? unpinned = null,}) {
  return _then(BackupSummarySubscriptions(
pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as int,unpinned: null == unpinned ? _self.unpinned : unpinned // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupSummaryStations implements BackupSummary {
  const BackupSummaryStations({required this.historyStations, required this.picker});
  

 final  int historyStations;
 final  PickerMode picker;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryStationsCopyWith<BackupSummaryStations> get copyWith => _$BackupSummaryStationsCopyWithImpl<BackupSummaryStations>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryStations&&(identical(other.historyStations, historyStations) || other.historyStations == historyStations)&&(identical(other.picker, picker) || other.picker == picker));
}


@override
int get hashCode {
    return Object.hash(runtimeType,historyStations,picker);
}

@override
String toString() {
    return 'BackupSummary.stations(historyStations: $historyStations, picker: $picker)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryStationsCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryStationsCopyWith(BackupSummaryStations value, $Res Function(BackupSummaryStations) _then) = _$BackupSummaryStationsCopyWithImpl;
@useResult
$Res call({
 int historyStations, PickerMode picker
});




}
/// @nodoc
class _$BackupSummaryStationsCopyWithImpl<$Res>
    implements $BackupSummaryStationsCopyWith<$Res> {
  _$BackupSummaryStationsCopyWithImpl(this._self, this._then);

  final BackupSummaryStations _self;
  final $Res Function(BackupSummaryStations) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? historyStations = null,Object? picker = null,}) {
  return _then(BackupSummaryStations(
historyStations: null == historyStations ? _self.historyStations : historyStations // ignore: cast_nullable_to_non_nullable
as int,picker: null == picker ? _self.picker : picker // ignore: cast_nullable_to_non_nullable
as PickerMode,
  ));
}


}

/// @nodoc


class BackupSummaryMonitor implements BackupSummary {
  const BackupSummaryMonitor({required this.stepS, required this.windowS, required this.notifyMagnitude});
  

 final  double stepS;
 final  double windowS;
 final  double notifyMagnitude;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryMonitorCopyWith<BackupSummaryMonitor> get copyWith => _$BackupSummaryMonitorCopyWithImpl<BackupSummaryMonitor>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryMonitor&&(identical(other.stepS, stepS) || other.stepS == stepS)&&(identical(other.windowS, windowS) || other.windowS == windowS)&&(identical(other.notifyMagnitude, notifyMagnitude) || other.notifyMagnitude == notifyMagnitude));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stepS,windowS,notifyMagnitude);
}

@override
String toString() {
    return 'BackupSummary.monitor(stepS: $stepS, windowS: $windowS, notifyMagnitude: $notifyMagnitude)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryMonitorCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryMonitorCopyWith(BackupSummaryMonitor value, $Res Function(BackupSummaryMonitor) _then) = _$BackupSummaryMonitorCopyWithImpl;
@useResult
$Res call({
 double stepS, double windowS, double notifyMagnitude
});




}
/// @nodoc
class _$BackupSummaryMonitorCopyWithImpl<$Res>
    implements $BackupSummaryMonitorCopyWith<$Res> {
  _$BackupSummaryMonitorCopyWithImpl(this._self, this._then);

  final BackupSummaryMonitor _self;
  final $Res Function(BackupSummaryMonitor) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? stepS = null,Object? windowS = null,Object? notifyMagnitude = null,}) {
  return _then(BackupSummaryMonitor(
stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as double,windowS: null == windowS ? _self.windowS : windowS // ignore: cast_nullable_to_non_nullable
as double,notifyMagnitude: null == notifyMagnitude ? _self.notifyMagnitude : notifyMagnitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class BackupSummaryLocate implements BackupSummary {
  const BackupSummaryLocate({required this.model, required this.stationTerms});
  

 final  String model;
 final  bool stationTerms;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryLocateCopyWith<BackupSummaryLocate> get copyWith => _$BackupSummaryLocateCopyWithImpl<BackupSummaryLocate>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryLocate&&(identical(other.model, model) || other.model == model)&&(identical(other.stationTerms, stationTerms) || other.stationTerms == stationTerms));
}


@override
int get hashCode {
    return Object.hash(runtimeType,model,stationTerms);
}

@override
String toString() {
    return 'BackupSummary.locate(model: $model, stationTerms: $stationTerms)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryLocateCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryLocateCopyWith(BackupSummaryLocate value, $Res Function(BackupSummaryLocate) _then) = _$BackupSummaryLocateCopyWithImpl;
@useResult
$Res call({
 String model, bool stationTerms
});




}
/// @nodoc
class _$BackupSummaryLocateCopyWithImpl<$Res>
    implements $BackupSummaryLocateCopyWith<$Res> {
  _$BackupSummaryLocateCopyWithImpl(this._self, this._then);

  final BackupSummaryLocate _self;
  final $Res Function(BackupSummaryLocate) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? model = null,Object? stationTerms = null,}) {
  return _then(BackupSummaryLocate(
model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,stationTerms: null == stationTerms ? _self.stationTerms : stationTerms // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BackupSummaryDisplay implements BackupSummary {
  const BackupSummaryDisplay({required this.density, required this.pickDisplay, required this.palette, required this.spectroWindowS});
  

 final  Density density;
 final  PickDisplay pickDisplay;
 final  SpectroPalette palette;
 final  double spectroWindowS;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryDisplayCopyWith<BackupSummaryDisplay> get copyWith => _$BackupSummaryDisplayCopyWithImpl<BackupSummaryDisplay>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryDisplay&&(identical(other.density, density) || other.density == density)&&(identical(other.pickDisplay, pickDisplay) || other.pickDisplay == pickDisplay)&&(identical(other.palette, palette) || other.palette == palette)&&(identical(other.spectroWindowS, spectroWindowS) || other.spectroWindowS == spectroWindowS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,density,pickDisplay,palette,spectroWindowS);
}

@override
String toString() {
    return 'BackupSummary.display(density: $density, pickDisplay: $pickDisplay, palette: $palette, spectroWindowS: $spectroWindowS)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryDisplayCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryDisplayCopyWith(BackupSummaryDisplay value, $Res Function(BackupSummaryDisplay) _then) = _$BackupSummaryDisplayCopyWithImpl;
@useResult
$Res call({
 Density density, PickDisplay pickDisplay, SpectroPalette palette, double spectroWindowS
});




}
/// @nodoc
class _$BackupSummaryDisplayCopyWithImpl<$Res>
    implements $BackupSummaryDisplayCopyWith<$Res> {
  _$BackupSummaryDisplayCopyWithImpl(this._self, this._then);

  final BackupSummaryDisplay _self;
  final $Res Function(BackupSummaryDisplay) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? density = null,Object? pickDisplay = null,Object? palette = null,Object? spectroWindowS = null,}) {
  return _then(BackupSummaryDisplay(
density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as Density,pickDisplay: null == pickDisplay ? _self.pickDisplay : pickDisplay // ignore: cast_nullable_to_non_nullable
as PickDisplay,palette: null == palette ? _self.palette : palette // ignore: cast_nullable_to_non_nullable
as SpectroPalette,spectroWindowS: null == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class BackupSummaryChannelPrefs implements BackupSummary {
  const BackupSummaryChannelPrefs({required this.channels});
  

 final  int channels;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryChannelPrefsCopyWith<BackupSummaryChannelPrefs> get copyWith => _$BackupSummaryChannelPrefsCopyWithImpl<BackupSummaryChannelPrefs>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryChannelPrefs&&(identical(other.channels, channels) || other.channels == channels));
}


@override
int get hashCode {
    return Object.hash(runtimeType,channels);
}

@override
String toString() {
    return 'BackupSummary.channelPrefs(channels: $channels)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryChannelPrefsCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryChannelPrefsCopyWith(BackupSummaryChannelPrefs value, $Res Function(BackupSummaryChannelPrefs) _then) = _$BackupSummaryChannelPrefsCopyWithImpl;
@useResult
$Res call({
 int channels
});




}
/// @nodoc
class _$BackupSummaryChannelPrefsCopyWithImpl<$Res>
    implements $BackupSummaryChannelPrefsCopyWith<$Res> {
  _$BackupSummaryChannelPrefsCopyWithImpl(this._self, this._then);

  final BackupSummaryChannelPrefs _self;
  final $Res Function(BackupSummaryChannelPrefs) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? channels = null,}) {
  return _then(BackupSummaryChannelPrefs(
channels: null == channels ? _self.channels : channels // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupSummaryMap implements BackupSummary {
  const BackupSummaryMap({required this.base});
  

 final  MapBase base;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryMapCopyWith<BackupSummaryMap> get copyWith => _$BackupSummaryMapCopyWithImpl<BackupSummaryMap>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryMap&&(identical(other.base, base) || other.base == base));
}


@override
int get hashCode {
    return Object.hash(runtimeType,base);
}

@override
String toString() {
    return 'BackupSummary.map(base: $base)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryMapCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryMapCopyWith(BackupSummaryMap value, $Res Function(BackupSummaryMap) _then) = _$BackupSummaryMapCopyWithImpl;
@useResult
$Res call({
 MapBase base
});




}
/// @nodoc
class _$BackupSummaryMapCopyWithImpl<$Res>
    implements $BackupSummaryMapCopyWith<$Res> {
  _$BackupSummaryMapCopyWithImpl(this._self, this._then);

  final BackupSummaryMap _self;
  final $Res Function(BackupSummaryMap) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? base = null,}) {
  return _then(BackupSummaryMap(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as MapBase,
  ));
}


}

/// @nodoc


class BackupSummaryKeybindings implements BackupSummary {
  const BackupSummaryKeybindings({required this.overrides});
  

 final  int overrides;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryKeybindingsCopyWith<BackupSummaryKeybindings> get copyWith => _$BackupSummaryKeybindingsCopyWithImpl<BackupSummaryKeybindings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryKeybindings&&(identical(other.overrides, overrides) || other.overrides == overrides));
}


@override
int get hashCode {
    return Object.hash(runtimeType,overrides);
}

@override
String toString() {
    return 'BackupSummary.keybindings(overrides: $overrides)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryKeybindingsCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryKeybindingsCopyWith(BackupSummaryKeybindings value, $Res Function(BackupSummaryKeybindings) _then) = _$BackupSummaryKeybindingsCopyWithImpl;
@useResult
$Res call({
 int overrides
});




}
/// @nodoc
class _$BackupSummaryKeybindingsCopyWithImpl<$Res>
    implements $BackupSummaryKeybindingsCopyWith<$Res> {
  _$BackupSummaryKeybindingsCopyWithImpl(this._self, this._then);

  final BackupSummaryKeybindings _self;
  final $Res Function(BackupSummaryKeybindings) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? overrides = null,}) {
  return _then(BackupSummaryKeybindings(
overrides: null == overrides ? _self.overrides : overrides // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupSummaryWorkspace implements BackupSummary {
  const BackupSummaryWorkspace({required this.rows});
  

 final  int rows;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryWorkspaceCopyWith<BackupSummaryWorkspace> get copyWith => _$BackupSummaryWorkspaceCopyWithImpl<BackupSummaryWorkspace>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryWorkspace&&(identical(other.rows, rows) || other.rows == rows));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rows);
}

@override
String toString() {
    return 'BackupSummary.workspace(rows: $rows)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryWorkspaceCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryWorkspaceCopyWith(BackupSummaryWorkspace value, $Res Function(BackupSummaryWorkspace) _then) = _$BackupSummaryWorkspaceCopyWithImpl;
@useResult
$Res call({
 int rows
});




}
/// @nodoc
class _$BackupSummaryWorkspaceCopyWithImpl<$Res>
    implements $BackupSummaryWorkspaceCopyWith<$Res> {
  _$BackupSummaryWorkspaceCopyWithImpl(this._self, this._then);

  final BackupSummaryWorkspace _self;
  final $Res Function(BackupSummaryWorkspace) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rows = null,}) {
  return _then(BackupSummaryWorkspace(
rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupSummaryWindow implements BackupSummary {
  const BackupSummaryWindow({required this.windows});
  

 final  int windows;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryWindowCopyWith<BackupSummaryWindow> get copyWith => _$BackupSummaryWindowCopyWithImpl<BackupSummaryWindow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryWindow&&(identical(other.windows, windows) || other.windows == windows));
}


@override
int get hashCode {
    return Object.hash(runtimeType,windows);
}

@override
String toString() {
    return 'BackupSummary.window(windows: $windows)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryWindowCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryWindowCopyWith(BackupSummaryWindow value, $Res Function(BackupSummaryWindow) _then) = _$BackupSummaryWindowCopyWithImpl;
@useResult
$Res call({
 int windows
});




}
/// @nodoc
class _$BackupSummaryWindowCopyWithImpl<$Res>
    implements $BackupSummaryWindowCopyWith<$Res> {
  _$BackupSummaryWindowCopyWithImpl(this._self, this._then);

  final BackupSummaryWindow _self;
  final $Res Function(BackupSummaryWindow) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? windows = null,}) {
  return _then(BackupSummaryWindow(
windows: null == windows ? _self.windows : windows // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupSummaryResponses implements BackupSummary {
  const BackupSummaryResponses({required this.epochs, required this.imported, required this.downloaded, required this.stations});
  

 final  int epochs;
 final  int imported;
 final  int downloaded;
 final  int stations;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryResponsesCopyWith<BackupSummaryResponses> get copyWith => _$BackupSummaryResponsesCopyWithImpl<BackupSummaryResponses>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryResponses&&(identical(other.epochs, epochs) || other.epochs == epochs)&&(identical(other.imported, imported) || other.imported == imported)&&(identical(other.downloaded, downloaded) || other.downloaded == downloaded)&&(identical(other.stations, stations) || other.stations == stations));
}


@override
int get hashCode {
    return Object.hash(runtimeType,epochs,imported,downloaded,stations);
}

@override
String toString() {
    return 'BackupSummary.responses(epochs: $epochs, imported: $imported, downloaded: $downloaded, stations: $stations)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryResponsesCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryResponsesCopyWith(BackupSummaryResponses value, $Res Function(BackupSummaryResponses) _then) = _$BackupSummaryResponsesCopyWithImpl;
@useResult
$Res call({
 int epochs, int imported, int downloaded, int stations
});




}
/// @nodoc
class _$BackupSummaryResponsesCopyWithImpl<$Res>
    implements $BackupSummaryResponsesCopyWith<$Res> {
  _$BackupSummaryResponsesCopyWithImpl(this._self, this._then);

  final BackupSummaryResponses _self;
  final $Res Function(BackupSummaryResponses) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? epochs = null,Object? imported = null,Object? downloaded = null,Object? stations = null,}) {
  return _then(BackupSummaryResponses(
epochs: null == epochs ? _self.epochs : epochs // ignore: cast_nullable_to_non_nullable
as int,imported: null == imported ? _self.imported : imported // ignore: cast_nullable_to_non_nullable
as int,downloaded: null == downloaded ? _self.downloaded : downloaded // ignore: cast_nullable_to_non_nullable
as int,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupSummaryNewerSchema implements BackupSummary {
  const BackupSummaryNewerSchema({required this.schema});
  

 final  int schema;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSummaryNewerSchemaCopyWith<BackupSummaryNewerSchema> get copyWith => _$BackupSummaryNewerSchemaCopyWithImpl<BackupSummaryNewerSchema>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryNewerSchema&&(identical(other.schema, schema) || other.schema == schema));
}


@override
int get hashCode {
    return Object.hash(runtimeType,schema);
}

@override
String toString() {
    return 'BackupSummary.newerSchema(schema: $schema)';
}


}

/// @nodoc
abstract mixin class $BackupSummaryNewerSchemaCopyWith<$Res> implements $BackupSummaryCopyWith<$Res> {
  factory $BackupSummaryNewerSchemaCopyWith(BackupSummaryNewerSchema value, $Res Function(BackupSummaryNewerSchema) _then) = _$BackupSummaryNewerSchemaCopyWithImpl;
@useResult
$Res call({
 int schema
});




}
/// @nodoc
class _$BackupSummaryNewerSchemaCopyWithImpl<$Res>
    implements $BackupSummaryNewerSchemaCopyWith<$Res> {
  _$BackupSummaryNewerSchemaCopyWithImpl(this._self, this._then);

  final BackupSummaryNewerSchema _self;
  final $Res Function(BackupSummaryNewerSchema) _then;

/// Create a copy of BackupSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? schema = null,}) {
  return _then(BackupSummaryNewerSchema(
schema: null == schema ? _self.schema : schema // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BackupSummaryEmpty implements BackupSummary {
  const BackupSummaryEmpty();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSummaryEmpty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupSummary.empty()';
}


}




/// @nodoc
mixin _$DownloadedInfo {

 int get items; int get bytes;
/// Create a copy of DownloadedInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DownloadedInfoCopyWith<DownloadedInfo> get copyWith => _$DownloadedInfoCopyWithImpl<DownloadedInfo>(this as DownloadedInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DownloadedInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DownloadedInfo&&(identical(other.items, _this.items) || other.items == _this.items)&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes));
}


@override
int get hashCode {
  final _this = this as DownloadedInfo;
  return Object.hash(runtimeType,_this.items,_this.bytes);
}

@override
String toString() {
  final _this = this as DownloadedInfo;
  return 'DownloadedInfo(items: ${_this.items}, bytes: ${_this.bytes})';
}


}

/// @nodoc
abstract mixin class $DownloadedInfoCopyWith<$Res>  {
  factory $DownloadedInfoCopyWith(DownloadedInfo value, $Res Function(DownloadedInfo) _then) = _$DownloadedInfoCopyWithImpl;
@useResult
$Res call({
 int items, int bytes
});




}
/// @nodoc
class _$DownloadedInfoCopyWithImpl<$Res>
    implements $DownloadedInfoCopyWith<$Res> {
  _$DownloadedInfoCopyWithImpl(this._self, this._then);

  final DownloadedInfo _self;
  final $Res Function(DownloadedInfo) _then;

/// Create a copy of DownloadedInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? bytes = null,}) {
  return _then(DownloadedInfo(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DownloadedInfo].
extension DownloadedInfoPatterns on DownloadedInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DownloadedInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DownloadedInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DownloadedInfo value)  $default,){
final _that = this;
switch (_that) {
case _DownloadedInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DownloadedInfo value)?  $default,){
final _that = this;
switch (_that) {
case _DownloadedInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int items,  int bytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DownloadedInfo() when $default != null:
return $default(_that.items,_that.bytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int items,  int bytes)  $default,) {final _that = this;
switch (_that) {
case _DownloadedInfo():
return $default(_that.items,_that.bytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int items,  int bytes)?  $default,) {final _that = this;
switch (_that) {
case _DownloadedInfo() when $default != null:
return $default(_that.items,_that.bytes);case _:
  return null;

}
}

}

/// @nodoc


class _DownloadedInfo implements DownloadedInfo {
  const _DownloadedInfo({required this.items, required this.bytes});
  

@override final  int items;
@override final  int bytes;

/// Create a copy of DownloadedInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DownloadedInfoCopyWith<_DownloadedInfo> get copyWith => __$DownloadedInfoCopyWithImpl<_DownloadedInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DownloadedInfo&&(identical(other.items, items) || other.items == items)&&(identical(other.bytes, bytes) || other.bytes == bytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,items,bytes);
}

@override
String toString() {
    return 'DownloadedInfo(items: $items, bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class _$DownloadedInfoCopyWith<$Res> implements $DownloadedInfoCopyWith<$Res> {
  factory _$DownloadedInfoCopyWith(_DownloadedInfo value, $Res Function(_DownloadedInfo) _then) = __$DownloadedInfoCopyWithImpl;
@override @useResult
$Res call({
 int items, int bytes
});




}
/// @nodoc
class __$DownloadedInfoCopyWithImpl<$Res>
    implements _$DownloadedInfoCopyWith<$Res> {
  __$DownloadedInfoCopyWithImpl(this._self, this._then);

  final _DownloadedInfo _self;
  final $Res Function(_DownloadedInfo) _then;

/// Create a copy of DownloadedInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? bytes = null,}) {
  return _then(_DownloadedInfo(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BackupSectionInfo {

 SectionName get section; BackupSummary get summary; int get bytes; int? get items; bool get defaultExport; bool get readOnly; DownloadedInfo? get downloaded;
/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSectionInfoCopyWith<BackupSectionInfo> get copyWith => _$BackupSectionInfoCopyWithImpl<BackupSectionInfo>(this as BackupSectionInfo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupSectionInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSectionInfo&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes)&&(identical(other.items, _this.items) || other.items == _this.items)&&(identical(other.defaultExport, _this.defaultExport) || other.defaultExport == _this.defaultExport)&&(identical(other.readOnly, _this.readOnly) || other.readOnly == _this.readOnly)&&(identical(other.downloaded, _this.downloaded) || other.downloaded == _this.downloaded));
}


@override
int get hashCode {
  final _this = this as BackupSectionInfo;
  return Object.hash(runtimeType,_this.section,_this.summary,_this.bytes,_this.items,_this.defaultExport,_this.readOnly,_this.downloaded);
}

@override
String toString() {
  final _this = this as BackupSectionInfo;
  return 'BackupSectionInfo(section: ${_this.section}, summary: ${_this.summary}, bytes: ${_this.bytes}, items: ${_this.items}, defaultExport: ${_this.defaultExport}, readOnly: ${_this.readOnly}, downloaded: ${_this.downloaded})';
}


}

/// @nodoc
abstract mixin class $BackupSectionInfoCopyWith<$Res>  {
  factory $BackupSectionInfoCopyWith(BackupSectionInfo value, $Res Function(BackupSectionInfo) _then) = _$BackupSectionInfoCopyWithImpl;
@useResult
$Res call({
 SectionName section, BackupSummary summary, int bytes, int? items, bool defaultExport, bool readOnly, DownloadedInfo? downloaded
});


$BackupSummaryCopyWith<$Res> get summary;$DownloadedInfoCopyWith<$Res>? get downloaded;

}
/// @nodoc
class _$BackupSectionInfoCopyWithImpl<$Res>
    implements $BackupSectionInfoCopyWith<$Res> {
  _$BackupSectionInfoCopyWithImpl(this._self, this._then);

  final BackupSectionInfo _self;
  final $Res Function(BackupSectionInfo) _then;

/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? section = null,Object? summary = null,Object? bytes = null,Object? items = freezed,Object? defaultExport = null,Object? readOnly = null,Object? downloaded = freezed,}) {
  return _then(BackupSectionInfo(
section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionName,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BackupSummary,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int?,defaultExport: null == defaultExport ? _self.defaultExport : defaultExport // ignore: cast_nullable_to_non_nullable
as bool,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,downloaded: freezed == downloaded ? _self.downloaded : downloaded // ignore: cast_nullable_to_non_nullable
as DownloadedInfo?,
  ));
}
/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupSummaryCopyWith<$Res> get summary {
  
  return $BackupSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadedInfoCopyWith<$Res>? get downloaded {
    if (_self.downloaded == null) {
    return null;
  }

  return $DownloadedInfoCopyWith<$Res>(_self.downloaded!, (value) {
    return _then(_self.copyWith(downloaded: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackupSectionInfo].
extension BackupSectionInfoPatterns on BackupSectionInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupSectionInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupSectionInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupSectionInfo value)  $default,){
final _that = this;
switch (_that) {
case _BackupSectionInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupSectionInfo value)?  $default,){
final _that = this;
switch (_that) {
case _BackupSectionInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SectionName section,  BackupSummary summary,  int bytes,  int? items,  bool defaultExport,  bool readOnly,  DownloadedInfo? downloaded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupSectionInfo() when $default != null:
return $default(_that.section,_that.summary,_that.bytes,_that.items,_that.defaultExport,_that.readOnly,_that.downloaded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SectionName section,  BackupSummary summary,  int bytes,  int? items,  bool defaultExport,  bool readOnly,  DownloadedInfo? downloaded)  $default,) {final _that = this;
switch (_that) {
case _BackupSectionInfo():
return $default(_that.section,_that.summary,_that.bytes,_that.items,_that.defaultExport,_that.readOnly,_that.downloaded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SectionName section,  BackupSummary summary,  int bytes,  int? items,  bool defaultExport,  bool readOnly,  DownloadedInfo? downloaded)?  $default,) {final _that = this;
switch (_that) {
case _BackupSectionInfo() when $default != null:
return $default(_that.section,_that.summary,_that.bytes,_that.items,_that.defaultExport,_that.readOnly,_that.downloaded);case _:
  return null;

}
}

}

/// @nodoc


class _BackupSectionInfo implements BackupSectionInfo {
  const _BackupSectionInfo({required this.section, required this.summary, required this.bytes, required this.items, required this.defaultExport, required this.readOnly, this.downloaded});
  

@override final  SectionName section;
@override final  BackupSummary summary;
@override final  int bytes;
@override final  int? items;
@override final  bool defaultExport;
@override final  bool readOnly;
@override final  DownloadedInfo? downloaded;

/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupSectionInfoCopyWith<_BackupSectionInfo> get copyWith => __$BackupSectionInfoCopyWithImpl<_BackupSectionInfo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupSectionInfo&&(identical(other.section, section) || other.section == section)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.bytes, bytes) || other.bytes == bytes)&&(identical(other.items, items) || other.items == items)&&(identical(other.defaultExport, defaultExport) || other.defaultExport == defaultExport)&&(identical(other.readOnly, readOnly) || other.readOnly == readOnly)&&(identical(other.downloaded, downloaded) || other.downloaded == downloaded));
}


@override
int get hashCode {
    return Object.hash(runtimeType,section,summary,bytes,items,defaultExport,readOnly,downloaded);
}

@override
String toString() {
    return 'BackupSectionInfo(section: $section, summary: $summary, bytes: $bytes, items: $items, defaultExport: $defaultExport, readOnly: $readOnly, downloaded: $downloaded)';
}


}

/// @nodoc
abstract mixin class _$BackupSectionInfoCopyWith<$Res> implements $BackupSectionInfoCopyWith<$Res> {
  factory _$BackupSectionInfoCopyWith(_BackupSectionInfo value, $Res Function(_BackupSectionInfo) _then) = __$BackupSectionInfoCopyWithImpl;
@override @useResult
$Res call({
 SectionName section, BackupSummary summary, int bytes, int? items, bool defaultExport, bool readOnly, DownloadedInfo? downloaded
});


@override $BackupSummaryCopyWith<$Res> get summary;@override $DownloadedInfoCopyWith<$Res>? get downloaded;

}
/// @nodoc
class __$BackupSectionInfoCopyWithImpl<$Res>
    implements _$BackupSectionInfoCopyWith<$Res> {
  __$BackupSectionInfoCopyWithImpl(this._self, this._then);

  final _BackupSectionInfo _self;
  final $Res Function(_BackupSectionInfo) _then;

/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? section = null,Object? summary = null,Object? bytes = null,Object? items = freezed,Object? defaultExport = null,Object? readOnly = null,Object? downloaded = freezed,}) {
  return _then(_BackupSectionInfo(
section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionName,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BackupSummary,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int?,defaultExport: null == defaultExport ? _self.defaultExport : defaultExport // ignore: cast_nullable_to_non_nullable
as bool,readOnly: null == readOnly ? _self.readOnly : readOnly // ignore: cast_nullable_to_non_nullable
as bool,downloaded: freezed == downloaded ? _self.downloaded : downloaded // ignore: cast_nullable_to_non_nullable
as DownloadedInfo?,
  ));
}

/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupSummaryCopyWith<$Res> get summary {
  
  return $BackupSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of BackupSectionInfo
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadedInfoCopyWith<$Res>? get downloaded {
    if (_self.downloaded == null) {
    return null;
  }

  return $DownloadedInfoCopyWith<$Res>(_self.downloaded!, (value) {
    return _then(_self.copyWith(downloaded: value));
  });
}
}

/// @nodoc
mixin _$ImportCounts {

 int get added; int get changed; int get removed; int get unchanged;
/// Create a copy of ImportCounts
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportCountsCopyWith<ImportCounts> get copyWith => _$ImportCountsCopyWithImpl<ImportCounts>(this as ImportCounts, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ImportCounts;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportCounts&&(identical(other.added, _this.added) || other.added == _this.added)&&(identical(other.changed, _this.changed) || other.changed == _this.changed)&&(identical(other.removed, _this.removed) || other.removed == _this.removed)&&(identical(other.unchanged, _this.unchanged) || other.unchanged == _this.unchanged));
}


@override
int get hashCode {
  final _this = this as ImportCounts;
  return Object.hash(runtimeType,_this.added,_this.changed,_this.removed,_this.unchanged);
}

@override
String toString() {
  final _this = this as ImportCounts;
  return 'ImportCounts(added: ${_this.added}, changed: ${_this.changed}, removed: ${_this.removed}, unchanged: ${_this.unchanged})';
}


}

/// @nodoc
abstract mixin class $ImportCountsCopyWith<$Res>  {
  factory $ImportCountsCopyWith(ImportCounts value, $Res Function(ImportCounts) _then) = _$ImportCountsCopyWithImpl;
@useResult
$Res call({
 int added, int changed, int removed, int unchanged
});




}
/// @nodoc
class _$ImportCountsCopyWithImpl<$Res>
    implements $ImportCountsCopyWith<$Res> {
  _$ImportCountsCopyWithImpl(this._self, this._then);

  final ImportCounts _self;
  final $Res Function(ImportCounts) _then;

/// Create a copy of ImportCounts
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? added = null,Object? changed = null,Object? removed = null,Object? unchanged = null,}) {
  return _then(ImportCounts(
added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,unchanged: null == unchanged ? _self.unchanged : unchanged // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ImportCounts].
extension ImportCountsPatterns on ImportCounts {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImportCounts value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImportCounts() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImportCounts value)  $default,){
final _that = this;
switch (_that) {
case _ImportCounts():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImportCounts value)?  $default,){
final _that = this;
switch (_that) {
case _ImportCounts() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int added,  int changed,  int removed,  int unchanged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImportCounts() when $default != null:
return $default(_that.added,_that.changed,_that.removed,_that.unchanged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int added,  int changed,  int removed,  int unchanged)  $default,) {final _that = this;
switch (_that) {
case _ImportCounts():
return $default(_that.added,_that.changed,_that.removed,_that.unchanged);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int added,  int changed,  int removed,  int unchanged)?  $default,) {final _that = this;
switch (_that) {
case _ImportCounts() when $default != null:
return $default(_that.added,_that.changed,_that.removed,_that.unchanged);case _:
  return null;

}
}

}

/// @nodoc


class _ImportCounts implements ImportCounts {
  const _ImportCounts({this.added = 0, this.changed = 0, this.removed = 0, this.unchanged = 0});
  

@override@JsonKey() final  int added;
@override@JsonKey() final  int changed;
@override@JsonKey() final  int removed;
@override@JsonKey() final  int unchanged;

/// Create a copy of ImportCounts
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImportCountsCopyWith<_ImportCounts> get copyWith => __$ImportCountsCopyWithImpl<_ImportCounts>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImportCounts&&(identical(other.added, added) || other.added == added)&&(identical(other.changed, changed) || other.changed == changed)&&(identical(other.removed, removed) || other.removed == removed)&&(identical(other.unchanged, unchanged) || other.unchanged == unchanged));
}


@override
int get hashCode {
    return Object.hash(runtimeType,added,changed,removed,unchanged);
}

@override
String toString() {
    return 'ImportCounts(added: $added, changed: $changed, removed: $removed, unchanged: $unchanged)';
}


}

/// @nodoc
abstract mixin class _$ImportCountsCopyWith<$Res> implements $ImportCountsCopyWith<$Res> {
  factory _$ImportCountsCopyWith(_ImportCounts value, $Res Function(_ImportCounts) _then) = __$ImportCountsCopyWithImpl;
@override @useResult
$Res call({
 int added, int changed, int removed, int unchanged
});




}
/// @nodoc
class __$ImportCountsCopyWithImpl<$Res>
    implements _$ImportCountsCopyWith<$Res> {
  __$ImportCountsCopyWithImpl(this._self, this._then);

  final _ImportCounts _self;
  final $Res Function(_ImportCounts) _then;

/// Create a copy of ImportCounts
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? added = null,Object? changed = null,Object? removed = null,Object? unchanged = null,}) {
  return _then(_ImportCounts(
added: null == added ? _self.added : added // ignore: cast_nullable_to_non_nullable
as int,changed: null == changed ? _self.changed : changed // ignore: cast_nullable_to_non_nullable
as int,removed: null == removed ? _self.removed : removed // ignore: cast_nullable_to_non_nullable
as int,unchanged: null == unchanged ? _self.unchanged : unchanged // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$BackupDiff {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupDiff);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupDiff()';
}


}

/// @nodoc
class $BackupDiffCopyWith<$Res>  {
$BackupDiffCopyWith(BackupDiff _, $Res Function(BackupDiff) __);
}


/// Adds pattern-matching-related methods to [BackupDiff].
extension BackupDiffPatterns on BackupDiff {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupDiffKeyed value)?  keyed,TResult Function( BackupDiffFields value)?  fields,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupDiffKeyed() when keyed != null:
return keyed(_that);case BackupDiffFields() when fields != null:
return fields(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupDiffKeyed value)  keyed,required TResult Function( BackupDiffFields value)  fields,}){
final _that = this;
switch (_that) {
case BackupDiffKeyed():
return keyed(_that);case BackupDiffFields():
return fields(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupDiffKeyed value)?  keyed,TResult? Function( BackupDiffFields value)?  fields,}){
final _that = this;
switch (_that) {
case BackupDiffKeyed() when keyed != null:
return keyed(_that);case BackupDiffFields() when fields != null:
return fields(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ImportCounts counts)?  keyed,TResult Function( List<String> fields)?  fields,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupDiffKeyed() when keyed != null:
return keyed(_that.counts);case BackupDiffFields() when fields != null:
return fields(_that.fields);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ImportCounts counts)  keyed,required TResult Function( List<String> fields)  fields,}) {final _that = this;
switch (_that) {
case BackupDiffKeyed():
return keyed(_that.counts);case BackupDiffFields():
return fields(_that.fields);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ImportCounts counts)?  keyed,TResult? Function( List<String> fields)?  fields,}) {final _that = this;
switch (_that) {
case BackupDiffKeyed() when keyed != null:
return keyed(_that.counts);case BackupDiffFields() when fields != null:
return fields(_that.fields);case _:
  return null;

}
}

}

/// @nodoc


class BackupDiffKeyed implements BackupDiff {
  const BackupDiffKeyed(this.counts);
  

 final  ImportCounts counts;

/// Create a copy of BackupDiff
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupDiffKeyedCopyWith<BackupDiffKeyed> get copyWith => _$BackupDiffKeyedCopyWithImpl<BackupDiffKeyed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupDiffKeyed&&(identical(other.counts, counts) || other.counts == counts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,counts);
}

@override
String toString() {
    return 'BackupDiff.keyed(counts: $counts)';
}


}

/// @nodoc
abstract mixin class $BackupDiffKeyedCopyWith<$Res> implements $BackupDiffCopyWith<$Res> {
  factory $BackupDiffKeyedCopyWith(BackupDiffKeyed value, $Res Function(BackupDiffKeyed) _then) = _$BackupDiffKeyedCopyWithImpl;
@useResult
$Res call({
 ImportCounts counts
});


$ImportCountsCopyWith<$Res> get counts;

}
/// @nodoc
class _$BackupDiffKeyedCopyWithImpl<$Res>
    implements $BackupDiffKeyedCopyWith<$Res> {
  _$BackupDiffKeyedCopyWithImpl(this._self, this._then);

  final BackupDiffKeyed _self;
  final $Res Function(BackupDiffKeyed) _then;

/// Create a copy of BackupDiff
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? counts = null,}) {
  return _then(BackupDiffKeyed(
null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ImportCounts,
  ));
}

/// Create a copy of BackupDiff
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportCountsCopyWith<$Res> get counts {
  
  return $ImportCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

/// @nodoc


class BackupDiffFields implements BackupDiff {
  const BackupDiffFields(this.fields);
  

 final  List<String> fields;

/// Create a copy of BackupDiff
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupDiffFieldsCopyWith<BackupDiffFields> get copyWith => _$BackupDiffFieldsCopyWithImpl<BackupDiffFields>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupDiffFields&&const DeepCollectionEquality().equals(other.fields, fields));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(fields));
}

@override
String toString() {
    return 'BackupDiff.fields(fields: $fields)';
}


}

/// @nodoc
abstract mixin class $BackupDiffFieldsCopyWith<$Res> implements $BackupDiffCopyWith<$Res> {
  factory $BackupDiffFieldsCopyWith(BackupDiffFields value, $Res Function(BackupDiffFields) _then) = _$BackupDiffFieldsCopyWithImpl;
@useResult
$Res call({
 List<String> fields
});




}
/// @nodoc
class _$BackupDiffFieldsCopyWithImpl<$Res>
    implements $BackupDiffFieldsCopyWith<$Res> {
  _$BackupDiffFieldsCopyWithImpl(this._self, this._then);

  final BackupDiffFields _self;
  final $Res Function(BackupDiffFields) _then;

/// Create a copy of BackupDiff
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? fields = null,}) {
  return _then(BackupDiffFields(
null == fields ? _self.fields : fields // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$BackupSectionPreview {

 String get name; SectionName? get section; bool get known; BackupSummary get summary; int get bytes; List<ImportMode> get modes; ImportMode get defaultMode; List<BackupProblem> get problems; BackupDiff get diff; bool get importable; bool get selected;
/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupSectionPreviewCopyWith<BackupSectionPreview> get copyWith => _$BackupSectionPreviewCopyWithImpl<BackupSectionPreview>(this as BackupSectionPreview, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupSectionPreview;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupSectionPreview&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.known, _this.known) || other.known == _this.known)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.bytes, _this.bytes) || other.bytes == _this.bytes)&&const DeepCollectionEquality().equals(other.modes, _this.modes)&&(identical(other.defaultMode, _this.defaultMode) || other.defaultMode == _this.defaultMode)&&const DeepCollectionEquality().equals(other.problems, _this.problems)&&(identical(other.diff, _this.diff) || other.diff == _this.diff)&&(identical(other.importable, _this.importable) || other.importable == _this.importable)&&(identical(other.selected, _this.selected) || other.selected == _this.selected));
}


@override
int get hashCode {
  final _this = this as BackupSectionPreview;
  return Object.hash(runtimeType,_this.name,_this.section,_this.known,_this.summary,_this.bytes,const DeepCollectionEquality().hash(_this.modes),_this.defaultMode,const DeepCollectionEquality().hash(_this.problems),_this.diff,_this.importable,_this.selected);
}

@override
String toString() {
  final _this = this as BackupSectionPreview;
  return 'BackupSectionPreview(name: ${_this.name}, section: ${_this.section}, known: ${_this.known}, summary: ${_this.summary}, bytes: ${_this.bytes}, modes: ${_this.modes}, defaultMode: ${_this.defaultMode}, problems: ${_this.problems}, diff: ${_this.diff}, importable: ${_this.importable}, selected: ${_this.selected})';
}


}

/// @nodoc
abstract mixin class $BackupSectionPreviewCopyWith<$Res>  {
  factory $BackupSectionPreviewCopyWith(BackupSectionPreview value, $Res Function(BackupSectionPreview) _then) = _$BackupSectionPreviewCopyWithImpl;
@useResult
$Res call({
 String name, SectionName? section, bool known, BackupSummary summary, int bytes, List<ImportMode> modes, ImportMode defaultMode, List<BackupProblem> problems, BackupDiff diff, bool importable, bool selected
});


$BackupSummaryCopyWith<$Res> get summary;$BackupDiffCopyWith<$Res> get diff;

}
/// @nodoc
class _$BackupSectionPreviewCopyWithImpl<$Res>
    implements $BackupSectionPreviewCopyWith<$Res> {
  _$BackupSectionPreviewCopyWithImpl(this._self, this._then);

  final BackupSectionPreview _self;
  final $Res Function(BackupSectionPreview) _then;

/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? section = freezed,Object? known = null,Object? summary = null,Object? bytes = null,Object? modes = null,Object? defaultMode = null,Object? problems = null,Object? diff = null,Object? importable = null,Object? selected = null,}) {
  return _then(BackupSectionPreview(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionName?,known: null == known ? _self.known : known // ignore: cast_nullable_to_non_nullable
as bool,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BackupSummary,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,modes: null == modes ? _self.modes : modes // ignore: cast_nullable_to_non_nullable
as List<ImportMode>,defaultMode: null == defaultMode ? _self.defaultMode : defaultMode // ignore: cast_nullable_to_non_nullable
as ImportMode,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as List<BackupProblem>,diff: null == diff ? _self.diff : diff // ignore: cast_nullable_to_non_nullable
as BackupDiff,importable: null == importable ? _self.importable : importable // ignore: cast_nullable_to_non_nullable
as bool,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupSummaryCopyWith<$Res> get summary {
  
  return $BackupSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupDiffCopyWith<$Res> get diff {
  
  return $BackupDiffCopyWith<$Res>(_self.diff, (value) {
    return _then(_self.copyWith(diff: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackupSectionPreview].
extension BackupSectionPreviewPatterns on BackupSectionPreview {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupSectionPreview value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupSectionPreview() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupSectionPreview value)  $default,){
final _that = this;
switch (_that) {
case _BackupSectionPreview():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupSectionPreview value)?  $default,){
final _that = this;
switch (_that) {
case _BackupSectionPreview() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  SectionName? section,  bool known,  BackupSummary summary,  int bytes,  List<ImportMode> modes,  ImportMode defaultMode,  List<BackupProblem> problems,  BackupDiff diff,  bool importable,  bool selected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupSectionPreview() when $default != null:
return $default(_that.name,_that.section,_that.known,_that.summary,_that.bytes,_that.modes,_that.defaultMode,_that.problems,_that.diff,_that.importable,_that.selected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  SectionName? section,  bool known,  BackupSummary summary,  int bytes,  List<ImportMode> modes,  ImportMode defaultMode,  List<BackupProblem> problems,  BackupDiff diff,  bool importable,  bool selected)  $default,) {final _that = this;
switch (_that) {
case _BackupSectionPreview():
return $default(_that.name,_that.section,_that.known,_that.summary,_that.bytes,_that.modes,_that.defaultMode,_that.problems,_that.diff,_that.importable,_that.selected);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  SectionName? section,  bool known,  BackupSummary summary,  int bytes,  List<ImportMode> modes,  ImportMode defaultMode,  List<BackupProblem> problems,  BackupDiff diff,  bool importable,  bool selected)?  $default,) {final _that = this;
switch (_that) {
case _BackupSectionPreview() when $default != null:
return $default(_that.name,_that.section,_that.known,_that.summary,_that.bytes,_that.modes,_that.defaultMode,_that.problems,_that.diff,_that.importable,_that.selected);case _:
  return null;

}
}

}

/// @nodoc


class _BackupSectionPreview implements BackupSectionPreview {
  const _BackupSectionPreview({required this.name, required this.section, required this.known, required this.summary, required this.bytes, required this.modes, required this.defaultMode, required this.problems, required this.diff, required this.importable, required this.selected});
  

@override final  String name;
@override final  SectionName? section;
@override final  bool known;
@override final  BackupSummary summary;
@override final  int bytes;
@override final  List<ImportMode> modes;
@override final  ImportMode defaultMode;
@override final  List<BackupProblem> problems;
@override final  BackupDiff diff;
@override final  bool importable;
@override final  bool selected;

/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupSectionPreviewCopyWith<_BackupSectionPreview> get copyWith => __$BackupSectionPreviewCopyWithImpl<_BackupSectionPreview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupSectionPreview&&(identical(other.name, name) || other.name == name)&&(identical(other.section, section) || other.section == section)&&(identical(other.known, known) || other.known == known)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.bytes, bytes) || other.bytes == bytes)&&const DeepCollectionEquality().equals(other.modes, modes)&&(identical(other.defaultMode, defaultMode) || other.defaultMode == defaultMode)&&const DeepCollectionEquality().equals(other.problems, problems)&&(identical(other.diff, diff) || other.diff == diff)&&(identical(other.importable, importable) || other.importable == importable)&&(identical(other.selected, selected) || other.selected == selected));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,section,known,summary,bytes,const DeepCollectionEquality().hash(modes),defaultMode,const DeepCollectionEquality().hash(problems),diff,importable,selected);
}

@override
String toString() {
    return 'BackupSectionPreview(name: $name, section: $section, known: $known, summary: $summary, bytes: $bytes, modes: $modes, defaultMode: $defaultMode, problems: $problems, diff: $diff, importable: $importable, selected: $selected)';
}


}

/// @nodoc
abstract mixin class _$BackupSectionPreviewCopyWith<$Res> implements $BackupSectionPreviewCopyWith<$Res> {
  factory _$BackupSectionPreviewCopyWith(_BackupSectionPreview value, $Res Function(_BackupSectionPreview) _then) = __$BackupSectionPreviewCopyWithImpl;
@override @useResult
$Res call({
 String name, SectionName? section, bool known, BackupSummary summary, int bytes, List<ImportMode> modes, ImportMode defaultMode, List<BackupProblem> problems, BackupDiff diff, bool importable, bool selected
});


@override $BackupSummaryCopyWith<$Res> get summary;@override $BackupDiffCopyWith<$Res> get diff;

}
/// @nodoc
class __$BackupSectionPreviewCopyWithImpl<$Res>
    implements _$BackupSectionPreviewCopyWith<$Res> {
  __$BackupSectionPreviewCopyWithImpl(this._self, this._then);

  final _BackupSectionPreview _self;
  final $Res Function(_BackupSectionPreview) _then;

/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? section = freezed,Object? known = null,Object? summary = null,Object? bytes = null,Object? modes = null,Object? defaultMode = null,Object? problems = null,Object? diff = null,Object? importable = null,Object? selected = null,}) {
  return _then(_BackupSectionPreview(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionName?,known: null == known ? _self.known : known // ignore: cast_nullable_to_non_nullable
as bool,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as BackupSummary,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,modes: null == modes ? _self.modes : modes // ignore: cast_nullable_to_non_nullable
as List<ImportMode>,defaultMode: null == defaultMode ? _self.defaultMode : defaultMode // ignore: cast_nullable_to_non_nullable
as ImportMode,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as List<BackupProblem>,diff: null == diff ? _self.diff : diff // ignore: cast_nullable_to_non_nullable
as BackupDiff,importable: null == importable ? _self.importable : importable // ignore: cast_nullable_to_non_nullable
as bool,selected: null == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupSummaryCopyWith<$Res> get summary {
  
  return $BackupSummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}/// Create a copy of BackupSectionPreview
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupDiffCopyWith<$Res> get diff {
  
  return $BackupDiffCopyWith<$Res>(_self.diff, (value) {
    return _then(_self.copyWith(diff: value));
  });
}
}

/// @nodoc
mixin _$BackupAppliedSection {

 String get name; SectionName? get section; ImportMode get mode; ImportCounts get counts; List<BackupProblem> get problems;
/// Create a copy of BackupAppliedSection
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupAppliedSectionCopyWith<BackupAppliedSection> get copyWith => _$BackupAppliedSectionCopyWithImpl<BackupAppliedSection>(this as BackupAppliedSection, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupAppliedSection;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupAppliedSection&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.counts, _this.counts) || other.counts == _this.counts)&&const DeepCollectionEquality().equals(other.problems, _this.problems));
}


@override
int get hashCode {
  final _this = this as BackupAppliedSection;
  return Object.hash(runtimeType,_this.name,_this.section,_this.mode,_this.counts,const DeepCollectionEquality().hash(_this.problems));
}

@override
String toString() {
  final _this = this as BackupAppliedSection;
  return 'BackupAppliedSection(name: ${_this.name}, section: ${_this.section}, mode: ${_this.mode}, counts: ${_this.counts}, problems: ${_this.problems})';
}


}

/// @nodoc
abstract mixin class $BackupAppliedSectionCopyWith<$Res>  {
  factory $BackupAppliedSectionCopyWith(BackupAppliedSection value, $Res Function(BackupAppliedSection) _then) = _$BackupAppliedSectionCopyWithImpl;
@useResult
$Res call({
 String name, SectionName? section, ImportMode mode, ImportCounts counts, List<BackupProblem> problems
});


$ImportCountsCopyWith<$Res> get counts;

}
/// @nodoc
class _$BackupAppliedSectionCopyWithImpl<$Res>
    implements $BackupAppliedSectionCopyWith<$Res> {
  _$BackupAppliedSectionCopyWithImpl(this._self, this._then);

  final BackupAppliedSection _self;
  final $Res Function(BackupAppliedSection) _then;

/// Create a copy of BackupAppliedSection
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? section = freezed,Object? mode = null,Object? counts = null,Object? problems = null,}) {
  return _then(BackupAppliedSection(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionName?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ImportMode,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ImportCounts,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as List<BackupProblem>,
  ));
}
/// Create a copy of BackupAppliedSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportCountsCopyWith<$Res> get counts {
  
  return $ImportCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}


/// Adds pattern-matching-related methods to [BackupAppliedSection].
extension BackupAppliedSectionPatterns on BackupAppliedSection {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupAppliedSection value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupAppliedSection() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupAppliedSection value)  $default,){
final _that = this;
switch (_that) {
case _BackupAppliedSection():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupAppliedSection value)?  $default,){
final _that = this;
switch (_that) {
case _BackupAppliedSection() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  SectionName? section,  ImportMode mode,  ImportCounts counts,  List<BackupProblem> problems)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupAppliedSection() when $default != null:
return $default(_that.name,_that.section,_that.mode,_that.counts,_that.problems);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  SectionName? section,  ImportMode mode,  ImportCounts counts,  List<BackupProblem> problems)  $default,) {final _that = this;
switch (_that) {
case _BackupAppliedSection():
return $default(_that.name,_that.section,_that.mode,_that.counts,_that.problems);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  SectionName? section,  ImportMode mode,  ImportCounts counts,  List<BackupProblem> problems)?  $default,) {final _that = this;
switch (_that) {
case _BackupAppliedSection() when $default != null:
return $default(_that.name,_that.section,_that.mode,_that.counts,_that.problems);case _:
  return null;

}
}

}

/// @nodoc


class _BackupAppliedSection implements BackupAppliedSection {
  const _BackupAppliedSection({required this.name, required this.section, required this.mode, required this.counts, required this.problems});
  

@override final  String name;
@override final  SectionName? section;
@override final  ImportMode mode;
@override final  ImportCounts counts;
@override final  List<BackupProblem> problems;

/// Create a copy of BackupAppliedSection
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupAppliedSectionCopyWith<_BackupAppliedSection> get copyWith => __$BackupAppliedSectionCopyWithImpl<_BackupAppliedSection>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupAppliedSection&&(identical(other.name, name) || other.name == name)&&(identical(other.section, section) || other.section == section)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.counts, counts) || other.counts == counts)&&const DeepCollectionEquality().equals(other.problems, problems));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,section,mode,counts,const DeepCollectionEquality().hash(problems));
}

@override
String toString() {
    return 'BackupAppliedSection(name: $name, section: $section, mode: $mode, counts: $counts, problems: $problems)';
}


}

/// @nodoc
abstract mixin class _$BackupAppliedSectionCopyWith<$Res> implements $BackupAppliedSectionCopyWith<$Res> {
  factory _$BackupAppliedSectionCopyWith(_BackupAppliedSection value, $Res Function(_BackupAppliedSection) _then) = __$BackupAppliedSectionCopyWithImpl;
@override @useResult
$Res call({
 String name, SectionName? section, ImportMode mode, ImportCounts counts, List<BackupProblem> problems
});


@override $ImportCountsCopyWith<$Res> get counts;

}
/// @nodoc
class __$BackupAppliedSectionCopyWithImpl<$Res>
    implements _$BackupAppliedSectionCopyWith<$Res> {
  __$BackupAppliedSectionCopyWithImpl(this._self, this._then);

  final _BackupAppliedSection _self;
  final $Res Function(_BackupAppliedSection) _then;

/// Create a copy of BackupAppliedSection
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? section = freezed,Object? mode = null,Object? counts = null,Object? problems = null,}) {
  return _then(_BackupAppliedSection(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as SectionName?,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as ImportMode,counts: null == counts ? _self.counts : counts // ignore: cast_nullable_to_non_nullable
as ImportCounts,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as List<BackupProblem>,
  ));
}

/// Create a copy of BackupAppliedSection
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImportCountsCopyWith<$Res> get counts {
  
  return $ImportCountsCopyWith<$Res>(_self.counts, (value) {
    return _then(_self.copyWith(counts: value));
  });
}
}

/// @nodoc
mixin _$BackupFile {

 String get name; int get version; String get appVersion; String get created;
/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupFileCopyWith<BackupFile> get copyWith => _$BackupFileCopyWithImpl<BackupFile>(this as BackupFile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BackupFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupFile&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.version, _this.version) || other.version == _this.version)&&(identical(other.appVersion, _this.appVersion) || other.appVersion == _this.appVersion)&&(identical(other.created, _this.created) || other.created == _this.created));
}


@override
int get hashCode {
  final _this = this as BackupFile;
  return Object.hash(runtimeType,_this.name,_this.version,_this.appVersion,_this.created);
}

@override
String toString() {
  final _this = this as BackupFile;
  return 'BackupFile(name: ${_this.name}, version: ${_this.version}, appVersion: ${_this.appVersion}, created: ${_this.created})';
}


}

/// @nodoc
abstract mixin class $BackupFileCopyWith<$Res>  {
  factory $BackupFileCopyWith(BackupFile value, $Res Function(BackupFile) _then) = _$BackupFileCopyWithImpl;
@useResult
$Res call({
 String name, int version, String appVersion, String created
});




}
/// @nodoc
class _$BackupFileCopyWithImpl<$Res>
    implements $BackupFileCopyWith<$Res> {
  _$BackupFileCopyWithImpl(this._self, this._then);

  final BackupFile _self;
  final $Res Function(BackupFile) _then;

/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? version = null,Object? appVersion = null,Object? created = null,}) {
  return _then(BackupFile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BackupFile].
extension BackupFilePatterns on BackupFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BackupFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BackupFile value)  $default,){
final _that = this;
switch (_that) {
case _BackupFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BackupFile value)?  $default,){
final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  int version,  String appVersion,  String created)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
return $default(_that.name,_that.version,_that.appVersion,_that.created);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  int version,  String appVersion,  String created)  $default,) {final _that = this;
switch (_that) {
case _BackupFile():
return $default(_that.name,_that.version,_that.appVersion,_that.created);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  int version,  String appVersion,  String created)?  $default,) {final _that = this;
switch (_that) {
case _BackupFile() when $default != null:
return $default(_that.name,_that.version,_that.appVersion,_that.created);case _:
  return null;

}
}

}

/// @nodoc


class _BackupFile implements BackupFile {
  const _BackupFile({required this.name, required this.version, required this.appVersion, required this.created});
  

@override final  String name;
@override final  int version;
@override final  String appVersion;
@override final  String created;

/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BackupFileCopyWith<_BackupFile> get copyWith => __$BackupFileCopyWithImpl<_BackupFile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BackupFile&&(identical(other.name, name) || other.name == name)&&(identical(other.version, version) || other.version == version)&&(identical(other.appVersion, appVersion) || other.appVersion == appVersion)&&(identical(other.created, created) || other.created == created));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,version,appVersion,created);
}

@override
String toString() {
    return 'BackupFile(name: $name, version: $version, appVersion: $appVersion, created: $created)';
}


}

/// @nodoc
abstract mixin class _$BackupFileCopyWith<$Res> implements $BackupFileCopyWith<$Res> {
  factory _$BackupFileCopyWith(_BackupFile value, $Res Function(_BackupFile) _then) = __$BackupFileCopyWithImpl;
@override @useResult
$Res call({
 String name, int version, String appVersion, String created
});




}
/// @nodoc
class __$BackupFileCopyWithImpl<$Res>
    implements _$BackupFileCopyWith<$Res> {
  __$BackupFileCopyWithImpl(this._self, this._then);

  final _BackupFile _self;
  final $Res Function(_BackupFile) _then;

/// Create a copy of BackupFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? version = null,Object? appVersion = null,Object? created = null,}) {
  return _then(_BackupFile(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,version: null == version ? _self.version : version // ignore: cast_nullable_to_non_nullable
as int,appVersion: null == appVersion ? _self.appVersion : appVersion // ignore: cast_nullable_to_non_nullable
as String,created: null == created ? _self.created : created // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BackupReply {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupReply);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupReply()';
}


}

/// @nodoc
class $BackupReplyCopyWith<$Res>  {
$BackupReplyCopyWith(BackupReply _, $Res Function(BackupReply) __);
}


/// Adds pattern-matching-related methods to [BackupReply].
extension BackupReplyPatterns on BackupReply {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BackupInventory value)?  inventory,TResult Function( BackupExported value)?  exported,TResult Function( BackupPreview value)?  preview,TResult Function( BackupApplied value)?  applied,TResult Function( BackupCancelled value)?  cancelled,TResult Function( BackupDiscarded value)?  discarded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BackupInventory() when inventory != null:
return inventory(_that);case BackupExported() when exported != null:
return exported(_that);case BackupPreview() when preview != null:
return preview(_that);case BackupApplied() when applied != null:
return applied(_that);case BackupCancelled() when cancelled != null:
return cancelled(_that);case BackupDiscarded() when discarded != null:
return discarded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BackupInventory value)  inventory,required TResult Function( BackupExported value)  exported,required TResult Function( BackupPreview value)  preview,required TResult Function( BackupApplied value)  applied,required TResult Function( BackupCancelled value)  cancelled,required TResult Function( BackupDiscarded value)  discarded,}){
final _that = this;
switch (_that) {
case BackupInventory():
return inventory(_that);case BackupExported():
return exported(_that);case BackupPreview():
return preview(_that);case BackupApplied():
return applied(_that);case BackupCancelled():
return cancelled(_that);case BackupDiscarded():
return discarded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BackupInventory value)?  inventory,TResult? Function( BackupExported value)?  exported,TResult? Function( BackupPreview value)?  preview,TResult? Function( BackupApplied value)?  applied,TResult? Function( BackupCancelled value)?  cancelled,TResult? Function( BackupDiscarded value)?  discarded,}){
final _that = this;
switch (_that) {
case BackupInventory() when inventory != null:
return inventory(_that);case BackupExported() when exported != null:
return exported(_that);case BackupPreview() when preview != null:
return preview(_that);case BackupApplied() when applied != null:
return applied(_that);case BackupCancelled() when cancelled != null:
return cancelled(_that);case BackupDiscarded() when discarded != null:
return discarded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( List<BackupSectionInfo> sections)?  inventory,TResult Function( String path,  int bytes,  List<SectionName> sections,  List<String> redacted)?  exported,TResult Function( String token,  BackupFile file,  List<BackupProblem> problems,  List<BackupSectionPreview> sections)?  preview,TResult Function( List<BackupAppliedSection> sections,  bool restartNeeded)?  applied,TResult Function()?  cancelled,TResult Function()?  discarded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BackupInventory() when inventory != null:
return inventory(_that.sections);case BackupExported() when exported != null:
return exported(_that.path,_that.bytes,_that.sections,_that.redacted);case BackupPreview() when preview != null:
return preview(_that.token,_that.file,_that.problems,_that.sections);case BackupApplied() when applied != null:
return applied(_that.sections,_that.restartNeeded);case BackupCancelled() when cancelled != null:
return cancelled();case BackupDiscarded() when discarded != null:
return discarded();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( List<BackupSectionInfo> sections)  inventory,required TResult Function( String path,  int bytes,  List<SectionName> sections,  List<String> redacted)  exported,required TResult Function( String token,  BackupFile file,  List<BackupProblem> problems,  List<BackupSectionPreview> sections)  preview,required TResult Function( List<BackupAppliedSection> sections,  bool restartNeeded)  applied,required TResult Function()  cancelled,required TResult Function()  discarded,}) {final _that = this;
switch (_that) {
case BackupInventory():
return inventory(_that.sections);case BackupExported():
return exported(_that.path,_that.bytes,_that.sections,_that.redacted);case BackupPreview():
return preview(_that.token,_that.file,_that.problems,_that.sections);case BackupApplied():
return applied(_that.sections,_that.restartNeeded);case BackupCancelled():
return cancelled();case BackupDiscarded():
return discarded();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( List<BackupSectionInfo> sections)?  inventory,TResult? Function( String path,  int bytes,  List<SectionName> sections,  List<String> redacted)?  exported,TResult? Function( String token,  BackupFile file,  List<BackupProblem> problems,  List<BackupSectionPreview> sections)?  preview,TResult? Function( List<BackupAppliedSection> sections,  bool restartNeeded)?  applied,TResult? Function()?  cancelled,TResult? Function()?  discarded,}) {final _that = this;
switch (_that) {
case BackupInventory() when inventory != null:
return inventory(_that.sections);case BackupExported() when exported != null:
return exported(_that.path,_that.bytes,_that.sections,_that.redacted);case BackupPreview() when preview != null:
return preview(_that.token,_that.file,_that.problems,_that.sections);case BackupApplied() when applied != null:
return applied(_that.sections,_that.restartNeeded);case BackupCancelled() when cancelled != null:
return cancelled();case BackupDiscarded() when discarded != null:
return discarded();case _:
  return null;

}
}

}

/// @nodoc


class BackupInventory implements BackupReply {
  const BackupInventory(this.sections);
  

 final  List<BackupSectionInfo> sections;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupInventoryCopyWith<BackupInventory> get copyWith => _$BackupInventoryCopyWithImpl<BackupInventory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupInventory&&const DeepCollectionEquality().equals(other.sections, sections));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(sections));
}

@override
String toString() {
    return 'BackupReply.inventory(sections: $sections)';
}


}

/// @nodoc
abstract mixin class $BackupInventoryCopyWith<$Res> implements $BackupReplyCopyWith<$Res> {
  factory $BackupInventoryCopyWith(BackupInventory value, $Res Function(BackupInventory) _then) = _$BackupInventoryCopyWithImpl;
@useResult
$Res call({
 List<BackupSectionInfo> sections
});




}
/// @nodoc
class _$BackupInventoryCopyWithImpl<$Res>
    implements $BackupInventoryCopyWith<$Res> {
  _$BackupInventoryCopyWithImpl(this._self, this._then);

  final BackupInventory _self;
  final $Res Function(BackupInventory) _then;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sections = null,}) {
  return _then(BackupInventory(
null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<BackupSectionInfo>,
  ));
}


}

/// @nodoc


class BackupExported implements BackupReply {
  const BackupExported({required this.path, required this.bytes, required this.sections, required this.redacted});
  

 final  String path;
 final  int bytes;
 final  List<SectionName> sections;
 final  List<String> redacted;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupExportedCopyWith<BackupExported> get copyWith => _$BackupExportedCopyWithImpl<BackupExported>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupExported&&(identical(other.path, path) || other.path == path)&&(identical(other.bytes, bytes) || other.bytes == bytes)&&const DeepCollectionEquality().equals(other.sections, sections)&&const DeepCollectionEquality().equals(other.redacted, redacted));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path,bytes,const DeepCollectionEquality().hash(sections),const DeepCollectionEquality().hash(redacted));
}

@override
String toString() {
    return 'BackupReply.exported(path: $path, bytes: $bytes, sections: $sections, redacted: $redacted)';
}


}

/// @nodoc
abstract mixin class $BackupExportedCopyWith<$Res> implements $BackupReplyCopyWith<$Res> {
  factory $BackupExportedCopyWith(BackupExported value, $Res Function(BackupExported) _then) = _$BackupExportedCopyWithImpl;
@useResult
$Res call({
 String path, int bytes, List<SectionName> sections, List<String> redacted
});




}
/// @nodoc
class _$BackupExportedCopyWithImpl<$Res>
    implements $BackupExportedCopyWith<$Res> {
  _$BackupExportedCopyWithImpl(this._self, this._then);

  final BackupExported _self;
  final $Res Function(BackupExported) _then;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,Object? bytes = null,Object? sections = null,Object? redacted = null,}) {
  return _then(BackupExported(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,bytes: null == bytes ? _self.bytes : bytes // ignore: cast_nullable_to_non_nullable
as int,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<SectionName>,redacted: null == redacted ? _self.redacted : redacted // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class BackupPreview implements BackupReply {
  const BackupPreview({required this.token, required this.file, required this.problems, required this.sections});
  

 final  String token;
 final  BackupFile file;
 final  List<BackupProblem> problems;
 final  List<BackupSectionPreview> sections;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupPreviewCopyWith<BackupPreview> get copyWith => _$BackupPreviewCopyWithImpl<BackupPreview>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupPreview&&(identical(other.token, token) || other.token == token)&&(identical(other.file, file) || other.file == file)&&const DeepCollectionEquality().equals(other.problems, problems)&&const DeepCollectionEquality().equals(other.sections, sections));
}


@override
int get hashCode {
    return Object.hash(runtimeType,token,file,const DeepCollectionEquality().hash(problems),const DeepCollectionEquality().hash(sections));
}

@override
String toString() {
    return 'BackupReply.preview(token: $token, file: $file, problems: $problems, sections: $sections)';
}


}

/// @nodoc
abstract mixin class $BackupPreviewCopyWith<$Res> implements $BackupReplyCopyWith<$Res> {
  factory $BackupPreviewCopyWith(BackupPreview value, $Res Function(BackupPreview) _then) = _$BackupPreviewCopyWithImpl;
@useResult
$Res call({
 String token, BackupFile file, List<BackupProblem> problems, List<BackupSectionPreview> sections
});


$BackupFileCopyWith<$Res> get file;

}
/// @nodoc
class _$BackupPreviewCopyWithImpl<$Res>
    implements $BackupPreviewCopyWith<$Res> {
  _$BackupPreviewCopyWithImpl(this._self, this._then);

  final BackupPreview _self;
  final $Res Function(BackupPreview) _then;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? token = null,Object? file = null,Object? problems = null,Object? sections = null,}) {
  return _then(BackupPreview(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,file: null == file ? _self.file : file // ignore: cast_nullable_to_non_nullable
as BackupFile,problems: null == problems ? _self.problems : problems // ignore: cast_nullable_to_non_nullable
as List<BackupProblem>,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<BackupSectionPreview>,
  ));
}

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BackupFileCopyWith<$Res> get file {
  
  return $BackupFileCopyWith<$Res>(_self.file, (value) {
    return _then(_self.copyWith(file: value));
  });
}
}

/// @nodoc


class BackupApplied implements BackupReply {
  const BackupApplied({required this.sections, required this.restartNeeded});
  

 final  List<BackupAppliedSection> sections;
 final  bool restartNeeded;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BackupAppliedCopyWith<BackupApplied> get copyWith => _$BackupAppliedCopyWithImpl<BackupApplied>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupApplied&&const DeepCollectionEquality().equals(other.sections, sections)&&(identical(other.restartNeeded, restartNeeded) || other.restartNeeded == restartNeeded));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(sections),restartNeeded);
}

@override
String toString() {
    return 'BackupReply.applied(sections: $sections, restartNeeded: $restartNeeded)';
}


}

/// @nodoc
abstract mixin class $BackupAppliedCopyWith<$Res> implements $BackupReplyCopyWith<$Res> {
  factory $BackupAppliedCopyWith(BackupApplied value, $Res Function(BackupApplied) _then) = _$BackupAppliedCopyWithImpl;
@useResult
$Res call({
 List<BackupAppliedSection> sections, bool restartNeeded
});




}
/// @nodoc
class _$BackupAppliedCopyWithImpl<$Res>
    implements $BackupAppliedCopyWith<$Res> {
  _$BackupAppliedCopyWithImpl(this._self, this._then);

  final BackupApplied _self;
  final $Res Function(BackupApplied) _then;

/// Create a copy of BackupReply
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? sections = null,Object? restartNeeded = null,}) {
  return _then(BackupApplied(
sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<BackupAppliedSection>,restartNeeded: null == restartNeeded ? _self.restartNeeded : restartNeeded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BackupCancelled implements BackupReply {
  const BackupCancelled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupCancelled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupReply.cancelled()';
}


}




/// @nodoc


class BackupDiscarded implements BackupReply {
  const BackupDiscarded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BackupDiscarded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'BackupReply.discarded()';
}


}




// dart format on
