// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discord.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WebhookConfig {

 String get label; String get url; bool get enabled; double get minMagnitude;
/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WebhookConfigCopyWith<WebhookConfig> get copyWith => _$WebhookConfigCopyWithImpl<WebhookConfig>(this as WebhookConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WebhookConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WebhookConfig&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.minMagnitude, _this.minMagnitude) || other.minMagnitude == _this.minMagnitude));
}


@override
int get hashCode {
  final _this = this as WebhookConfig;
  return Object.hash(runtimeType,_this.label,_this.url,_this.enabled,_this.minMagnitude);
}



}

/// @nodoc
abstract mixin class $WebhookConfigCopyWith<$Res>  {
  factory $WebhookConfigCopyWith(WebhookConfig value, $Res Function(WebhookConfig) _then) = _$WebhookConfigCopyWithImpl;
@useResult
$Res call({
 String label, String url, bool enabled, double minMagnitude
});




}
/// @nodoc
class _$WebhookConfigCopyWithImpl<$Res>
    implements $WebhookConfigCopyWith<$Res> {
  _$WebhookConfigCopyWithImpl(this._self, this._then);

  final WebhookConfig _self;
  final $Res Function(WebhookConfig) _then;

/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? label = null,Object? url = null,Object? enabled = null,Object? minMagnitude = null,}) {
  return _then(WebhookConfig(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,minMagnitude: null == minMagnitude ? _self.minMagnitude : minMagnitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WebhookConfig].
extension WebhookConfigPatterns on WebhookConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WebhookConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WebhookConfig value)  $default,){
final _that = this;
switch (_that) {
case _WebhookConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WebhookConfig value)?  $default,){
final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String label,  String url,  bool enabled,  double minMagnitude)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
return $default(_that.label,_that.url,_that.enabled,_that.minMagnitude);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String label,  String url,  bool enabled,  double minMagnitude)  $default,) {final _that = this;
switch (_that) {
case _WebhookConfig():
return $default(_that.label,_that.url,_that.enabled,_that.minMagnitude);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String label,  String url,  bool enabled,  double minMagnitude)?  $default,) {final _that = this;
switch (_that) {
case _WebhookConfig() when $default != null:
return $default(_that.label,_that.url,_that.enabled,_that.minMagnitude);case _:
  return null;

}
}

}

/// @nodoc


class _WebhookConfig extends WebhookConfig {
  const _WebhookConfig({this.label = '', required this.url, this.enabled = true, this.minMagnitude = defaultWebhookMinMagnitude}): super._();
  

@override@JsonKey() final  String label;
@override final  String url;
@override@JsonKey() final  bool enabled;
@override@JsonKey() final  double minMagnitude;

/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WebhookConfigCopyWith<_WebhookConfig> get copyWith => __$WebhookConfigCopyWithImpl<_WebhookConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WebhookConfig&&(identical(other.label, label) || other.label == label)&&(identical(other.url, url) || other.url == url)&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.minMagnitude, minMagnitude) || other.minMagnitude == minMagnitude));
}


@override
int get hashCode {
    return Object.hash(runtimeType,label,url,enabled,minMagnitude);
}



}

/// @nodoc
abstract mixin class _$WebhookConfigCopyWith<$Res> implements $WebhookConfigCopyWith<$Res> {
  factory _$WebhookConfigCopyWith(_WebhookConfig value, $Res Function(_WebhookConfig) _then) = __$WebhookConfigCopyWithImpl;
@override @useResult
$Res call({
 String label, String url, bool enabled, double minMagnitude
});




}
/// @nodoc
class __$WebhookConfigCopyWithImpl<$Res>
    implements _$WebhookConfigCopyWith<$Res> {
  __$WebhookConfigCopyWithImpl(this._self, this._then);

  final _WebhookConfig _self;
  final $Res Function(_WebhookConfig) _then;

/// Create a copy of WebhookConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? label = null,Object? url = null,Object? enabled = null,Object? minMagnitude = null,}) {
  return _then(_WebhookConfig(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,minMagnitude: null == minMagnitude ? _self.minMagnitude : minMagnitude // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc
mixin _$DiscordSettings {

 List<WebhookConfig> get webhooks; DiscordUpdateMode get updateMode; DiscordImageTheme get imageTheme;
/// Create a copy of DiscordSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscordSettingsCopyWith<DiscordSettings> get copyWith => _$DiscordSettingsCopyWithImpl<DiscordSettings>(this as DiscordSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscordSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscordSettings&&const DeepCollectionEquality().equals(other.webhooks, _this.webhooks)&&(identical(other.updateMode, _this.updateMode) || other.updateMode == _this.updateMode)&&(identical(other.imageTheme, _this.imageTheme) || other.imageTheme == _this.imageTheme));
}


@override
int get hashCode {
  final _this = this as DiscordSettings;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.webhooks),_this.updateMode,_this.imageTheme);
}

@override
String toString() {
  final _this = this as DiscordSettings;
  return 'DiscordSettings(webhooks: ${_this.webhooks}, updateMode: ${_this.updateMode}, imageTheme: ${_this.imageTheme})';
}


}

/// @nodoc
abstract mixin class $DiscordSettingsCopyWith<$Res>  {
  factory $DiscordSettingsCopyWith(DiscordSettings value, $Res Function(DiscordSettings) _then) = _$DiscordSettingsCopyWithImpl;
@useResult
$Res call({
 List<WebhookConfig> webhooks, DiscordUpdateMode updateMode, DiscordImageTheme imageTheme
});




}
/// @nodoc
class _$DiscordSettingsCopyWithImpl<$Res>
    implements $DiscordSettingsCopyWith<$Res> {
  _$DiscordSettingsCopyWithImpl(this._self, this._then);

  final DiscordSettings _self;
  final $Res Function(DiscordSettings) _then;

/// Create a copy of DiscordSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? webhooks = null,Object? updateMode = null,Object? imageTheme = null,}) {
  return _then(DiscordSettings(
webhooks: null == webhooks ? _self.webhooks : webhooks // ignore: cast_nullable_to_non_nullable
as List<WebhookConfig>,updateMode: null == updateMode ? _self.updateMode : updateMode // ignore: cast_nullable_to_non_nullable
as DiscordUpdateMode,imageTheme: null == imageTheme ? _self.imageTheme : imageTheme // ignore: cast_nullable_to_non_nullable
as DiscordImageTheme,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscordSettings].
extension DiscordSettingsPatterns on DiscordSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscordSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscordSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscordSettings value)  $default,){
final _that = this;
switch (_that) {
case _DiscordSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscordSettings value)?  $default,){
final _that = this;
switch (_that) {
case _DiscordSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WebhookConfig> webhooks,  DiscordUpdateMode updateMode,  DiscordImageTheme imageTheme)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscordSettings() when $default != null:
return $default(_that.webhooks,_that.updateMode,_that.imageTheme);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WebhookConfig> webhooks,  DiscordUpdateMode updateMode,  DiscordImageTheme imageTheme)  $default,) {final _that = this;
switch (_that) {
case _DiscordSettings():
return $default(_that.webhooks,_that.updateMode,_that.imageTheme);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WebhookConfig> webhooks,  DiscordUpdateMode updateMode,  DiscordImageTheme imageTheme)?  $default,) {final _that = this;
switch (_that) {
case _DiscordSettings() when $default != null:
return $default(_that.webhooks,_that.updateMode,_that.imageTheme);case _:
  return null;

}
}

}

/// @nodoc


class _DiscordSettings extends DiscordSettings {
  const _DiscordSettings({this.webhooks = const <WebhookConfig>[], this.updateMode = DiscordUpdateMode.newMessage, this.imageTheme = DiscordImageTheme.dark}): super._();
  

@override@JsonKey() final  List<WebhookConfig> webhooks;
@override@JsonKey() final  DiscordUpdateMode updateMode;
@override@JsonKey() final  DiscordImageTheme imageTheme;

/// Create a copy of DiscordSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscordSettingsCopyWith<_DiscordSettings> get copyWith => __$DiscordSettingsCopyWithImpl<_DiscordSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscordSettings&&const DeepCollectionEquality().equals(other.webhooks, webhooks)&&(identical(other.updateMode, updateMode) || other.updateMode == updateMode)&&(identical(other.imageTheme, imageTheme) || other.imageTheme == imageTheme));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(webhooks),updateMode,imageTheme);
}

@override
String toString() {
    return 'DiscordSettings(webhooks: $webhooks, updateMode: $updateMode, imageTheme: $imageTheme)';
}


}

/// @nodoc
abstract mixin class _$DiscordSettingsCopyWith<$Res> implements $DiscordSettingsCopyWith<$Res> {
  factory _$DiscordSettingsCopyWith(_DiscordSettings value, $Res Function(_DiscordSettings) _then) = __$DiscordSettingsCopyWithImpl;
@override @useResult
$Res call({
 List<WebhookConfig> webhooks, DiscordUpdateMode updateMode, DiscordImageTheme imageTheme
});




}
/// @nodoc
class __$DiscordSettingsCopyWithImpl<$Res>
    implements _$DiscordSettingsCopyWith<$Res> {
  __$DiscordSettingsCopyWithImpl(this._self, this._then);

  final _DiscordSettings _self;
  final $Res Function(_DiscordSettings) _then;

/// Create a copy of DiscordSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? webhooks = null,Object? updateMode = null,Object? imageTheme = null,}) {
  return _then(_DiscordSettings(
webhooks: null == webhooks ? _self.webhooks : webhooks // ignore: cast_nullable_to_non_nullable
as List<WebhookConfig>,updateMode: null == updateMode ? _self.updateMode : updateMode // ignore: cast_nullable_to_non_nullable
as DiscordUpdateMode,imageTheme: null == imageTheme ? _self.imageTheme : imageTheme // ignore: cast_nullable_to_non_nullable
as DiscordImageTheme,
  ));
}


}

/// @nodoc
mixin _$DiscordLimits {

 int get maxWebhooks; (double, double,) get minMagnitude; int get maxLabelChars;
/// Create a copy of DiscordLimits
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscordLimitsCopyWith<DiscordLimits> get copyWith => _$DiscordLimitsCopyWithImpl<DiscordLimits>(this as DiscordLimits, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscordLimits;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscordLimits&&(identical(other.maxWebhooks, _this.maxWebhooks) || other.maxWebhooks == _this.maxWebhooks)&&(identical(other.minMagnitude, _this.minMagnitude) || other.minMagnitude == _this.minMagnitude)&&(identical(other.maxLabelChars, _this.maxLabelChars) || other.maxLabelChars == _this.maxLabelChars));
}


@override
int get hashCode {
  final _this = this as DiscordLimits;
  return Object.hash(runtimeType,_this.maxWebhooks,_this.minMagnitude,_this.maxLabelChars);
}

@override
String toString() {
  final _this = this as DiscordLimits;
  return 'DiscordLimits(maxWebhooks: ${_this.maxWebhooks}, minMagnitude: ${_this.minMagnitude}, maxLabelChars: ${_this.maxLabelChars})';
}


}

/// @nodoc
abstract mixin class $DiscordLimitsCopyWith<$Res>  {
  factory $DiscordLimitsCopyWith(DiscordLimits value, $Res Function(DiscordLimits) _then) = _$DiscordLimitsCopyWithImpl;
@useResult
$Res call({
 int maxWebhooks, (double, double,) minMagnitude, int maxLabelChars
});




}
/// @nodoc
class _$DiscordLimitsCopyWithImpl<$Res>
    implements $DiscordLimitsCopyWith<$Res> {
  _$DiscordLimitsCopyWithImpl(this._self, this._then);

  final DiscordLimits _self;
  final $Res Function(DiscordLimits) _then;

/// Create a copy of DiscordLimits
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxWebhooks = null,Object? minMagnitude = null,Object? maxLabelChars = null,}) {
  return _then(DiscordLimits(
maxWebhooks: null == maxWebhooks ? _self.maxWebhooks : maxWebhooks // ignore: cast_nullable_to_non_nullable
as int,minMagnitude: null == minMagnitude ? _self.minMagnitude : minMagnitude // ignore: cast_nullable_to_non_nullable
as (double, double,),maxLabelChars: null == maxLabelChars ? _self.maxLabelChars : maxLabelChars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscordLimits].
extension DiscordLimitsPatterns on DiscordLimits {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscordLimits value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscordLimits() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscordLimits value)  $default,){
final _that = this;
switch (_that) {
case _DiscordLimits():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscordLimits value)?  $default,){
final _that = this;
switch (_that) {
case _DiscordLimits() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int maxWebhooks,  (double, double,) minMagnitude,  int maxLabelChars)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscordLimits() when $default != null:
return $default(_that.maxWebhooks,_that.minMagnitude,_that.maxLabelChars);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int maxWebhooks,  (double, double,) minMagnitude,  int maxLabelChars)  $default,) {final _that = this;
switch (_that) {
case _DiscordLimits():
return $default(_that.maxWebhooks,_that.minMagnitude,_that.maxLabelChars);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int maxWebhooks,  (double, double,) minMagnitude,  int maxLabelChars)?  $default,) {final _that = this;
switch (_that) {
case _DiscordLimits() when $default != null:
return $default(_that.maxWebhooks,_that.minMagnitude,_that.maxLabelChars);case _:
  return null;

}
}

}

/// @nodoc


class _DiscordLimits implements DiscordLimits {
  const _DiscordLimits({this.maxWebhooks = 5, this.minMagnitude = const (-5, 10), this.maxLabelChars = 100});
  

@override@JsonKey() final  int maxWebhooks;
@override@JsonKey() final  (double, double,) minMagnitude;
@override@JsonKey() final  int maxLabelChars;

/// Create a copy of DiscordLimits
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscordLimitsCopyWith<_DiscordLimits> get copyWith => __$DiscordLimitsCopyWithImpl<_DiscordLimits>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscordLimits&&(identical(other.maxWebhooks, maxWebhooks) || other.maxWebhooks == maxWebhooks)&&(identical(other.minMagnitude, minMagnitude) || other.minMagnitude == minMagnitude)&&(identical(other.maxLabelChars, maxLabelChars) || other.maxLabelChars == maxLabelChars));
}


@override
int get hashCode {
    return Object.hash(runtimeType,maxWebhooks,minMagnitude,maxLabelChars);
}

@override
String toString() {
    return 'DiscordLimits(maxWebhooks: $maxWebhooks, minMagnitude: $minMagnitude, maxLabelChars: $maxLabelChars)';
}


}

/// @nodoc
abstract mixin class _$DiscordLimitsCopyWith<$Res> implements $DiscordLimitsCopyWith<$Res> {
  factory _$DiscordLimitsCopyWith(_DiscordLimits value, $Res Function(_DiscordLimits) _then) = __$DiscordLimitsCopyWithImpl;
@override @useResult
$Res call({
 int maxWebhooks, (double, double,) minMagnitude, int maxLabelChars
});




}
/// @nodoc
class __$DiscordLimitsCopyWithImpl<$Res>
    implements _$DiscordLimitsCopyWith<$Res> {
  __$DiscordLimitsCopyWithImpl(this._self, this._then);

  final _DiscordLimits _self;
  final $Res Function(_DiscordLimits) _then;

/// Create a copy of DiscordLimits
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxWebhooks = null,Object? minMagnitude = null,Object? maxLabelChars = null,}) {
  return _then(_DiscordLimits(
maxWebhooks: null == maxWebhooks ? _self.maxWebhooks : maxWebhooks // ignore: cast_nullable_to_non_nullable
as int,minMagnitude: null == minMagnitude ? _self.minMagnitude : minMagnitude // ignore: cast_nullable_to_non_nullable
as (double, double,),maxLabelChars: null == maxLabelChars ? _self.maxLabelChars : maxLabelChars // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DiscordIssue {

 DiscordRule get rule; int? get webhook;
/// Create a copy of DiscordIssue
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscordIssueCopyWith<DiscordIssue> get copyWith => _$DiscordIssueCopyWithImpl<DiscordIssue>(this as DiscordIssue, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DiscordIssue;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscordIssue&&(identical(other.rule, _this.rule) || other.rule == _this.rule)&&(identical(other.webhook, _this.webhook) || other.webhook == _this.webhook));
}


@override
int get hashCode {
  final _this = this as DiscordIssue;
  return Object.hash(runtimeType,_this.rule,_this.webhook);
}

@override
String toString() {
  final _this = this as DiscordIssue;
  return 'DiscordIssue(rule: ${_this.rule}, webhook: ${_this.webhook})';
}


}

/// @nodoc
abstract mixin class $DiscordIssueCopyWith<$Res>  {
  factory $DiscordIssueCopyWith(DiscordIssue value, $Res Function(DiscordIssue) _then) = _$DiscordIssueCopyWithImpl;
@useResult
$Res call({
 DiscordRule rule, int? webhook
});




}
/// @nodoc
class _$DiscordIssueCopyWithImpl<$Res>
    implements $DiscordIssueCopyWith<$Res> {
  _$DiscordIssueCopyWithImpl(this._self, this._then);

  final DiscordIssue _self;
  final $Res Function(DiscordIssue) _then;

/// Create a copy of DiscordIssue
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rule = null,Object? webhook = freezed,}) {
  return _then(DiscordIssue(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as DiscordRule,webhook: freezed == webhook ? _self.webhook : webhook // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscordIssue].
extension DiscordIssuePatterns on DiscordIssue {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscordIssue value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscordIssue() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscordIssue value)  $default,){
final _that = this;
switch (_that) {
case _DiscordIssue():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscordIssue value)?  $default,){
final _that = this;
switch (_that) {
case _DiscordIssue() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DiscordRule rule,  int? webhook)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscordIssue() when $default != null:
return $default(_that.rule,_that.webhook);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DiscordRule rule,  int? webhook)  $default,) {final _that = this;
switch (_that) {
case _DiscordIssue():
return $default(_that.rule,_that.webhook);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DiscordRule rule,  int? webhook)?  $default,) {final _that = this;
switch (_that) {
case _DiscordIssue() when $default != null:
return $default(_that.rule,_that.webhook);case _:
  return null;

}
}

}

/// @nodoc


class _DiscordIssue extends DiscordIssue {
  const _DiscordIssue(this.rule, {this.webhook}): super._();
  

@override final  DiscordRule rule;
@override final  int? webhook;

/// Create a copy of DiscordIssue
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscordIssueCopyWith<_DiscordIssue> get copyWith => __$DiscordIssueCopyWithImpl<_DiscordIssue>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscordIssue&&(identical(other.rule, rule) || other.rule == rule)&&(identical(other.webhook, webhook) || other.webhook == webhook));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rule,webhook);
}

@override
String toString() {
    return 'DiscordIssue(rule: $rule, webhook: $webhook)';
}


}

/// @nodoc
abstract mixin class _$DiscordIssueCopyWith<$Res> implements $DiscordIssueCopyWith<$Res> {
  factory _$DiscordIssueCopyWith(_DiscordIssue value, $Res Function(_DiscordIssue) _then) = __$DiscordIssueCopyWithImpl;
@override @useResult
$Res call({
 DiscordRule rule, int? webhook
});




}
/// @nodoc
class __$DiscordIssueCopyWithImpl<$Res>
    implements _$DiscordIssueCopyWith<$Res> {
  __$DiscordIssueCopyWithImpl(this._self, this._then);

  final _DiscordIssue _self;
  final $Res Function(_DiscordIssue) _then;

/// Create a copy of DiscordIssue
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rule = null,Object? webhook = freezed,}) {
  return _then(_DiscordIssue(
null == rule ? _self.rule : rule // ignore: cast_nullable_to_non_nullable
as DiscordRule,webhook: freezed == webhook ? _self.webhook : webhook // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
