// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'boot_cache.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BootCache {

 int get revision; LocaleSetting get locale; TimezoneSetting get timezone; ThemeSetting get theme; Density get density; JsonMap? get workspace;
/// Create a copy of BootCache
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BootCacheCopyWith<BootCache> get copyWith => _$BootCacheCopyWithImpl<BootCache>(this as BootCache, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BootCache;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BootCache&&(identical(other.revision, _this.revision) || other.revision == _this.revision)&&(identical(other.locale, _this.locale) || other.locale == _this.locale)&&(identical(other.timezone, _this.timezone) || other.timezone == _this.timezone)&&(identical(other.theme, _this.theme) || other.theme == _this.theme)&&(identical(other.density, _this.density) || other.density == _this.density)&&const DeepCollectionEquality().equals(other.workspace, _this.workspace));
}


@override
int get hashCode {
  final _this = this as BootCache;
  return Object.hash(runtimeType,_this.revision,_this.locale,_this.timezone,_this.theme,_this.density,const DeepCollectionEquality().hash(_this.workspace));
}

@override
String toString() {
  final _this = this as BootCache;
  return 'BootCache(revision: ${_this.revision}, locale: ${_this.locale}, timezone: ${_this.timezone}, theme: ${_this.theme}, density: ${_this.density}, workspace: ${_this.workspace})';
}


}

/// @nodoc
abstract mixin class $BootCacheCopyWith<$Res>  {
  factory $BootCacheCopyWith(BootCache value, $Res Function(BootCache) _then) = _$BootCacheCopyWithImpl;
@useResult
$Res call({
 int revision, LocaleSetting locale, TimezoneSetting timezone, ThemeSetting theme, Density density, JsonMap? workspace
});




}
/// @nodoc
class _$BootCacheCopyWithImpl<$Res>
    implements $BootCacheCopyWith<$Res> {
  _$BootCacheCopyWithImpl(this._self, this._then);

  final BootCache _self;
  final $Res Function(BootCache) _then;

/// Create a copy of BootCache
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? revision = null,Object? locale = null,Object? timezone = null,Object? theme = null,Object? density = null,Object? workspace = freezed,}) {
  return _then(BootCache(
revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as LocaleSetting,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as TimezoneSetting,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeSetting,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as Density,workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as JsonMap?,
  ));
}

}


/// Adds pattern-matching-related methods to [BootCache].
extension BootCachePatterns on BootCache {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BootCache value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BootCache() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BootCache value)  $default,){
final _that = this;
switch (_that) {
case _BootCache():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BootCache value)?  $default,){
final _that = this;
switch (_that) {
case _BootCache() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int revision,  LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme,  Density density,  JsonMap? workspace)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BootCache() when $default != null:
return $default(_that.revision,_that.locale,_that.timezone,_that.theme,_that.density,_that.workspace);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int revision,  LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme,  Density density,  JsonMap? workspace)  $default,) {final _that = this;
switch (_that) {
case _BootCache():
return $default(_that.revision,_that.locale,_that.timezone,_that.theme,_that.density,_that.workspace);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int revision,  LocaleSetting locale,  TimezoneSetting timezone,  ThemeSetting theme,  Density density,  JsonMap? workspace)?  $default,) {final _that = this;
switch (_that) {
case _BootCache() when $default != null:
return $default(_that.revision,_that.locale,_that.timezone,_that.theme,_that.density,_that.workspace);case _:
  return null;

}
}

}

/// @nodoc


class _BootCache extends BootCache {
  const _BootCache({this.revision = 0, this.locale = LocaleSetting.zhTw, this.timezone = TimezoneSetting.taipei, this.theme = ThemeSetting.dark, this.density = Density.compact, this.workspace}): super._();
  

@override@JsonKey() final  int revision;
@override@JsonKey() final  LocaleSetting locale;
@override@JsonKey() final  TimezoneSetting timezone;
@override@JsonKey() final  ThemeSetting theme;
@override@JsonKey() final  Density density;
@override final  JsonMap? workspace;

/// Create a copy of BootCache
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BootCacheCopyWith<_BootCache> get copyWith => __$BootCacheCopyWithImpl<_BootCache>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BootCache&&(identical(other.revision, revision) || other.revision == revision)&&(identical(other.locale, locale) || other.locale == locale)&&(identical(other.timezone, timezone) || other.timezone == timezone)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.density, density) || other.density == density)&&const DeepCollectionEquality().equals(other.workspace, workspace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,revision,locale,timezone,theme,density,const DeepCollectionEquality().hash(workspace));
}

@override
String toString() {
    return 'BootCache(revision: $revision, locale: $locale, timezone: $timezone, theme: $theme, density: $density, workspace: $workspace)';
}


}

/// @nodoc
abstract mixin class _$BootCacheCopyWith<$Res> implements $BootCacheCopyWith<$Res> {
  factory _$BootCacheCopyWith(_BootCache value, $Res Function(_BootCache) _then) = __$BootCacheCopyWithImpl;
@override @useResult
$Res call({
 int revision, LocaleSetting locale, TimezoneSetting timezone, ThemeSetting theme, Density density, JsonMap? workspace
});




}
/// @nodoc
class __$BootCacheCopyWithImpl<$Res>
    implements _$BootCacheCopyWith<$Res> {
  __$BootCacheCopyWithImpl(this._self, this._then);

  final _BootCache _self;
  final $Res Function(_BootCache) _then;

/// Create a copy of BootCache
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? revision = null,Object? locale = null,Object? timezone = null,Object? theme = null,Object? density = null,Object? workspace = freezed,}) {
  return _then(_BootCache(
revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,locale: null == locale ? _self.locale : locale // ignore: cast_nullable_to_non_nullable
as LocaleSetting,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as TimezoneSetting,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as ThemeSetting,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as Density,workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as JsonMap?,
  ));
}


}

// dart format on
