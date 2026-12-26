// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GeneralSettings {

 LocaleSetting get locale; TimezoneSetting get timezone; ThemeSetting get theme; bool get runInBackground; bool get hardwareAcceleration;
/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeneralSettingsCopyWith<GeneralSettings> get copyWith => _$GeneralSettingsCopyWithImpl<GeneralSettings>(this as GeneralSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GeneralSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeneralSettings&&(identical(other.locale, _this.locale) || other.locale == _this.locale)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.theme, _this.theme) || other.theme == _this.theme)&&(identical(other.runInBackground, _this.runInBackground) || other.runInBackground == _this.runInBackground)&&(identical(other.hardwareAcceleration, _this.hardwareAcceleration) || other.hardwareAcceleration == _this.hardwareAcceleration));
}


@override
int get hashCode {
  final _this = this as GeneralSettings;
  return Object.hash(runtimeType,_this.locale,_this.timezone,_this.theme,_this.runInBackground,_this.hardwareAcceleration);
}

@override
String toString() {
  final _this = this as GeneralSettings;
  return 'GeneralSettings(locale: ${_this.locale}, timezone: ${_this.timezone}, theme: ${_this.theme}, runInBackground: ${_this.runInBackground}, hardwareAcceleration: ${_this.hardwareAcceleration})';
}


}

/// @nodoc
abstract mixin class $GeneralSettingsCopyWith<$Res>  {
  factory $GeneralSettingsCopyWith(GeneralSettings value, $Res Function(GeneralSettings) _then) = _$GeneralSettingsCopyWithImpl;
@useResult
$Res call({
 LocaleSetting locale, TimezoneSetting timezone, ThemeSetting theme, bool runInBackground, bool hardwareAcceleration
});




}
/// @nodoc
class _$GeneralSettingsCopyWithImpl<$Res>
    implements $GeneralSettingsCopyWith<$Res> {
  _$GeneralSettingsCopyWithImpl(this._self, this._then);

  final GeneralSettings _self;
  final $Res Function(GeneralSettings) _then;

/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locale = null,Object? timezone = null,Object? theme = null,Object? runInBackground = null,Object? hardwareAcceleration = null,}) {
  return _then(GeneralSettings(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as LocaleSetting,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as TimezoneSetting,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeSetting,runInBackground: null == runInBackground ? _self.runInBackground : runInBackground // ignore: cast_nullable_to_non_nullable
as bool,hardwareAcceleration: null == hardwareAcceleration ? _self.hardwareAcceleration : hardwareAcceleration // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [GeneralSettings].
extension GeneralSettingsPatterns on GeneralSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeneralSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeneralSettings value)  $default,){
final _that = this;
switch (_that) {
case _GeneralSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeneralSettings value)?  $default,){
final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme,  bool runInBackground,  bool hardwareAcceleration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
return $default(_that.locale,_that.timezone,_that.theme,_that.runInBackground,_that.hardwareAcceleration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme,  bool runInBackground,  bool hardwareAcceleration)  $default,) {final _that = this;
switch (_that) {
case _GeneralSettings():
return $default(_that.locale,_that.timezone,_that.theme,_that.runInBackground,_that.hardwareAcceleration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme,  bool runInBackground,  bool hardwareAcceleration)?  $default,) {final _that = this;
switch (_that) {
case _GeneralSettings() when $default != null:
return $default(_that.locale,_that.timezone,_that.theme,_that.runInBackground,_that.hardwareAcceleration);case _:
  return null;

}
}

}

/// @nodoc


class _GeneralSettings extends GeneralSettings {
  const _GeneralSettings({this.locale = LocaleSetting.zhTw, this.timezone = TimezoneSetting.taipei, this.theme = ThemeSetting.dark, this.runInBackground = true, this.hardwareAcceleration = true}): super._();
  

@override@JsonKey() final  LocaleSetting locale;
@override@JsonKey() final  TimezoneSetting timezone;
@override@JsonKey() final  ThemeSetting theme;
@override@JsonKey() final  bool runInBackground;
@override@JsonKey() final  bool hardwareAcceleration;

/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeneralSettingsCopyWith<_GeneralSettings> get copyWith => __$GeneralSettingsCopyWithImpl<_GeneralSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeneralSettings&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.runInBackground, runInBackground) || other.runInBackground == runInBackground)&&(identical(other.hardwareAcceleration, hardwareAcceleration) || other.hardwareAcceleration == hardwareAcceleration));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locale,timezone,theme,runInBackground,hardwareAcceleration);
}

@override
String toString() {
    return 'GeneralSettings(locale: $locale, timezone: $timezone, theme: $theme, runInBackground: $runInBackground, hardwareAcceleration: $hardwareAcceleration)';
}


}

/// @nodoc
abstract mixin class _$GeneralSettingsCopyWith<$Res> implements $GeneralSettingsCopyWith<$Res> {
  factory _$GeneralSettingsCopyWith(_GeneralSettings value, $Res Function(_GeneralSettings) _then) = __$GeneralSettingsCopyWithImpl;
@override @useResult
$Res call({
 LocaleSetting locale, TimezoneSetting timezone, ThemeSetting theme, bool runInBackground, bool hardwareAcceleration
});




}
/// @nodoc
class __$GeneralSettingsCopyWithImpl<$Res>
    implements _$GeneralSettingsCopyWith<$Res> {
  __$GeneralSettingsCopyWithImpl(this._self, this._then);

  final _GeneralSettings _self;
  final $Res Function(_GeneralSettings) _then;

/// Create a copy of GeneralSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locale = null,Object? timezone = null,Object? theme = null,Object? runInBackground = null,Object? hardwareAcceleration = null,}) {
  return _then(_GeneralSettings(
locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as LocaleSetting,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as TimezoneSetting,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeSetting,runInBackground: null == runInBackground ? _self.runInBackground : runInBackground // ignore: cast_nullable_to_non_nullable
as bool,hardwareAcceleration: null == hardwareAcceleration ? _self.hardwareAcceleration : hardwareAcceleration // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$DisplaySettings {

 Density get density; PickDisplay get pickDisplay; int? get rowHeightPx; double get startupSpanS; SpectroPalette get spectroPalette; SpectroDbRange get spectroDb; double get spectroWindowS;
/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplaySettingsCopyWith<DisplaySettings> get copyWith => _$DisplaySettingsCopyWithImpl<DisplaySettings>(this as DisplaySettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DisplaySettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplaySettings&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.pickDisplay, _this.pickDisplay) || other.pickDisplay == _this.pickDisplay)&&(identical(other.rowHeightPx, _this.rowHeightPx) || other.rowHeightPx == _this.rowHeightPx)&&(identical(other.startupSpanS, _this.startupSpanS) || other.startupSpanS == _this.startupSpanS)&&(identical(other.spectroPalette, _this.spectroPalette) || other.spectroPalette == _this.spectroPalette)&&(identical(other.spectroDb, _this.spectroDb) || other.spectroDb == _this.spectroDb)&&(identical(other.spectroWindowS, _this.spectroWindowS) || other.spectroWindowS == _this.spectroWindowS));
}


@override
int get hashCode {
  final _this = this as DisplaySettings;
  return Object.hash(runtimeType,_this.density,_this.pickDisplay,_this.rowHeightPx,_this.startupSpanS,_this.spectroPalette,_this.spectroDb,_this.spectroWindowS);
}

@override
String toString() {
  final _this = this as DisplaySettings;
  return 'DisplaySettings(density: ${_this.density}, pickDisplay: ${_this.pickDisplay}, rowHeightPx: ${_this.rowHeightPx}, startupSpanS: ${_this.startupSpanS}, spectroPalette: ${_this.spectroPalette}, spectroDb: ${_this.spectroDb}, spectroWindowS: ${_this.spectroWindowS})';
}


}

/// @nodoc
abstract mixin class $DisplaySettingsCopyWith<$Res>  {
  factory $DisplaySettingsCopyWith(DisplaySettings value, $Res Function(DisplaySettings) _then) = _$DisplaySettingsCopyWithImpl;
@useResult
$Res call({
 Density density, PickDisplay pickDisplay, int? rowHeightPx, double startupSpanS, SpectroPalette spectroPalette, SpectroDbRange spectroDb, double spectroWindowS
});


$SpectroDbRangeCopyWith<$Res> get spectroDb;

}
/// @nodoc
class _$DisplaySettingsCopyWithImpl<$Res>
    implements $DisplaySettingsCopyWith<$Res> {
  _$DisplaySettingsCopyWithImpl(this._self, this._then);

  final DisplaySettings _self;
  final $Res Function(DisplaySettings) _then;

/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? density = null,Object? pickDisplay = null,Object? rowHeightPx = freezed,Object? startupSpanS = null,Object? spectroPalette = null,Object? spectroDb = null,Object? spectroWindowS = null,}) {
  return _then(DisplaySettings(
density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as Density,pickDisplay: null == pickDisplay ? _self.pickDisplay : pickDisplay // ignore: cast_nullable_to_non_nullable
as PickDisplay,rowHeightPx: freezed == rowHeightPx ? _self.rowHeightPx : rowHeightPx // ignore: cast_nullable_to_non_nullable
as int?,startupSpanS: null == startupSpanS ? _self.startupSpanS : startupSpanS // ignore: cast_nullable_to_non_nullable
as double,spectroPalette: null == spectroPalette ? _self.spectroPalette : spectroPalette // ignore: cast_nullable_to_non_nullable
as SpectroPalette,spectroDb: null == spectroDb ? _self.spectroDb : spectroDb // ignore: cast_nullable_to_non_nullable
as SpectroDbRange,spectroWindowS: null == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}
/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpectroDbRangeCopyWith<$Res> get spectroDb {
  
  return $SpectroDbRangeCopyWith<$Res>(_self.spectroDb, (value) {
    return _then(_self.copyWith(spectroDb: value));
  });
}
}


/// Adds pattern-matching-related methods to [DisplaySettings].
extension DisplaySettingsPatterns on DisplaySettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplaySettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplaySettings value)  $default,){
final _that = this;
switch (_that) {
case _DisplaySettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplaySettings value)?  $default,){
final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Density density,  PickDisplay pickDisplay,  int? rowHeightPx,  double startupSpanS,  SpectroPalette spectroPalette,  SpectroDbRange spectroDb,  double spectroWindowS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
return $default(_that.density,_that.pickDisplay,_that.rowHeightPx,_that.startupSpanS,_that.spectroPalette,_that.spectroDb,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Density density,  PickDisplay pickDisplay,  int? rowHeightPx,  double startupSpanS,  SpectroPalette spectroPalette,  SpectroDbRange spectroDb,  double spectroWindowS)  $default,) {final _that = this;
switch (_that) {
case _DisplaySettings():
return $default(_that.density,_that.pickDisplay,_that.rowHeightPx,_that.startupSpanS,_that.spectroPalette,_that.spectroDb,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Density density,  PickDisplay pickDisplay,  int? rowHeightPx,  double startupSpanS,  SpectroPalette spectroPalette,  SpectroDbRange spectroDb,  double spectroWindowS)?  $default,) {final _that = this;
switch (_that) {
case _DisplaySettings() when $default != null:
return $default(_that.density,_that.pickDisplay,_that.rowHeightPx,_that.startupSpanS,_that.spectroPalette,_that.spectroDb,_that.spectroWindowS);case _:
  return null;

}
}

}

/// @nodoc


class _DisplaySettings extends DisplaySettings {
  const _DisplaySettings({this.density = Density.compact, this.pickDisplay = PickDisplay.all, this.rowHeightPx, this.startupSpanS = 600, this.spectroPalette = SpectroPalette.inferno, this.spectroDb = const SpectroDbRange(), this.spectroWindowS = defaultSpectroWindowS}): super._();
  

@override@JsonKey() final  Density density;
@override@JsonKey() final  PickDisplay pickDisplay;
@override final  int? rowHeightPx;
@override@JsonKey() final  double startupSpanS;
@override@JsonKey() final  SpectroPalette spectroPalette;
@override@JsonKey() final  SpectroDbRange spectroDb;
@override@JsonKey() final  double spectroWindowS;

/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplaySettingsCopyWith<_DisplaySettings> get copyWith => __$DisplaySettingsCopyWithImpl<_DisplaySettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplaySettings&&(identical(other.density, density) || other.density == density)&&(identical(other.pickDisplay, pickDisplay) || other.pickDisplay == pickDisplay)&&(identical(other.rowHeightPx, rowHeightPx) || other.rowHeightPx == rowHeightPx)&&(identical(other.startupSpanS, startupSpanS) || other.startupSpanS == startupSpanS)&&(identical(other.spectroPalette, spectroPalette) || other.spectroPalette == spectroPalette)&&(identical(other.spectroDb, spectroDb) || other.spectroDb == spectroDb)&&(identical(other.spectroWindowS, spectroWindowS) || other.spectroWindowS == spectroWindowS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,density,pickDisplay,rowHeightPx,startupSpanS,spectroPalette,spectroDb,spectroWindowS);
}

@override
String toString() {
    return 'DisplaySettings(density: $density, pickDisplay: $pickDisplay, rowHeightPx: $rowHeightPx, startupSpanS: $startupSpanS, spectroPalette: $spectroPalette, spectroDb: $spectroDb, spectroWindowS: $spectroWindowS)';
}


}

/// @nodoc
abstract mixin class _$DisplaySettingsCopyWith<$Res> implements $DisplaySettingsCopyWith<$Res> {
  factory _$DisplaySettingsCopyWith(_DisplaySettings value, $Res Function(_DisplaySettings) _then) = __$DisplaySettingsCopyWithImpl;
@override @useResult
$Res call({
 Density density, PickDisplay pickDisplay, int? rowHeightPx, double startupSpanS, SpectroPalette spectroPalette, SpectroDbRange spectroDb, double spectroWindowS
});


@override $SpectroDbRangeCopyWith<$Res> get spectroDb;

}
/// @nodoc
class __$DisplaySettingsCopyWithImpl<$Res>
    implements _$DisplaySettingsCopyWith<$Res> {
  __$DisplaySettingsCopyWithImpl(this._self, this._then);

  final _DisplaySettings _self;
  final $Res Function(_DisplaySettings) _then;

/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? density = null,Object? pickDisplay = null,Object? rowHeightPx = freezed,Object? startupSpanS = null,Object? spectroPalette = null,Object? spectroDb = null,Object? spectroWindowS = null,}) {
  return _then(_DisplaySettings(
density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as Density,pickDisplay: null == pickDisplay ? _self.pickDisplay : pickDisplay // ignore: cast_nullable_to_non_nullable
as PickDisplay,rowHeightPx: freezed == rowHeightPx ? _self.rowHeightPx : rowHeightPx // ignore: cast_nullable_to_non_nullable
as int?,startupSpanS: null == startupSpanS ? _self.startupSpanS : startupSpanS // ignore: cast_nullable_to_non_nullable
as double,spectroPalette: null == spectroPalette ? _self.spectroPalette : spectroPalette // ignore: cast_nullable_to_non_nullable
as SpectroPalette,spectroDb: null == spectroDb ? _self.spectroDb : spectroDb // ignore: cast_nullable_to_non_nullable
as SpectroDbRange,spectroWindowS: null == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

/// Create a copy of DisplaySettings
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpectroDbRangeCopyWith<$Res> get spectroDb {
  
  return $SpectroDbRangeCopyWith<$Res>(_self.spectroDb, (value) {
    return _then(_self.copyWith(spectroDb: value));
  });
}
}

/// @nodoc
mixin _$ChannelPrefs {

 SpectroDbRange? get spectroDb; double? get spectroWindowS;
/// Create a copy of ChannelPrefs
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelPrefsCopyWith<ChannelPrefs> get copyWith => _$ChannelPrefsCopyWithImpl<ChannelPrefs>(this as ChannelPrefs, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ChannelPrefs;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelPrefs&&(identical(other.spectroDb, _this.spectroDb) || other.spectroDb == _this.spectroDb)&&(identical(other.spectroWindowS, _this.spectroWindowS) || other.spectroWindowS == _this.spectroWindowS));
}


@override
int get hashCode {
  final _this = this as ChannelPrefs;
  return Object.hash(runtimeType,_this.spectroDb,_this.spectroWindowS);
}

@override
String toString() {
  final _this = this as ChannelPrefs;
  return 'ChannelPrefs(spectroDb: ${_this.spectroDb}, spectroWindowS: ${_this.spectroWindowS})';
}


}

/// @nodoc
abstract mixin class $ChannelPrefsCopyWith<$Res>  {
  factory $ChannelPrefsCopyWith(ChannelPrefs value, $Res Function(ChannelPrefs) _then) = _$ChannelPrefsCopyWithImpl;
@useResult
$Res call({
 SpectroDbRange? spectroDb, double? spectroWindowS
});


$SpectroDbRangeCopyWith<$Res>? get spectroDb;

}
/// @nodoc
class _$ChannelPrefsCopyWithImpl<$Res>
    implements $ChannelPrefsCopyWith<$Res> {
  _$ChannelPrefsCopyWithImpl(this._self, this._then);

  final ChannelPrefs _self;
  final $Res Function(ChannelPrefs) _then;

/// Create a copy of ChannelPrefs
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? spectroDb = freezed,Object? spectroWindowS = freezed,}) {
  return _then(ChannelPrefs(
spectroDb: freezed == spectroDb ? _self.spectroDb : spectroDb // ignore: cast_nullable_to_non_nullable
as SpectroDbRange?,spectroWindowS: freezed == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}
/// Create a copy of ChannelPrefs
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpectroDbRangeCopyWith<$Res>? get spectroDb {
    if (_self.spectroDb == null) {
    return null;
  }

  return $SpectroDbRangeCopyWith<$Res>(_self.spectroDb!, (value) {
    return _then(_self.copyWith(spectroDb: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChannelPrefs].
extension ChannelPrefsPatterns on ChannelPrefs {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelPrefs value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelPrefs() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelPrefs value)  $default,){
final _that = this;
switch (_that) {
case _ChannelPrefs():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelPrefs value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelPrefs() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SpectroDbRange? spectroDb,  double? spectroWindowS)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelPrefs() when $default != null:
return $default(_that.spectroDb,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SpectroDbRange? spectroDb,  double? spectroWindowS)  $default,) {final _that = this;
switch (_that) {
case _ChannelPrefs():
return $default(_that.spectroDb,_that.spectroWindowS);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SpectroDbRange? spectroDb,  double? spectroWindowS)?  $default,) {final _that = this;
switch (_that) {
case _ChannelPrefs() when $default != null:
return $default(_that.spectroDb,_that.spectroWindowS);case _:
  return null;

}
}

}

/// @nodoc


class _ChannelPrefs implements ChannelPrefs {
  const _ChannelPrefs({this.spectroDb, this.spectroWindowS});
  

@override final  SpectroDbRange? spectroDb;
@override final  double? spectroWindowS;

/// Create a copy of ChannelPrefs
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelPrefsCopyWith<_ChannelPrefs> get copyWith => __$ChannelPrefsCopyWithImpl<_ChannelPrefs>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelPrefs&&(identical(other.spectroDb, spectroDb) || other.spectroDb == spectroDb)&&(identical(other.spectroWindowS, spectroWindowS) || other.spectroWindowS == spectroWindowS));
}


@override
int get hashCode {
    return Object.hash(runtimeType,spectroDb,spectroWindowS);
}

@override
String toString() {
    return 'ChannelPrefs(spectroDb: $spectroDb, spectroWindowS: $spectroWindowS)';
}


}

/// @nodoc
abstract mixin class _$ChannelPrefsCopyWith<$Res> implements $ChannelPrefsCopyWith<$Res> {
  factory _$ChannelPrefsCopyWith(_ChannelPrefs value, $Res Function(_ChannelPrefs) _then) = __$ChannelPrefsCopyWithImpl;
@override @useResult
$Res call({
 SpectroDbRange? spectroDb, double? spectroWindowS
});


@override $SpectroDbRangeCopyWith<$Res>? get spectroDb;

}
/// @nodoc
class __$ChannelPrefsCopyWithImpl<$Res>
    implements _$ChannelPrefsCopyWith<$Res> {
  __$ChannelPrefsCopyWithImpl(this._self, this._then);

  final _ChannelPrefs _self;
  final $Res Function(_ChannelPrefs) _then;

/// Create a copy of ChannelPrefs
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? spectroDb = freezed,Object? spectroWindowS = freezed,}) {
  return _then(_ChannelPrefs(
spectroDb: freezed == spectroDb ? _self.spectroDb : spectroDb // ignore: cast_nullable_to_non_nullable
as SpectroDbRange?,spectroWindowS: freezed == spectroWindowS ? _self.spectroWindowS : spectroWindowS // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

/// Create a copy of ChannelPrefs
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SpectroDbRangeCopyWith<$Res>? get spectroDb {
    if (_self.spectroDb == null) {
    return null;
  }

  return $SpectroDbRangeCopyWith<$Res>(_self.spectroDb!, (value) {
    return _then(_self.copyWith(spectroDb: value));
  });
}
}

/// @nodoc
mixin _$MapSettings {

 MapBase get base; bool get showCatalog; bool get showLabels; bool get showCircles; MapMode get mode; IntensityScaleId get intensityScale;
/// Create a copy of MapSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapSettingsCopyWith<MapSettings> get copyWith => _$MapSettingsCopyWithImpl<MapSettings>(this as MapSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MapSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapSettings&&(identical(other.base, _this.base) || other.base == _this.base)&&(identical(other.showCatalog, _this.showCatalog) || other.showCatalog == _this.showCatalog)&&(identical(other.showLabels, _this.showLabels) || other.showLabels == _this.showLabels)&&(identical(other.showCircles, _this.showCircles) || other.showCircles == _this.showCircles)&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.intensityScale, _this.intensityScale) || other.intensityScale == _this.intensityScale));
}


@override
int get hashCode {
  final _this = this as MapSettings;
  return Object.hash(runtimeType,_this.base,_this.showCatalog,_this.showLabels,_this.showCircles,_this.mode,_this.intensityScale);
}

@override
String toString() {
  final _this = this as MapSettings;
  return 'MapSettings(base: ${_this.base}, showCatalog: ${_this.showCatalog}, showLabels: ${_this.showLabels}, showCircles: ${_this.showCircles}, mode: ${_this.mode}, intensityScale: ${_this.intensityScale})';
}


}

/// @nodoc
abstract mixin class $MapSettingsCopyWith<$Res>  {
  factory $MapSettingsCopyWith(MapSettings value, $Res Function(MapSettings) _then) = _$MapSettingsCopyWithImpl;
@useResult
$Res call({
 MapBase base, bool showCatalog, bool showLabels, bool showCircles, MapMode mode, IntensityScaleId intensityScale
});




}
/// @nodoc
class _$MapSettingsCopyWithImpl<$Res>
    implements $MapSettingsCopyWith<$Res> {
  _$MapSettingsCopyWithImpl(this._self, this._then);

  final MapSettings _self;
  final $Res Function(MapSettings) _then;

/// Create a copy of MapSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? base = null,Object? showCatalog = null,Object? showLabels = null,Object? showCircles = null,Object? mode = null,Object? intensityScale = null,}) {
  return _then(MapSettings(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as MapBase,showCatalog: null == showCatalog ? _self.showCatalog : showCatalog // ignore: cast_nullable_to_non_nullable
as bool,showLabels: null == showLabels ? _self.showLabels : showLabels // ignore: cast_nullable_to_non_nullable
as bool,showCircles: null == showCircles ? _self.showCircles : showCircles // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as MapMode,intensityScale: null == intensityScale ? _self.intensityScale : intensityScale // ignore: cast_nullable_to_non_nullable
as IntensityScaleId,
  ));
}

}


/// Adds pattern-matching-related methods to [MapSettings].
extension MapSettingsPatterns on MapSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapSettings value)  $default,){
final _that = this;
switch (_that) {
case _MapSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapSettings value)?  $default,){
final _that = this;
switch (_that) {
case _MapSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MapBase base,  bool showCatalog,  bool showLabels,  bool showCircles,  MapMode mode,  IntensityScaleId intensityScale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapSettings() when $default != null:
return $default(_that.base,_that.showCatalog,_that.showLabels,_that.showCircles,_that.mode,_that.intensityScale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MapBase base,  bool showCatalog,  bool showLabels,  bool showCircles,  MapMode mode,  IntensityScaleId intensityScale)  $default,) {final _that = this;
switch (_that) {
case _MapSettings():
return $default(_that.base,_that.showCatalog,_that.showLabels,_that.showCircles,_that.mode,_that.intensityScale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MapBase base,  bool showCatalog,  bool showLabels,  bool showCircles,  MapMode mode,  IntensityScaleId intensityScale)?  $default,) {final _that = this;
switch (_that) {
case _MapSettings() when $default != null:
return $default(_that.base,_that.showCatalog,_that.showLabels,_that.showCircles,_that.mode,_that.intensityScale);case _:
  return null;

}
}

}

/// @nodoc


class _MapSettings extends MapSettings {
  const _MapSettings({this.base = MapBase.standard, this.showCatalog = true, this.showLabels = true, this.showCircles = true, this.mode = MapMode.locate, this.intensityScale = IntensityScaleId.cwa}): super._();
  

@override@JsonKey() final  MapBase base;
@override@JsonKey() final  bool showCatalog;
@override@JsonKey() final  bool showLabels;
@override@JsonKey() final  bool showCircles;
@override@JsonKey() final  MapMode mode;
@override@JsonKey() final  IntensityScaleId intensityScale;

/// Create a copy of MapSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapSettingsCopyWith<_MapSettings> get copyWith => __$MapSettingsCopyWithImpl<_MapSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapSettings&&(identical(other.base, base) || other.base == base)&&(identical(other.showCatalog, showCatalog) || other.showCatalog == showCatalog)&&(identical(other.showLabels, showLabels) || other.showLabels == showLabels)&&(identical(other.showCircles, showCircles) || other.showCircles == showCircles)&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.intensityScale, intensityScale) || other.intensityScale == intensityScale));
}


@override
int get hashCode {
    return Object.hash(runtimeType,base,showCatalog,showLabels,showCircles,mode,intensityScale);
}

@override
String toString() {
    return 'MapSettings(base: $base, showCatalog: $showCatalog, showLabels: $showLabels, showCircles: $showCircles, mode: $mode, intensityScale: $intensityScale)';
}


}

/// @nodoc
abstract mixin class _$MapSettingsCopyWith<$Res> implements $MapSettingsCopyWith<$Res> {
  factory _$MapSettingsCopyWith(_MapSettings value, $Res Function(_MapSettings) _then) = __$MapSettingsCopyWithImpl;
@override @useResult
$Res call({
 MapBase base, bool showCatalog, bool showLabels, bool showCircles, MapMode mode, IntensityScaleId intensityScale
});




}
/// @nodoc
class __$MapSettingsCopyWithImpl<$Res>
    implements _$MapSettingsCopyWith<$Res> {
  __$MapSettingsCopyWithImpl(this._self, this._then);

  final _MapSettings _self;
  final $Res Function(_MapSettings) _then;

/// Create a copy of MapSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? base = null,Object? showCatalog = null,Object? showLabels = null,Object? showCircles = null,Object? mode = null,Object? intensityScale = null,}) {
  return _then(_MapSettings(
base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as MapBase,showCatalog: null == showCatalog ? _self.showCatalog : showCatalog // ignore: cast_nullable_to_non_nullable
as bool,showLabels: null == showLabels ? _self.showLabels : showLabels // ignore: cast_nullable_to_non_nullable
as bool,showCircles: null == showCircles ? _self.showCircles : showCircles // ignore: cast_nullable_to_non_nullable
as bool,mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as MapMode,intensityScale: null == intensityScale ? _self.intensityScale : intensityScale // ignore: cast_nullable_to_non_nullable
as IntensityScaleId,
  ));
}


}

/// @nodoc
mixin _$StationsSettings {

 List<String> get historySelection; PickerMode get pickerMode; List<String> get favourites;
/// Create a copy of StationsSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StationsSettingsCopyWith<StationsSettings> get copyWith => _$StationsSettingsCopyWithImpl<StationsSettings>(this as StationsSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StationsSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StationsSettings&&const DeepCollectionEquality().equals(other.historySelection, _this.historySelection)&&(identical(other.pickerMode, _this.pickerMode) || other.pickerMode == _this.pickerMode)&&const DeepCollectionEquality().equals(other.favourites, _this.favourites));
}


@override
int get hashCode {
  final _this = this as StationsSettings;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.historySelection),_this.pickerMode,const DeepCollectionEquality().hash(_this.favourites));
}

@override
String toString() {
  final _this = this as StationsSettings;
  return 'StationsSettings(historySelection: ${_this.historySelection}, pickerMode: ${_this.pickerMode}, favourites: ${_this.favourites})';
}


}

/// @nodoc
abstract mixin class $StationsSettingsCopyWith<$Res>  {
  factory $StationsSettingsCopyWith(StationsSettings value, $Res Function(StationsSettings) _then) = _$StationsSettingsCopyWithImpl;
@useResult
$Res call({
 List<String> historySelection, PickerMode pickerMode, List<String> favourites
});




}
/// @nodoc
class _$StationsSettingsCopyWithImpl<$Res>
    implements $StationsSettingsCopyWith<$Res> {
  _$StationsSettingsCopyWithImpl(this._self, this._then);

  final StationsSettings _self;
  final $Res Function(StationsSettings) _then;

/// Create a copy of StationsSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? historySelection = null,Object? pickerMode = null,Object? favourites = null,}) {
  return _then(StationsSettings(
historySelection: null == historySelection ? _self.historySelection : historySelection // ignore: cast_nullable_to_non_nullable
as List<String>,pickerMode: null == pickerMode ? _self.pickerMode : pickerMode // ignore: cast_nullable_to_non_nullable
as PickerMode,favourites: null == favourites ? _self.favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [StationsSettings].
extension StationsSettingsPatterns on StationsSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StationsSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StationsSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StationsSettings value)  $default,){
final _that = this;
switch (_that) {
case _StationsSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StationsSettings value)?  $default,){
final _that = this;
switch (_that) {
case _StationsSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> historySelection,  PickerMode pickerMode,  List<String> favourites)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StationsSettings() when $default != null:
return $default(_that.historySelection,_that.pickerMode,_that.favourites);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> historySelection,  PickerMode pickerMode,  List<String> favourites)  $default,) {final _that = this;
switch (_that) {
case _StationsSettings():
return $default(_that.historySelection,_that.pickerMode,_that.favourites);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> historySelection,  PickerMode pickerMode,  List<String> favourites)?  $default,) {final _that = this;
switch (_that) {
case _StationsSettings() when $default != null:
return $default(_that.historySelection,_that.pickerMode,_that.favourites);case _:
  return null;

}
}

}

/// @nodoc


class _StationsSettings extends StationsSettings {
  const _StationsSettings({this.historySelection = const <String>[], this.pickerMode = PickerMode.map, this.favourites = const <String>[]}): super._();
  

@override@JsonKey() final  List<String> historySelection;
@override@JsonKey() final  PickerMode pickerMode;
@override@JsonKey() final  List<String> favourites;

/// Create a copy of StationsSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StationsSettingsCopyWith<_StationsSettings> get copyWith => __$StationsSettingsCopyWithImpl<_StationsSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StationsSettings&&const DeepCollectionEquality().equals(other.historySelection, historySelection)&&(identical(other.pickerMode, pickerMode) || other.pickerMode == pickerMode)&&const DeepCollectionEquality().equals(other.favourites, favourites));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(historySelection),pickerMode,const DeepCollectionEquality().hash(favourites));
}

@override
String toString() {
    return 'StationsSettings(historySelection: $historySelection, pickerMode: $pickerMode, favourites: $favourites)';
}


}

/// @nodoc
abstract mixin class _$StationsSettingsCopyWith<$Res> implements $StationsSettingsCopyWith<$Res> {
  factory _$StationsSettingsCopyWith(_StationsSettings value, $Res Function(_StationsSettings) _then) = __$StationsSettingsCopyWithImpl;
@override @useResult
$Res call({
 List<String> historySelection, PickerMode pickerMode, List<String> favourites
});




}
/// @nodoc
class __$StationsSettingsCopyWithImpl<$Res>
    implements _$StationsSettingsCopyWith<$Res> {
  __$StationsSettingsCopyWithImpl(this._self, this._then);

  final _StationsSettings _self;
  final $Res Function(_StationsSettings) _then;

/// Create a copy of StationsSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? historySelection = null,Object? pickerMode = null,Object? favourites = null,}) {
  return _then(_StationsSettings(
historySelection: null == historySelection ? _self.historySelection : historySelection // ignore: cast_nullable_to_non_nullable
as List<String>,pickerMode: null == pickerMode ? _self.pickerMode : pickerMode // ignore: cast_nullable_to_non_nullable
as PickerMode,favourites: null == favourites ? _self.favourites : favourites // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$SubscriptionsSettings {

 List<String> get pinned; List<String> get unpinned;
/// Create a copy of SubscriptionsSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubscriptionsSettingsCopyWith<SubscriptionsSettings> get copyWith => _$SubscriptionsSettingsCopyWithImpl<SubscriptionsSettings>(this as SubscriptionsSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SubscriptionsSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SubscriptionsSettings&&const DeepCollectionEquality().equals(other.pinned, _this.pinned)&&const DeepCollectionEquality().equals(other.unpinned, _this.unpinned));
}


@override
int get hashCode {
  final _this = this as SubscriptionsSettings;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pinned),const DeepCollectionEquality().hash(_this.unpinned));
}

@override
String toString() {
  final _this = this as SubscriptionsSettings;
  return 'SubscriptionsSettings(pinned: ${_this.pinned}, unpinned: ${_this.unpinned})';
}


}

/// @nodoc
abstract mixin class $SubscriptionsSettingsCopyWith<$Res>  {
  factory $SubscriptionsSettingsCopyWith(SubscriptionsSettings value, $Res Function(SubscriptionsSettings) _then) = _$SubscriptionsSettingsCopyWithImpl;
@useResult
$Res call({
 List<String> pinned, List<String> unpinned
});




}
/// @nodoc
class _$SubscriptionsSettingsCopyWithImpl<$Res>
    implements $SubscriptionsSettingsCopyWith<$Res> {
  _$SubscriptionsSettingsCopyWithImpl(this._self, this._then);

  final SubscriptionsSettings _self;
  final $Res Function(SubscriptionsSettings) _then;

/// Create a copy of SubscriptionsSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pinned = null,Object? unpinned = null,}) {
  return _then(SubscriptionsSettings(
pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as List<String>,unpinned: null == unpinned ? _self.unpinned : unpinned // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [SubscriptionsSettings].
extension SubscriptionsSettingsPatterns on SubscriptionsSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SubscriptionsSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SubscriptionsSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SubscriptionsSettings value)  $default,){
final _that = this;
switch (_that) {
case _SubscriptionsSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SubscriptionsSettings value)?  $default,){
final _that = this;
switch (_that) {
case _SubscriptionsSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> pinned,  List<String> unpinned)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SubscriptionsSettings() when $default != null:
return $default(_that.pinned,_that.unpinned);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> pinned,  List<String> unpinned)  $default,) {final _that = this;
switch (_that) {
case _SubscriptionsSettings():
return $default(_that.pinned,_that.unpinned);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> pinned,  List<String> unpinned)?  $default,) {final _that = this;
switch (_that) {
case _SubscriptionsSettings() when $default != null:
return $default(_that.pinned,_that.unpinned);case _:
  return null;

}
}

}

/// @nodoc


class _SubscriptionsSettings implements SubscriptionsSettings {
  const _SubscriptionsSettings({this.pinned = const <String>[], this.unpinned = const <String>[]});
  

@override@JsonKey() final  List<String> pinned;
@override@JsonKey() final  List<String> unpinned;

/// Create a copy of SubscriptionsSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubscriptionsSettingsCopyWith<_SubscriptionsSettings> get copyWith => __$SubscriptionsSettingsCopyWithImpl<_SubscriptionsSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubscriptionsSettings&&const DeepCollectionEquality().equals(other.pinned, pinned)&&const DeepCollectionEquality().equals(other.unpinned, unpinned));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(pinned),const DeepCollectionEquality().hash(unpinned));
}

@override
String toString() {
    return 'SubscriptionsSettings(pinned: $pinned, unpinned: $unpinned)';
}


}

/// @nodoc
abstract mixin class _$SubscriptionsSettingsCopyWith<$Res> implements $SubscriptionsSettingsCopyWith<$Res> {
  factory _$SubscriptionsSettingsCopyWith(_SubscriptionsSettings value, $Res Function(_SubscriptionsSettings) _then) = __$SubscriptionsSettingsCopyWithImpl;
@override @useResult
$Res call({
 List<String> pinned, List<String> unpinned
});




}
/// @nodoc
class __$SubscriptionsSettingsCopyWithImpl<$Res>
    implements _$SubscriptionsSettingsCopyWith<$Res> {
  __$SubscriptionsSettingsCopyWithImpl(this._self, this._then);

  final _SubscriptionsSettings _self;
  final $Res Function(_SubscriptionsSettings) _then;

/// Create a copy of SubscriptionsSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pinned = null,Object? unpinned = null,}) {
  return _then(_SubscriptionsSettings(
pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as List<String>,unpinned: null == unpinned ? _self.unpinned : unpinned // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$LocateSettings {

 String get model; bool get stationTerms;
/// Create a copy of LocateSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocateSettingsCopyWith<LocateSettings> get copyWith => _$LocateSettingsCopyWithImpl<LocateSettings>(this as LocateSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LocateSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocateSettings&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.stationTerms, _this.stationTerms) || other.stationTerms == _this.stationTerms));
}


@override
int get hashCode {
  final _this = this as LocateSettings;
  return Object.hash(runtimeType,_this.model,_this.stationTerms);
}

@override
String toString() {
  final _this = this as LocateSettings;
  return 'LocateSettings(model: ${_this.model}, stationTerms: ${_this.stationTerms})';
}


}

/// @nodoc
abstract mixin class $LocateSettingsCopyWith<$Res>  {
  factory $LocateSettingsCopyWith(LocateSettings value, $Res Function(LocateSettings) _then) = _$LocateSettingsCopyWithImpl;
@useResult
$Res call({
 String model, bool stationTerms
});




}
/// @nodoc
class _$LocateSettingsCopyWithImpl<$Res>
    implements $LocateSettingsCopyWith<$Res> {
  _$LocateSettingsCopyWithImpl(this._self, this._then);

  final LocateSettings _self;
  final $Res Function(LocateSettings) _then;

/// Create a copy of LocateSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? model = null,Object? stationTerms = null,}) {
  return _then(LocateSettings(
model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,stationTerms: null == stationTerms ? _self.stationTerms : stationTerms // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LocateSettings].
extension LocateSettingsPatterns on LocateSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocateSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocateSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocateSettings value)  $default,){
final _that = this;
switch (_that) {
case _LocateSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocateSettings value)?  $default,){
final _that = this;
switch (_that) {
case _LocateSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String model,  bool stationTerms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocateSettings() when $default != null:
return $default(_that.model,_that.stationTerms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String model,  bool stationTerms)  $default,) {final _that = this;
switch (_that) {
case _LocateSettings():
return $default(_that.model,_that.stationTerms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String model,  bool stationTerms)?  $default,) {final _that = this;
switch (_that) {
case _LocateSettings() when $default != null:
return $default(_that.model,_that.stationTerms);case _:
  return null;

}
}

}

/// @nodoc


class _LocateSettings extends LocateSettings {
  const _LocateSettings({this.model = 'taiwan_h14_1d', this.stationTerms = true}): super._();
  

@override@JsonKey() final  String model;
@override@JsonKey() final  bool stationTerms;

/// Create a copy of LocateSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocateSettingsCopyWith<_LocateSettings> get copyWith => __$LocateSettingsCopyWithImpl<_LocateSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocateSettings&&(identical(other.model, model) || other.model == model)&&(identical(other.stationTerms, stationTerms) || other.stationTerms == stationTerms));
}


@override
int get hashCode {
    return Object.hash(runtimeType,model,stationTerms);
}

@override
String toString() {
    return 'LocateSettings(model: $model, stationTerms: $stationTerms)';
}


}

/// @nodoc
abstract mixin class _$LocateSettingsCopyWith<$Res> implements $LocateSettingsCopyWith<$Res> {
  factory _$LocateSettingsCopyWith(_LocateSettings value, $Res Function(_LocateSettings) _then) = __$LocateSettingsCopyWithImpl;
@override @useResult
$Res call({
 String model, bool stationTerms
});




}
/// @nodoc
class __$LocateSettingsCopyWithImpl<$Res>
    implements _$LocateSettingsCopyWith<$Res> {
  __$LocateSettingsCopyWithImpl(this._self, this._then);

  final _LocateSettings _self;
  final $Res Function(_LocateSettings) _then;

/// Create a copy of LocateSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? model = null,Object? stationTerms = null,}) {
  return _then(_LocateSettings(
model: null == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String,stationTerms: null == stationTerms ? _self.stationTerms : stationTerms // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$VelocityModelView {

 String get id; String get name; VelocityModelScope get scope; String get region; VelocityModelKind get kind; bool get locatable; bool get stationTerms;
/// Create a copy of VelocityModelView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VelocityModelViewCopyWith<VelocityModelView> get copyWith => _$VelocityModelViewCopyWithImpl<VelocityModelView>(this as VelocityModelView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VelocityModelView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VelocityModelView&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&(identical(other.region, _this.region) || other.region == _this.region)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.locatable, _this.locatable) || other.locatable == _this.locatable)&&(identical(other.stationTerms, _this.stationTerms) || other.stationTerms == _this.stationTerms));
}


@override
int get hashCode {
  final _this = this as VelocityModelView;
  return Object.hash(runtimeType,_this.id,_this.name,_this.scope,_this.region,_this.kind,_this.locatable,_this.stationTerms);
}

@override
String toString() {
  final _this = this as VelocityModelView;
  return 'VelocityModelView(id: ${_this.id}, name: ${_this.name}, scope: ${_this.scope}, region: ${_this.region}, kind: ${_this.kind}, locatable: ${_this.locatable}, stationTerms: ${_this.stationTerms})';
}


}

/// @nodoc
abstract mixin class $VelocityModelViewCopyWith<$Res>  {
  factory $VelocityModelViewCopyWith(VelocityModelView value, $Res Function(VelocityModelView) _then) = _$VelocityModelViewCopyWithImpl;
@useResult
$Res call({
 String id, String name, VelocityModelScope scope, String region, VelocityModelKind kind, bool locatable, bool stationTerms
});




}
/// @nodoc
class _$VelocityModelViewCopyWithImpl<$Res>
    implements $VelocityModelViewCopyWith<$Res> {
  _$VelocityModelViewCopyWithImpl(this._self, this._then);

  final VelocityModelView _self;
  final $Res Function(VelocityModelView) _then;

/// Create a copy of VelocityModelView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? scope = null,Object? region = null,Object? kind = null,Object? locatable = null,Object? stationTerms = null,}) {
  return _then(VelocityModelView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as VelocityModelScope,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as VelocityModelKind,locatable: null == locatable ? _self.locatable : locatable // ignore: cast_nullable_to_non_nullable
as bool,stationTerms: null == stationTerms ? _self.stationTerms : stationTerms // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [VelocityModelView].
extension VelocityModelViewPatterns on VelocityModelView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VelocityModelView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VelocityModelView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VelocityModelView value)  $default,){
final _that = this;
switch (_that) {
case _VelocityModelView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VelocityModelView value)?  $default,){
final _that = this;
switch (_that) {
case _VelocityModelView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  VelocityModelScope scope,  String region,  VelocityModelKind kind,  bool locatable,  bool stationTerms)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VelocityModelView() when $default != null:
return $default(_that.id,_that.name,_that.scope,_that.region,_that.kind,_that.locatable,_that.stationTerms);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  VelocityModelScope scope,  String region,  VelocityModelKind kind,  bool locatable,  bool stationTerms)  $default,) {final _that = this;
switch (_that) {
case _VelocityModelView():
return $default(_that.id,_that.name,_that.scope,_that.region,_that.kind,_that.locatable,_that.stationTerms);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  VelocityModelScope scope,  String region,  VelocityModelKind kind,  bool locatable,  bool stationTerms)?  $default,) {final _that = this;
switch (_that) {
case _VelocityModelView() when $default != null:
return $default(_that.id,_that.name,_that.scope,_that.region,_that.kind,_that.locatable,_that.stationTerms);case _:
  return null;

}
}

}

/// @nodoc


class _VelocityModelView implements VelocityModelView {
  const _VelocityModelView({required this.id, required this.name, required this.scope, required this.region, required this.kind, required this.locatable, required this.stationTerms});
  

@override final  String id;
@override final  String name;
@override final  VelocityModelScope scope;
@override final  String region;
@override final  VelocityModelKind kind;
@override final  bool locatable;
@override final  bool stationTerms;

/// Create a copy of VelocityModelView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VelocityModelViewCopyWith<_VelocityModelView> get copyWith => __$VelocityModelViewCopyWithImpl<_VelocityModelView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VelocityModelView&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.scope, scope) || other.scope == scope)&&(identical(other.region, region) || other.region == region)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.locatable, locatable) || other.locatable == locatable)&&(identical(other.stationTerms, stationTerms) || other.stationTerms == stationTerms));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,scope,region,kind,locatable,stationTerms);
}

@override
String toString() {
    return 'VelocityModelView(id: $id, name: $name, scope: $scope, region: $region, kind: $kind, locatable: $locatable, stationTerms: $stationTerms)';
}


}

/// @nodoc
abstract mixin class _$VelocityModelViewCopyWith<$Res> implements $VelocityModelViewCopyWith<$Res> {
  factory _$VelocityModelViewCopyWith(_VelocityModelView value, $Res Function(_VelocityModelView) _then) = __$VelocityModelViewCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, VelocityModelScope scope, String region, VelocityModelKind kind, bool locatable, bool stationTerms
});




}
/// @nodoc
class __$VelocityModelViewCopyWithImpl<$Res>
    implements _$VelocityModelViewCopyWith<$Res> {
  __$VelocityModelViewCopyWithImpl(this._self, this._then);

  final _VelocityModelView _self;
  final $Res Function(_VelocityModelView) _then;

/// Create a copy of VelocityModelView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? scope = null,Object? region = null,Object? kind = null,Object? locatable = null,Object? stationTerms = null,}) {
  return _then(_VelocityModelView(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as VelocityModelScope,region: null == region ? _self.region : region // ignore: cast_nullable_to_non_nullable
as String,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as VelocityModelKind,locatable: null == locatable ? _self.locatable : locatable // ignore: cast_nullable_to_non_nullable
as bool,stationTerms: null == stationTerms ? _self.stationTerms : stationTerms // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$KeyCombo {

 String get key; bool get mod; bool get shift; bool get alt; bool get anyShift;
/// Create a copy of KeyCombo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyComboCopyWith<KeyCombo> get copyWith => _$KeyComboCopyWithImpl<KeyCombo>(this as KeyCombo, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KeyCombo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyCombo&&(identical(other.key, _this.key) || other.key == _this.key)&&(identical(other.mod, _this.mod) || other.mod == _this.mod)&&(identical(other.shift, _this.shift) || other.shift == _this.shift)&&(identical(other.alt, _this.alt) || other.alt == _this.alt)&&(identical(other.anyShift, _this.anyShift) || other.anyShift == _this.anyShift));
}


@override
int get hashCode {
  final _this = this as KeyCombo;
  return Object.hash(runtimeType,_this.key,_this.mod,_this.shift,_this.alt,_this.anyShift);
}

@override
String toString() {
  final _this = this as KeyCombo;
  return 'KeyCombo(key: ${_this.key}, mod: ${_this.mod}, shift: ${_this.shift}, alt: ${_this.alt}, anyShift: ${_this.anyShift})';
}


}

/// @nodoc
abstract mixin class $KeyComboCopyWith<$Res>  {
  factory $KeyComboCopyWith(KeyCombo value, $Res Function(KeyCombo) _then) = _$KeyComboCopyWithImpl;
@useResult
$Res call({
 String key, bool mod, bool shift, bool alt, bool anyShift
});




}
/// @nodoc
class _$KeyComboCopyWithImpl<$Res>
    implements $KeyComboCopyWith<$Res> {
  _$KeyComboCopyWithImpl(this._self, this._then);

  final KeyCombo _self;
  final $Res Function(KeyCombo) _then;

/// Create a copy of KeyCombo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? key = null,Object? mod = null,Object? shift = null,Object? alt = null,Object? anyShift = null,}) {
  return _then(KeyCombo(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,mod: null == mod ? _self.mod : mod // ignore: cast_nullable_to_non_nullable
as bool,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as bool,alt: null == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as bool,anyShift: null == anyShift ? _self.anyShift : anyShift // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [KeyCombo].
extension KeyComboPatterns on KeyCombo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeyCombo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeyCombo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyCombo value)  $default,){
final _that = this;
switch (_that) {
case _KeyCombo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyCombo value)?  $default,){
final _that = this;
switch (_that) {
case _KeyCombo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String key,  bool mod,  bool shift,  bool alt,  bool anyShift)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeyCombo() when $default != null:
return $default(_that.key,_that.mod,_that.shift,_that.alt,_that.anyShift);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String key,  bool mod,  bool shift,  bool alt,  bool anyShift)  $default,) {final _that = this;
switch (_that) {
case _KeyCombo():
return $default(_that.key,_that.mod,_that.shift,_that.alt,_that.anyShift);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String key,  bool mod,  bool shift,  bool alt,  bool anyShift)?  $default,) {final _that = this;
switch (_that) {
case _KeyCombo() when $default != null:
return $default(_that.key,_that.mod,_that.shift,_that.alt,_that.anyShift);case _:
  return null;

}
}

}

/// @nodoc


class _KeyCombo extends KeyCombo {
  const _KeyCombo({required this.key, this.mod = false, this.shift = false, this.alt = false, this.anyShift = false}): super._();
  

@override final  String key;
@override@JsonKey() final  bool mod;
@override@JsonKey() final  bool shift;
@override@JsonKey() final  bool alt;
@override@JsonKey() final  bool anyShift;

/// Create a copy of KeyCombo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeyComboCopyWith<_KeyCombo> get copyWith => __$KeyComboCopyWithImpl<_KeyCombo>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeyCombo&&(identical(other.key, key) || other.key == key)&&(identical(other.mod, mod) || other.mod == mod)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.alt, alt) || other.alt == alt)&&(identical(other.anyShift, anyShift) || other.anyShift == anyShift));
}


@override
int get hashCode {
    return Object.hash(runtimeType,key,mod,shift,alt,anyShift);
}

@override
String toString() {
    return 'KeyCombo(key: $key, mod: $mod, shift: $shift, alt: $alt, anyShift: $anyShift)';
}


}

/// @nodoc
abstract mixin class _$KeyComboCopyWith<$Res> implements $KeyComboCopyWith<$Res> {
  factory _$KeyComboCopyWith(_KeyCombo value, $Res Function(_KeyCombo) _then) = __$KeyComboCopyWithImpl;
@override @useResult
$Res call({
 String key, bool mod, bool shift, bool alt, bool anyShift
});




}
/// @nodoc
class __$KeyComboCopyWithImpl<$Res>
    implements _$KeyComboCopyWith<$Res> {
  __$KeyComboCopyWithImpl(this._self, this._then);

  final _KeyCombo _self;
  final $Res Function(_KeyCombo) _then;

/// Create a copy of KeyCombo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? key = null,Object? mod = null,Object? shift = null,Object? alt = null,Object? anyShift = null,}) {
  return _then(_KeyCombo(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,mod: null == mod ? _self.mod : mod // ignore: cast_nullable_to_non_nullable
as bool,shift: null == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as bool,alt: null == alt ? _self.alt : alt // ignore: cast_nullable_to_non_nullable
as bool,anyShift: null == anyShift ? _self.anyShift : anyShift // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$MonitorLimits {

 (double, double,) get stepS; (double, double,) get windowS; (double, double,) get notifyMagnitude;
/// Create a copy of MonitorLimits
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MonitorLimitsCopyWith<MonitorLimits> get copyWith => _$MonitorLimitsCopyWithImpl<MonitorLimits>(this as MonitorLimits, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MonitorLimits;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MonitorLimits&&(identical(other.stepS, _this.stepS) || other.stepS == _this.stepS)&&(identical(other.windowS, _this.windowS) || other.windowS == _this.windowS)&&(identical(other.notifyMagnitude, _this.notifyMagnitude) || other.notifyMagnitude == _this.notifyMagnitude));
}


@override
int get hashCode {
  final _this = this as MonitorLimits;
  return Object.hash(runtimeType,_this.stepS,_this.windowS,_this.notifyMagnitude);
}

@override
String toString() {
  final _this = this as MonitorLimits;
  return 'MonitorLimits(stepS: ${_this.stepS}, windowS: ${_this.windowS}, notifyMagnitude: ${_this.notifyMagnitude})';
}


}

/// @nodoc
abstract mixin class $MonitorLimitsCopyWith<$Res>  {
  factory $MonitorLimitsCopyWith(MonitorLimits value, $Res Function(MonitorLimits) _then) = _$MonitorLimitsCopyWithImpl;
@useResult
$Res call({
 (double, double,) stepS, (double, double,) windowS, (double, double,) notifyMagnitude
});




}
/// @nodoc
class _$MonitorLimitsCopyWithImpl<$Res>
    implements $MonitorLimitsCopyWith<$Res> {
  _$MonitorLimitsCopyWithImpl(this._self, this._then);

  final MonitorLimits _self;
  final $Res Function(MonitorLimits) _then;

/// Create a copy of MonitorLimits
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? stepS = null,Object? windowS = null,Object? notifyMagnitude = null,}) {
  return _then(MonitorLimits(
stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as (double, double,),windowS: null == windowS ? _self.windowS : windowS // ignore: cast_nullable_to_non_nullable
as (double, double,),notifyMagnitude: null == notifyMagnitude ? _self.notifyMagnitude : notifyMagnitude // ignore: cast_nullable_to_non_nullable
as (double, double,),
  ));
}

}


/// Adds pattern-matching-related methods to [MonitorLimits].
extension MonitorLimitsPatterns on MonitorLimits {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MonitorLimits value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MonitorLimits() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MonitorLimits value)  $default,){
final _that = this;
switch (_that) {
case _MonitorLimits():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MonitorLimits value)?  $default,){
final _that = this;
switch (_that) {
case _MonitorLimits() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( (double, double,) stepS,  (double, double,) windowS,  (double, double,) notifyMagnitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MonitorLimits() when $default != null:
return $default(_that.stepS,_that.windowS,_that.notifyMagnitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( (double, double,) stepS,  (double, double,) windowS,  (double, double,) notifyMagnitude)  $default,) {final _that = this;
switch (_that) {
case _MonitorLimits():
return $default(_that.stepS,_that.windowS,_that.notifyMagnitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( (double, double,) stepS,  (double, double,) windowS,  (double, double,) notifyMagnitude)?  $default,) {final _that = this;
switch (_that) {
case _MonitorLimits() when $default != null:
return $default(_that.stepS,_that.windowS,_that.notifyMagnitude);case _:
  return null;

}
}

}

/// @nodoc


class _MonitorLimits implements MonitorLimits {
  const _MonitorLimits({this.stepS = const (1, 600), this.windowS = const (30, 3600), this.notifyMagnitude = const (-5, 10)});
  

@override@JsonKey() final  (double, double,) stepS;
@override@JsonKey() final  (double, double,) windowS;
@override@JsonKey() final  (double, double,) notifyMagnitude;

/// Create a copy of MonitorLimits
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MonitorLimitsCopyWith<_MonitorLimits> get copyWith => __$MonitorLimitsCopyWithImpl<_MonitorLimits>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MonitorLimits&&(identical(other.stepS, stepS) || other.stepS == stepS)&&(identical(other.windowS, windowS) || other.windowS == windowS)&&(identical(other.notifyMagnitude, notifyMagnitude) || other.notifyMagnitude == notifyMagnitude));
}


@override
int get hashCode {
    return Object.hash(runtimeType,stepS,windowS,notifyMagnitude);
}

@override
String toString() {
    return 'MonitorLimits(stepS: $stepS, windowS: $windowS, notifyMagnitude: $notifyMagnitude)';
}


}

/// @nodoc
abstract mixin class _$MonitorLimitsCopyWith<$Res> implements $MonitorLimitsCopyWith<$Res> {
  factory _$MonitorLimitsCopyWith(_MonitorLimits value, $Res Function(_MonitorLimits) _then) = __$MonitorLimitsCopyWithImpl;
@override @useResult
$Res call({
 (double, double,) stepS, (double, double,) windowS, (double, double,) notifyMagnitude
});




}
/// @nodoc
class __$MonitorLimitsCopyWithImpl<$Res>
    implements _$MonitorLimitsCopyWith<$Res> {
  __$MonitorLimitsCopyWithImpl(this._self, this._then);

  final _MonitorLimits _self;
  final $Res Function(_MonitorLimits) _then;

/// Create a copy of MonitorLimits
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? stepS = null,Object? windowS = null,Object? notifyMagnitude = null,}) {
  return _then(_MonitorLimits(
stepS: null == stepS ? _self.stepS : stepS // ignore: cast_nullable_to_non_nullable
as (double, double,),windowS: null == windowS ? _self.windowS : windowS // ignore: cast_nullable_to_non_nullable
as (double, double,),notifyMagnitude: null == notifyMagnitude ? _self.notifyMagnitude : notifyMagnitude // ignore: cast_nullable_to_non_nullable
as (double, double,),
  ));
}


}

/// @nodoc
mixin _$ConfigLimits {

 MonitorLimits get monitor; DiscordLimits get discord;
/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigLimitsCopyWith<ConfigLimits> get copyWith => _$ConfigLimitsCopyWithImpl<ConfigLimits>(this as ConfigLimits, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConfigLimits;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigLimits&&(identical(other.monitor, _this.monitor) || other.monitor == _this.monitor)&&(identical(other.discord, _this.discord) || other.discord == _this.discord));
}


@override
int get hashCode {
  final _this = this as ConfigLimits;
  return Object.hash(runtimeType,_this.monitor,_this.discord);
}

@override
String toString() {
  final _this = this as ConfigLimits;
  return 'ConfigLimits(monitor: ${_this.monitor}, discord: ${_this.discord})';
}


}

/// @nodoc
abstract mixin class $ConfigLimitsCopyWith<$Res>  {
  factory $ConfigLimitsCopyWith(ConfigLimits value, $Res Function(ConfigLimits) _then) = _$ConfigLimitsCopyWithImpl;
@useResult
$Res call({
 MonitorLimits monitor, DiscordLimits discord
});


$MonitorLimitsCopyWith<$Res> get monitor;$DiscordLimitsCopyWith<$Res> get discord;

}
/// @nodoc
class _$ConfigLimitsCopyWithImpl<$Res>
    implements $ConfigLimitsCopyWith<$Res> {
  _$ConfigLimitsCopyWithImpl(this._self, this._then);

  final ConfigLimits _self;
  final $Res Function(ConfigLimits) _then;

/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? monitor = null,Object? discord = null,}) {
  return _then(ConfigLimits(
monitor: null == monitor ? _self.monitor : monitor // ignore: cast_nullable_to_non_nullable
as MonitorLimits,discord: null == discord ? _self.discord : discord // ignore: cast_nullable_to_non_nullable
as DiscordLimits,
  ));
}
/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorLimitsCopyWith<$Res> get monitor {
  
  return $MonitorLimitsCopyWith<$Res>(_self.monitor, (value) {
    return _then(_self.copyWith(monitor: value));
  });
}/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscordLimitsCopyWith<$Res> get discord {
  
  return $DiscordLimitsCopyWith<$Res>(_self.discord, (value) {
    return _then(_self.copyWith(discord: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConfigLimits].
extension ConfigLimitsPatterns on ConfigLimits {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigLimits value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigLimits() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigLimits value)  $default,){
final _that = this;
switch (_that) {
case _ConfigLimits():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigLimits value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigLimits() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MonitorLimits monitor,  DiscordLimits discord)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigLimits() when $default != null:
return $default(_that.monitor,_that.discord);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MonitorLimits monitor,  DiscordLimits discord)  $default,) {final _that = this;
switch (_that) {
case _ConfigLimits():
return $default(_that.monitor,_that.discord);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MonitorLimits monitor,  DiscordLimits discord)?  $default,) {final _that = this;
switch (_that) {
case _ConfigLimits() when $default != null:
return $default(_that.monitor,_that.discord);case _:
  return null;

}
}

}

/// @nodoc


class _ConfigLimits implements ConfigLimits {
  const _ConfigLimits({this.monitor = const MonitorLimits(), this.discord = const DiscordLimits()});
  

@override@JsonKey() final  MonitorLimits monitor;
@override@JsonKey() final  DiscordLimits discord;

/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigLimitsCopyWith<_ConfigLimits> get copyWith => __$ConfigLimitsCopyWithImpl<_ConfigLimits>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigLimits&&(identical(other.monitor, monitor) || other.monitor == monitor)&&(identical(other.discord, discord) || other.discord == discord));
}


@override
int get hashCode {
    return Object.hash(runtimeType,monitor,discord);
}

@override
String toString() {
    return 'ConfigLimits(monitor: $monitor, discord: $discord)';
}


}

/// @nodoc
abstract mixin class _$ConfigLimitsCopyWith<$Res> implements $ConfigLimitsCopyWith<$Res> {
  factory _$ConfigLimitsCopyWith(_ConfigLimits value, $Res Function(_ConfigLimits) _then) = __$ConfigLimitsCopyWithImpl;
@override @useResult
$Res call({
 MonitorLimits monitor, DiscordLimits discord
});


@override $MonitorLimitsCopyWith<$Res> get monitor;@override $DiscordLimitsCopyWith<$Res> get discord;

}
/// @nodoc
class __$ConfigLimitsCopyWithImpl<$Res>
    implements _$ConfigLimitsCopyWith<$Res> {
  __$ConfigLimitsCopyWithImpl(this._self, this._then);

  final _ConfigLimits _self;
  final $Res Function(_ConfigLimits) _then;

/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? monitor = null,Object? discord = null,}) {
  return _then(_ConfigLimits(
monitor: null == monitor ? _self.monitor : monitor // ignore: cast_nullable_to_non_nullable
as MonitorLimits,discord: null == discord ? _self.discord : discord // ignore: cast_nullable_to_non_nullable
as DiscordLimits,
  ));
}

/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorLimitsCopyWith<$Res> get monitor {
  
  return $MonitorLimitsCopyWith<$Res>(_self.monitor, (value) {
    return _then(_self.copyWith(monitor: value));
  });
}/// Create a copy of ConfigLimits
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscordLimitsCopyWith<$Res> get discord {
  
  return $DiscordLimitsCopyWith<$Res>(_self.discord, (value) {
    return _then(_self.copyWith(discord: value));
  });
}
}

/// @nodoc
mixin _$ConfigView {

 int get revision; Map<SectionName, int> get sectionRevisions; List<SectionName> get readOnlySections; GeneralSettings get general; String? get ntpServer; List<DataSourceConfig> get sources; List<String> get builtinIds; bool get needsApply; List<HistorySourceOption> get historySources; SubscriptionsSettings get subscriptions; StationsSettings get stations; MonitorSettings get monitor; LocateSettings get locate; List<VelocityModelView> get velocityModels; DisplaySettings get display; Map<String, ChannelPrefs> get channelPrefs; MapSettings get map; Map<String, KeyCombo> get keybindings; DiscordSettings get discord; JsonMap? get workspace; ConfigLimits get limits;
/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigViewCopyWith<ConfigView> get copyWith => _$ConfigViewCopyWithImpl<ConfigView>(this as ConfigView, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConfigView;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfigView&&(identical(other.revision, _this.revision) || other.revision == _this.revision)&&const DeepCollectionEquality().equals(other.sectionRevisions, _this.sectionRevisions)&&const DeepCollectionEquality().equals(other.readOnlySections, _this.readOnlySections)&&(identical(other.general, _this.general) || other.general == _this.general)&&(identical(other.ntpServer, _this.ntpServer) || other.ntpServer == _this.ntpServer)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&const DeepCollectionEquality().equals(other.builtinIds, _this.builtinIds)&&(identical(other.needsApply, _this.needsApply) || other.needsApply == _this.needsApply)&&const DeepCollectionEquality().equals(other.historySources, _this.historySources)&&(identical(other.subscriptions, _this.subscriptions) || other.subscriptions == _this.subscriptions)&&(identical(other.stations, _this.stations) || other.stations == _this.stations)&&(identical(other.monitor, _this.monitor) || other.monitor == _this.monitor)&&(identical(other.locate, _this.locate) || other.locate == _this.locate)&&const DeepCollectionEquality().equals(other.velocityModels, _this.velocityModels)&&(identical(other.display, _this.display) || other.display == _this.display)&&const DeepCollectionEquality().equals(other.channelPrefs, _this.channelPrefs)&&(identical(other.map, _this.map) || other.map == _this.map)&&const DeepCollectionEquality().equals(other.keybindings, _this.keybindings)&&(identical(other.discord, _this.discord) || other.discord == _this.discord)&&const DeepCollectionEquality().equals(other.workspace, _this.workspace)&&(identical(other.limits, _this.limits) || other.limits == _this.limits));
}


@override
int get hashCode {
  final _this = this as ConfigView;
  return Object.hashAll([runtimeType,_this.revision,const DeepCollectionEquality().hash(_this.sectionRevisions),const DeepCollectionEquality().hash(_this.readOnlySections),_this.general,_this.ntpServer,const DeepCollectionEquality().hash(_this.sources),const DeepCollectionEquality().hash(_this.builtinIds),_this.needsApply,const DeepCollectionEquality().hash(_this.historySources),_this.subscriptions,_this.stations,_this.monitor,_this.locate,const DeepCollectionEquality().hash(_this.velocityModels),_this.display,const DeepCollectionEquality().hash(_this.channelPrefs),_this.map,const DeepCollectionEquality().hash(_this.keybindings),_this.discord,const DeepCollectionEquality().hash(_this.workspace),_this.limits]);
}

@override
String toString() {
  final _this = this as ConfigView;
  return 'ConfigView(revision: ${_this.revision}, sectionRevisions: ${_this.sectionRevisions}, readOnlySections: ${_this.readOnlySections}, general: ${_this.general}, ntpServer: ${_this.ntpServer}, sources: ${_this.sources}, builtinIds: ${_this.builtinIds}, needsApply: ${_this.needsApply}, historySources: ${_this.historySources}, subscriptions: ${_this.subscriptions}, stations: ${_this.stations}, monitor: ${_this.monitor}, locate: ${_this.locate}, velocityModels: ${_this.velocityModels}, display: ${_this.display}, channelPrefs: ${_this.channelPrefs}, map: ${_this.map}, keybindings: ${_this.keybindings}, discord: ${_this.discord}, workspace: ${_this.workspace}, limits: ${_this.limits})';
}


}

/// @nodoc
abstract mixin class $ConfigViewCopyWith<$Res>  {
  factory $ConfigViewCopyWith(ConfigView value, $Res Function(ConfigView) _then) = _$ConfigViewCopyWithImpl;
@useResult
$Res call({
 int revision, Map<SectionName, int> sectionRevisions, List<SectionName> readOnlySections, GeneralSettings general, String? ntpServer, List<DataSourceConfig> sources, List<String> builtinIds, bool needsApply, List<HistorySourceOption> historySources, SubscriptionsSettings subscriptions, StationsSettings stations, MonitorSettings monitor, LocateSettings locate, List<VelocityModelView> velocityModels, DisplaySettings display, Map<String, ChannelPrefs> channelPrefs, MapSettings map, Map<String, KeyCombo> keybindings, DiscordSettings discord, JsonMap? workspace, ConfigLimits limits
});


$GeneralSettingsCopyWith<$Res> get general;$SubscriptionsSettingsCopyWith<$Res> get subscriptions;$StationsSettingsCopyWith<$Res> get stations;$MonitorSettingsCopyWith<$Res> get monitor;$LocateSettingsCopyWith<$Res> get locate;$DisplaySettingsCopyWith<$Res> get display;$MapSettingsCopyWith<$Res> get map;$DiscordSettingsCopyWith<$Res> get discord;$ConfigLimitsCopyWith<$Res> get limits;

}
/// @nodoc
class _$ConfigViewCopyWithImpl<$Res>
    implements $ConfigViewCopyWith<$Res> {
  _$ConfigViewCopyWithImpl(this._self, this._then);

  final ConfigView _self;
  final $Res Function(ConfigView) _then;

/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? revision = null,Object? sectionRevisions = null,Object? readOnlySections = null,Object? general = null,Object? ntpServer = freezed,Object? sources = null,Object? builtinIds = null,Object? needsApply = null,Object? historySources = null,Object? subscriptions = null,Object? stations = null,Object? monitor = null,Object? locate = null,Object? velocityModels = null,Object? display = null,Object? channelPrefs = null,Object? map = null,Object? keybindings = null,Object? discord = null,Object? workspace = freezed,Object? limits = null,}) {
  return _then(ConfigView(
revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,sectionRevisions: null == sectionRevisions ? _self.sectionRevisions : sectionRevisions // ignore: cast_nullable_to_non_nullable
as Map<SectionName, int>,readOnlySections: null == readOnlySections ? _self.readOnlySections : readOnlySections // ignore: cast_nullable_to_non_nullable
as List<SectionName>,general: null == general ? _self.general : general // ignore: cast_nullable_to_non_nullable
as GeneralSettings,ntpServer: freezed == ntpServer ? _self.ntpServer : ntpServer // ignore: cast_nullable_to_non_nullable
as String?,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<DataSourceConfig>,builtinIds: null == builtinIds ? _self.builtinIds : builtinIds // ignore: cast_nullable_to_non_nullable
as List<String>,needsApply: null == needsApply ? _self.needsApply : needsApply // ignore: cast_nullable_to_non_nullable
as bool,historySources: null == historySources ? _self.historySources : historySources // ignore: cast_nullable_to_non_nullable
as List<HistorySourceOption>,subscriptions: null == subscriptions ? _self.subscriptions : subscriptions // ignore: cast_nullable_to_non_nullable
as SubscriptionsSettings,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as StationsSettings,monitor: null == monitor ? _self.monitor : monitor // ignore: cast_nullable_to_non_nullable
as MonitorSettings,locate: null == locate ? _self.locate : locate // ignore: cast_nullable_to_non_nullable
as LocateSettings,velocityModels: null == velocityModels ? _self.velocityModels : velocityModels // ignore: cast_nullable_to_non_nullable
as List<VelocityModelView>,display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as DisplaySettings,channelPrefs: null == channelPrefs ? _self.channelPrefs : channelPrefs // ignore: cast_nullable_to_non_nullable
as Map<String, ChannelPrefs>,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as MapSettings,keybindings: null == keybindings ? _self.keybindings : keybindings // ignore: cast_nullable_to_non_nullable
as Map<String, KeyCombo>,discord: null == discord ? _self.discord : discord // ignore: cast_nullable_to_non_nullable
as DiscordSettings,workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as JsonMap?,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as ConfigLimits,
  ));
}
/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeneralSettingsCopyWith<$Res> get general {
  
  return $GeneralSettingsCopyWith<$Res>(_self.general, (value) {
    return _then(_self.copyWith(general: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionsSettingsCopyWith<$Res> get subscriptions {
  
  return $SubscriptionsSettingsCopyWith<$Res>(_self.subscriptions, (value) {
    return _then(_self.copyWith(subscriptions: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StationsSettingsCopyWith<$Res> get stations {
  
  return $StationsSettingsCopyWith<$Res>(_self.stations, (value) {
    return _then(_self.copyWith(stations: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorSettingsCopyWith<$Res> get monitor {
  
  return $MonitorSettingsCopyWith<$Res>(_self.monitor, (value) {
    return _then(_self.copyWith(monitor: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocateSettingsCopyWith<$Res> get locate {
  
  return $LocateSettingsCopyWith<$Res>(_self.locate, (value) {
    return _then(_self.copyWith(locate: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplaySettingsCopyWith<$Res> get display {
  
  return $DisplaySettingsCopyWith<$Res>(_self.display, (value) {
    return _then(_self.copyWith(display: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapSettingsCopyWith<$Res> get map {
  
  return $MapSettingsCopyWith<$Res>(_self.map, (value) {
    return _then(_self.copyWith(map: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscordSettingsCopyWith<$Res> get discord {
  
  return $DiscordSettingsCopyWith<$Res>(_self.discord, (value) {
    return _then(_self.copyWith(discord: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfigLimitsCopyWith<$Res> get limits {
  
  return $ConfigLimitsCopyWith<$Res>(_self.limits, (value) {
    return _then(_self.copyWith(limits: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConfigView].
extension ConfigViewPatterns on ConfigView {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigView value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigView() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigView value)  $default,){
final _that = this;
switch (_that) {
case _ConfigView():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigView value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigView() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int revision,  Map<SectionName, int> sectionRevisions,  List<SectionName> readOnlySections,  GeneralSettings general,  String? ntpServer,  List<DataSourceConfig> sources,  List<String> builtinIds,  bool needsApply,  List<HistorySourceOption> historySources,  SubscriptionsSettings subscriptions,  StationsSettings stations,  MonitorSettings monitor,  LocateSettings locate,  List<VelocityModelView> velocityModels,  DisplaySettings display,  Map<String, ChannelPrefs> channelPrefs,  MapSettings map,  Map<String, KeyCombo> keybindings,  DiscordSettings discord,  JsonMap? workspace,  ConfigLimits limits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigView() when $default != null:
return $default(_that.revision,_that.sectionRevisions,_that.readOnlySections,_that.general,_that.ntpServer,_that.sources,_that.builtinIds,_that.needsApply,_that.historySources,_that.subscriptions,_that.stations,_that.monitor,_that.locate,_that.velocityModels,_that.display,_that.channelPrefs,_that.map,_that.keybindings,_that.discord,_that.workspace,_that.limits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int revision,  Map<SectionName, int> sectionRevisions,  List<SectionName> readOnlySections,  GeneralSettings general,  String? ntpServer,  List<DataSourceConfig> sources,  List<String> builtinIds,  bool needsApply,  List<HistorySourceOption> historySources,  SubscriptionsSettings subscriptions,  StationsSettings stations,  MonitorSettings monitor,  LocateSettings locate,  List<VelocityModelView> velocityModels,  DisplaySettings display,  Map<String, ChannelPrefs> channelPrefs,  MapSettings map,  Map<String, KeyCombo> keybindings,  DiscordSettings discord,  JsonMap? workspace,  ConfigLimits limits)  $default,) {final _that = this;
switch (_that) {
case _ConfigView():
return $default(_that.revision,_that.sectionRevisions,_that.readOnlySections,_that.general,_that.ntpServer,_that.sources,_that.builtinIds,_that.needsApply,_that.historySources,_that.subscriptions,_that.stations,_that.monitor,_that.locate,_that.velocityModels,_that.display,_that.channelPrefs,_that.map,_that.keybindings,_that.discord,_that.workspace,_that.limits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int revision,  Map<SectionName, int> sectionRevisions,  List<SectionName> readOnlySections,  GeneralSettings general,  String? ntpServer,  List<DataSourceConfig> sources,  List<String> builtinIds,  bool needsApply,  List<HistorySourceOption> historySources,  SubscriptionsSettings subscriptions,  StationsSettings stations,  MonitorSettings monitor,  LocateSettings locate,  List<VelocityModelView> velocityModels,  DisplaySettings display,  Map<String, ChannelPrefs> channelPrefs,  MapSettings map,  Map<String, KeyCombo> keybindings,  DiscordSettings discord,  JsonMap? workspace,  ConfigLimits limits)?  $default,) {final _that = this;
switch (_that) {
case _ConfigView() when $default != null:
return $default(_that.revision,_that.sectionRevisions,_that.readOnlySections,_that.general,_that.ntpServer,_that.sources,_that.builtinIds,_that.needsApply,_that.historySources,_that.subscriptions,_that.stations,_that.monitor,_that.locate,_that.velocityModels,_that.display,_that.channelPrefs,_that.map,_that.keybindings,_that.discord,_that.workspace,_that.limits);case _:
  return null;

}
}

}

/// @nodoc


class _ConfigView extends ConfigView {
  const _ConfigView({this.revision = 0, this.sectionRevisions = const <SectionName, int>{}, this.readOnlySections = const <SectionName>[], this.general = const GeneralSettings(), this.ntpServer, this.sources = builtinSources, this.builtinIds = _builtinIds, this.needsApply = false, this.historySources = _builtinHistorySources, this.subscriptions = const SubscriptionsSettings(), this.stations = const StationsSettings(), this.monitor = const MonitorSettings(), this.locate = const LocateSettings(), this.velocityModels = bundledVelocityModels, this.display = const DisplaySettings(), this.channelPrefs = const <String, ChannelPrefs>{}, this.map = const MapSettings(), this.keybindings = const <String, KeyCombo>{}, this.discord = const DiscordSettings(), this.workspace, this.limits = const ConfigLimits()}): super._();
  

@override@JsonKey() final  int revision;
@override@JsonKey() final  Map<SectionName, int> sectionRevisions;
@override@JsonKey() final  List<SectionName> readOnlySections;
@override@JsonKey() final  GeneralSettings general;
@override final  String? ntpServer;
@override@JsonKey() final  List<DataSourceConfig> sources;
@override@JsonKey() final  List<String> builtinIds;
@override@JsonKey() final  bool needsApply;
@override@JsonKey() final  List<HistorySourceOption> historySources;
@override@JsonKey() final  SubscriptionsSettings subscriptions;
@override@JsonKey() final  StationsSettings stations;
@override@JsonKey() final  MonitorSettings monitor;
@override@JsonKey() final  LocateSettings locate;
@override@JsonKey() final  List<VelocityModelView> velocityModels;
@override@JsonKey() final  DisplaySettings display;
@override@JsonKey() final  Map<String, ChannelPrefs> channelPrefs;
@override@JsonKey() final  MapSettings map;
@override@JsonKey() final  Map<String, KeyCombo> keybindings;
@override@JsonKey() final  DiscordSettings discord;
@override final  JsonMap? workspace;
@override@JsonKey() final  ConfigLimits limits;

/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigViewCopyWith<_ConfigView> get copyWith => __$ConfigViewCopyWithImpl<_ConfigView>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfigView&&(identical(other.revision, revision) || other.revision == revision)&&const DeepCollectionEquality().equals(other.sectionRevisions, sectionRevisions)&&const DeepCollectionEquality().equals(other.readOnlySections, readOnlySections)&&(identical(other.general, general) || other.general == general)&&(identical(other.ntpServer, ntpServer) || other.ntpServer == ntpServer)&&const DeepCollectionEquality().equals(other.sources, sources)&&const DeepCollectionEquality().equals(other.builtinIds, builtinIds)&&(identical(other.needsApply, needsApply) || other.needsApply == needsApply)&&const DeepCollectionEquality().equals(other.historySources, historySources)&&(identical(other.subscriptions, subscriptions) || other.subscriptions == subscriptions)&&(identical(other.stations, stations) || other.stations == stations)&&(identical(other.monitor, monitor) || other.monitor == monitor)&&(identical(other.locate, locate) || other.locate == locate)&&const DeepCollectionEquality().equals(other.velocityModels, velocityModels)&&(identical(other.display, display) || other.display == display)&&const DeepCollectionEquality().equals(other.channelPrefs, channelPrefs)&&(identical(other.map, map) || other.map == map)&&const DeepCollectionEquality().equals(other.keybindings, keybindings)&&(identical(other.discord, discord) || other.discord == discord)&&const DeepCollectionEquality().equals(other.workspace, workspace)&&(identical(other.limits, limits) || other.limits == limits));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,revision,const DeepCollectionEquality().hash(sectionRevisions),const DeepCollectionEquality().hash(readOnlySections),general,ntpServer,const DeepCollectionEquality().hash(sources),const DeepCollectionEquality().hash(builtinIds),needsApply,const DeepCollectionEquality().hash(historySources),subscriptions,stations,monitor,locate,const DeepCollectionEquality().hash(velocityModels),display,const DeepCollectionEquality().hash(channelPrefs),map,const DeepCollectionEquality().hash(keybindings),discord,const DeepCollectionEquality().hash(workspace),limits]);
}

@override
String toString() {
    return 'ConfigView(revision: $revision, sectionRevisions: $sectionRevisions, readOnlySections: $readOnlySections, general: $general, ntpServer: $ntpServer, sources: $sources, builtinIds: $builtinIds, needsApply: $needsApply, historySources: $historySources, subscriptions: $subscriptions, stations: $stations, monitor: $monitor, locate: $locate, velocityModels: $velocityModels, display: $display, channelPrefs: $channelPrefs, map: $map, keybindings: $keybindings, discord: $discord, workspace: $workspace, limits: $limits)';
}


}

/// @nodoc
abstract mixin class _$ConfigViewCopyWith<$Res> implements $ConfigViewCopyWith<$Res> {
  factory _$ConfigViewCopyWith(_ConfigView value, $Res Function(_ConfigView) _then) = __$ConfigViewCopyWithImpl;
@override @useResult
$Res call({
 int revision, Map<SectionName, int> sectionRevisions, List<SectionName> readOnlySections, GeneralSettings general, String? ntpServer, List<DataSourceConfig> sources, List<String> builtinIds, bool needsApply, List<HistorySourceOption> historySources, SubscriptionsSettings subscriptions, StationsSettings stations, MonitorSettings monitor, LocateSettings locate, List<VelocityModelView> velocityModels, DisplaySettings display, Map<String, ChannelPrefs> channelPrefs, MapSettings map, Map<String, KeyCombo> keybindings, DiscordSettings discord, JsonMap? workspace, ConfigLimits limits
});


@override $GeneralSettingsCopyWith<$Res> get general;@override $SubscriptionsSettingsCopyWith<$Res> get subscriptions;@override $StationsSettingsCopyWith<$Res> get stations;@override $MonitorSettingsCopyWith<$Res> get monitor;@override $LocateSettingsCopyWith<$Res> get locate;@override $DisplaySettingsCopyWith<$Res> get display;@override $MapSettingsCopyWith<$Res> get map;@override $DiscordSettingsCopyWith<$Res> get discord;@override $ConfigLimitsCopyWith<$Res> get limits;

}
/// @nodoc
class __$ConfigViewCopyWithImpl<$Res>
    implements _$ConfigViewCopyWith<$Res> {
  __$ConfigViewCopyWithImpl(this._self, this._then);

  final _ConfigView _self;
  final $Res Function(_ConfigView) _then;

/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? revision = null,Object? sectionRevisions = null,Object? readOnlySections = null,Object? general = null,Object? ntpServer = freezed,Object? sources = null,Object? builtinIds = null,Object? needsApply = null,Object? historySources = null,Object? subscriptions = null,Object? stations = null,Object? monitor = null,Object? locate = null,Object? velocityModels = null,Object? display = null,Object? channelPrefs = null,Object? map = null,Object? keybindings = null,Object? discord = null,Object? workspace = freezed,Object? limits = null,}) {
  return _then(_ConfigView(
revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,sectionRevisions: null == sectionRevisions ? _self.sectionRevisions : sectionRevisions // ignore: cast_nullable_to_non_nullable
as Map<SectionName, int>,readOnlySections: null == readOnlySections ? _self.readOnlySections : readOnlySections // ignore: cast_nullable_to_non_nullable
as List<SectionName>,general: null == general ? _self.general : general // ignore: cast_nullable_to_non_nullable
as GeneralSettings,ntpServer: freezed == ntpServer ? _self.ntpServer : ntpServer // ignore: cast_nullable_to_non_nullable
as String?,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<DataSourceConfig>,builtinIds: null == builtinIds ? _self.builtinIds : builtinIds // ignore: cast_nullable_to_non_nullable
as List<String>,needsApply: null == needsApply ? _self.needsApply : needsApply // ignore: cast_nullable_to_non_nullable
as bool,historySources: null == historySources ? _self.historySources : historySources // ignore: cast_nullable_to_non_nullable
as List<HistorySourceOption>,subscriptions: null == subscriptions ? _self.subscriptions : subscriptions // ignore: cast_nullable_to_non_nullable
as SubscriptionsSettings,stations: null == stations ? _self.stations : stations // ignore: cast_nullable_to_non_nullable
as StationsSettings,monitor: null == monitor ? _self.monitor : monitor // ignore: cast_nullable_to_non_nullable
as MonitorSettings,locate: null == locate ? _self.locate : locate // ignore: cast_nullable_to_non_nullable
as LocateSettings,velocityModels: null == velocityModels ? _self.velocityModels : velocityModels // ignore: cast_nullable_to_non_nullable
as List<VelocityModelView>,display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as DisplaySettings,channelPrefs: null == channelPrefs ? _self.channelPrefs : channelPrefs // ignore: cast_nullable_to_non_nullable
as Map<String, ChannelPrefs>,map: null == map ? _self.map : map // ignore: cast_nullable_to_non_nullable
as MapSettings,keybindings: null == keybindings ? _self.keybindings : keybindings // ignore: cast_nullable_to_non_nullable
as Map<String, KeyCombo>,discord: null == discord ? _self.discord : discord // ignore: cast_nullable_to_non_nullable
as DiscordSettings,workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as JsonMap?,limits: null == limits ? _self.limits : limits // ignore: cast_nullable_to_non_nullable
as ConfigLimits,
  ));
}

/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GeneralSettingsCopyWith<$Res> get general {
  
  return $GeneralSettingsCopyWith<$Res>(_self.general, (value) {
    return _then(_self.copyWith(general: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SubscriptionsSettingsCopyWith<$Res> get subscriptions {
  
  return $SubscriptionsSettingsCopyWith<$Res>(_self.subscriptions, (value) {
    return _then(_self.copyWith(subscriptions: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StationsSettingsCopyWith<$Res> get stations {
  
  return $StationsSettingsCopyWith<$Res>(_self.stations, (value) {
    return _then(_self.copyWith(stations: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MonitorSettingsCopyWith<$Res> get monitor {
  
  return $MonitorSettingsCopyWith<$Res>(_self.monitor, (value) {
    return _then(_self.copyWith(monitor: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocateSettingsCopyWith<$Res> get locate {
  
  return $LocateSettingsCopyWith<$Res>(_self.locate, (value) {
    return _then(_self.copyWith(locate: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DisplaySettingsCopyWith<$Res> get display {
  
  return $DisplaySettingsCopyWith<$Res>(_self.display, (value) {
    return _then(_self.copyWith(display: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapSettingsCopyWith<$Res> get map {
  
  return $MapSettingsCopyWith<$Res>(_self.map, (value) {
    return _then(_self.copyWith(map: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DiscordSettingsCopyWith<$Res> get discord {
  
  return $DiscordSettingsCopyWith<$Res>(_self.discord, (value) {
    return _then(_self.copyWith(discord: value));
  });
}/// Create a copy of ConfigView
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfigLimitsCopyWith<$Res> get limits {
  
  return $ConfigLimitsCopyWith<$Res>(_self.limits, (value) {
    return _then(_self.copyWith(limits: value));
  });
}
}

// dart format on
