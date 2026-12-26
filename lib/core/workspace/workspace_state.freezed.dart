// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workspace_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$WaveRow {

 String get nslc; RowKind get kind;
/// Create a copy of WaveRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WaveRowCopyWith<WaveRow> get copyWith => _$WaveRowCopyWithImpl<WaveRow>(this as WaveRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as WaveRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WaveRow&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}


@override
int get hashCode {
  final _this = this as WaveRow;
  return Object.hash(runtimeType,_this.nslc,_this.kind);
}

@override
String toString() {
  final _this = this as WaveRow;
  return 'WaveRow(nslc: ${_this.nslc}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $WaveRowCopyWith<$Res>  {
  factory $WaveRowCopyWith(WaveRow value, $Res Function(WaveRow) _then) = _$WaveRowCopyWithImpl;
@useResult
$Res call({
 String nslc, RowKind kind
});




}
/// @nodoc
class _$WaveRowCopyWithImpl<$Res>
    implements $WaveRowCopyWith<$Res> {
  _$WaveRowCopyWithImpl(this._self, this._then);

  final WaveRow _self;
  final $Res Function(WaveRow) _then;

/// Create a copy of WaveRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nslc = null,Object? kind = null,}) {
  return _then(WaveRow(
null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,
  ));
}

}


/// Adds pattern-matching-related methods to [WaveRow].
extension WaveRowPatterns on WaveRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WaveRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WaveRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WaveRow value)  $default,){
final _that = this;
switch (_that) {
case _WaveRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WaveRow value)?  $default,){
final _that = this;
switch (_that) {
case _WaveRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String nslc,  RowKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WaveRow() when $default != null:
return $default(_that.nslc,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String nslc,  RowKind kind)  $default,) {final _that = this;
switch (_that) {
case _WaveRow():
return $default(_that.nslc,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String nslc,  RowKind kind)?  $default,) {final _that = this;
switch (_that) {
case _WaveRow() when $default != null:
return $default(_that.nslc,_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _WaveRow implements WaveRow {
  const _WaveRow(this.nslc, [this.kind = RowKind.wave]);
  

@override final  String nslc;
@override@JsonKey() final  RowKind kind;

/// Create a copy of WaveRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WaveRowCopyWith<_WaveRow> get copyWith => __$WaveRowCopyWithImpl<_WaveRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WaveRow&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nslc,kind);
}

@override
String toString() {
    return 'WaveRow(nslc: $nslc, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$WaveRowCopyWith<$Res> implements $WaveRowCopyWith<$Res> {
  factory _$WaveRowCopyWith(_WaveRow value, $Res Function(_WaveRow) _then) = __$WaveRowCopyWithImpl;
@override @useResult
$Res call({
 String nslc, RowKind kind
});




}
/// @nodoc
class __$WaveRowCopyWithImpl<$Res>
    implements _$WaveRowCopyWith<$Res> {
  __$WaveRowCopyWithImpl(this._self, this._then);

  final _WaveRow _self;
  final $Res Function(_WaveRow) _then;

/// Create a copy of WaveRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nslc = null,Object? kind = null,}) {
  return _then(_WaveRow(
null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,
  ));
}


}

/// @nodoc
mixin _$LeftState {

 LeftTab get tab; bool get collapsed;
/// Create a copy of LeftState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeftStateCopyWith<LeftState> get copyWith => _$LeftStateCopyWithImpl<LeftState>(this as LeftState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LeftState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LeftState&&(identical(other.tab, _this.tab) || other.tab == _this.tab)&&(identical(other.collapsed, _this.collapsed) || other.collapsed == _this.collapsed));
}


@override
int get hashCode {
  final _this = this as LeftState;
  return Object.hash(runtimeType,_this.tab,_this.collapsed);
}

@override
String toString() {
  final _this = this as LeftState;
  return 'LeftState(tab: ${_this.tab}, collapsed: ${_this.collapsed})';
}


}

/// @nodoc
abstract mixin class $LeftStateCopyWith<$Res>  {
  factory $LeftStateCopyWith(LeftState value, $Res Function(LeftState) _then) = _$LeftStateCopyWithImpl;
@useResult
$Res call({
 LeftTab tab, bool collapsed
});




}
/// @nodoc
class _$LeftStateCopyWithImpl<$Res>
    implements $LeftStateCopyWith<$Res> {
  _$LeftStateCopyWithImpl(this._self, this._then);

  final LeftState _self;
  final $Res Function(LeftState) _then;

/// Create a copy of LeftState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tab = null,Object? collapsed = null,}) {
  return _then(LeftState(
tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as LeftTab,collapsed: null == collapsed ? _self.collapsed : collapsed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [LeftState].
extension LeftStatePatterns on LeftState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LeftState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LeftState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LeftState value)  $default,){
final _that = this;
switch (_that) {
case _LeftState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LeftState value)?  $default,){
final _that = this;
switch (_that) {
case _LeftState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LeftTab tab,  bool collapsed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LeftState() when $default != null:
return $default(_that.tab,_that.collapsed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LeftTab tab,  bool collapsed)  $default,) {final _that = this;
switch (_that) {
case _LeftState():
return $default(_that.tab,_that.collapsed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LeftTab tab,  bool collapsed)?  $default,) {final _that = this;
switch (_that) {
case _LeftState() when $default != null:
return $default(_that.tab,_that.collapsed);case _:
  return null;

}
}

}

/// @nodoc


class _LeftState implements LeftState {
  const _LeftState({required this.tab, required this.collapsed});
  

@override final  LeftTab tab;
@override final  bool collapsed;

/// Create a copy of LeftState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeftStateCopyWith<_LeftState> get copyWith => __$LeftStateCopyWithImpl<_LeftState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LeftState&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.collapsed, collapsed) || other.collapsed == collapsed));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tab,collapsed);
}

@override
String toString() {
    return 'LeftState(tab: $tab, collapsed: $collapsed)';
}


}

/// @nodoc
abstract mixin class _$LeftStateCopyWith<$Res> implements $LeftStateCopyWith<$Res> {
  factory _$LeftStateCopyWith(_LeftState value, $Res Function(_LeftState) _then) = __$LeftStateCopyWithImpl;
@override @useResult
$Res call({
 LeftTab tab, bool collapsed
});




}
/// @nodoc
class __$LeftStateCopyWithImpl<$Res>
    implements _$LeftStateCopyWith<$Res> {
  __$LeftStateCopyWithImpl(this._self, this._then);

  final _LeftState _self;
  final $Res Function(_LeftState) _then;

/// Create a copy of LeftState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tab = null,Object? collapsed = null,}) {
  return _then(_LeftState(
tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as LeftTab,collapsed: null == collapsed ? _self.collapsed : collapsed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$EventPanelState {

 RightTab get tab; bool get collapsed; Set<EventSection> get open;
/// Create a copy of EventPanelState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventPanelStateCopyWith<EventPanelState> get copyWith => _$EventPanelStateCopyWithImpl<EventPanelState>(this as EventPanelState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EventPanelState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventPanelState&&(identical(other.tab, _this.tab) || other.tab == _this.tab)&&(identical(other.collapsed, _this.collapsed) || other.collapsed == _this.collapsed)&&const DeepCollectionEquality().equals(other.open, _this.open));
}


@override
int get hashCode {
  final _this = this as EventPanelState;
  return Object.hash(runtimeType,_this.tab,_this.collapsed,const DeepCollectionEquality().hash(_this.open));
}

@override
String toString() {
  final _this = this as EventPanelState;
  return 'EventPanelState(tab: ${_this.tab}, collapsed: ${_this.collapsed}, open: ${_this.open})';
}


}

/// @nodoc
abstract mixin class $EventPanelStateCopyWith<$Res>  {
  factory $EventPanelStateCopyWith(EventPanelState value, $Res Function(EventPanelState) _then) = _$EventPanelStateCopyWithImpl;
@useResult
$Res call({
 RightTab tab, bool collapsed, Set<EventSection> open
});




}
/// @nodoc
class _$EventPanelStateCopyWithImpl<$Res>
    implements $EventPanelStateCopyWith<$Res> {
  _$EventPanelStateCopyWithImpl(this._self, this._then);

  final EventPanelState _self;
  final $Res Function(EventPanelState) _then;

/// Create a copy of EventPanelState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tab = null,Object? collapsed = null,Object? open = null,}) {
  return _then(EventPanelState(
tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as RightTab,collapsed: null == collapsed ? _self.collapsed : collapsed // ignore: cast_nullable_to_non_nullable
as bool,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as Set<EventSection>,
  ));
}

}


/// Adds pattern-matching-related methods to [EventPanelState].
extension EventPanelStatePatterns on EventPanelState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventPanelState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventPanelState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventPanelState value)  $default,){
final _that = this;
switch (_that) {
case _EventPanelState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventPanelState value)?  $default,){
final _that = this;
switch (_that) {
case _EventPanelState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( RightTab tab,  bool collapsed,  Set<EventSection> open)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventPanelState() when $default != null:
return $default(_that.tab,_that.collapsed,_that.open);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( RightTab tab,  bool collapsed,  Set<EventSection> open)  $default,) {final _that = this;
switch (_that) {
case _EventPanelState():
return $default(_that.tab,_that.collapsed,_that.open);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( RightTab tab,  bool collapsed,  Set<EventSection> open)?  $default,) {final _that = this;
switch (_that) {
case _EventPanelState() when $default != null:
return $default(_that.tab,_that.collapsed,_that.open);case _:
  return null;

}
}

}

/// @nodoc


class _EventPanelState implements EventPanelState {
  const _EventPanelState({required this.tab, required this.collapsed, required this.open});
  

@override final  RightTab tab;
@override final  bool collapsed;
@override final  Set<EventSection> open;

/// Create a copy of EventPanelState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventPanelStateCopyWith<_EventPanelState> get copyWith => __$EventPanelStateCopyWithImpl<_EventPanelState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventPanelState&&(identical(other.tab, tab) || other.tab == tab)&&(identical(other.collapsed, collapsed) || other.collapsed == collapsed)&&const DeepCollectionEquality().equals(other.open, open));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tab,collapsed,const DeepCollectionEquality().hash(open));
}

@override
String toString() {
    return 'EventPanelState(tab: $tab, collapsed: $collapsed, open: $open)';
}


}

/// @nodoc
abstract mixin class _$EventPanelStateCopyWith<$Res> implements $EventPanelStateCopyWith<$Res> {
  factory _$EventPanelStateCopyWith(_EventPanelState value, $Res Function(_EventPanelState) _then) = __$EventPanelStateCopyWithImpl;
@override @useResult
$Res call({
 RightTab tab, bool collapsed, Set<EventSection> open
});




}
/// @nodoc
class __$EventPanelStateCopyWithImpl<$Res>
    implements _$EventPanelStateCopyWith<$Res> {
  __$EventPanelStateCopyWithImpl(this._self, this._then);

  final _EventPanelState _self;
  final $Res Function(_EventPanelState) _then;

/// Create a copy of EventPanelState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tab = null,Object? collapsed = null,Object? open = null,}) {
  return _then(_EventPanelState(
tab: null == tab ? _self.tab : tab // ignore: cast_nullable_to_non_nullable
as RightTab,collapsed: null == collapsed ? _self.collapsed : collapsed // ignore: cast_nullable_to_non_nullable
as bool,open: null == open ? _self.open : open // ignore: cast_nullable_to_non_nullable
as Set<EventSection>,
  ));
}


}

/// @nodoc
mixin _$MapLegendState {

 bool get locate; bool get intensity;
/// Create a copy of MapLegendState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapLegendStateCopyWith<MapLegendState> get copyWith => _$MapLegendStateCopyWithImpl<MapLegendState>(this as MapLegendState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MapLegendState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapLegendState&&(identical(other.locate, _this.locate) || other.locate == _this.locate)&&(identical(other.intensity, _this.intensity) || other.intensity == _this.intensity));
}


@override
int get hashCode {
  final _this = this as MapLegendState;
  return Object.hash(runtimeType,_this.locate,_this.intensity);
}

@override
String toString() {
  final _this = this as MapLegendState;
  return 'MapLegendState(locate: ${_this.locate}, intensity: ${_this.intensity})';
}


}

/// @nodoc
abstract mixin class $MapLegendStateCopyWith<$Res>  {
  factory $MapLegendStateCopyWith(MapLegendState value, $Res Function(MapLegendState) _then) = _$MapLegendStateCopyWithImpl;
@useResult
$Res call({
 bool locate, bool intensity
});




}
/// @nodoc
class _$MapLegendStateCopyWithImpl<$Res>
    implements $MapLegendStateCopyWith<$Res> {
  _$MapLegendStateCopyWithImpl(this._self, this._then);

  final MapLegendState _self;
  final $Res Function(MapLegendState) _then;

/// Create a copy of MapLegendState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? locate = null,Object? intensity = null,}) {
  return _then(MapLegendState(
locate: null == locate ? _self.locate : locate // ignore: cast_nullable_to_non_nullable
as bool,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [MapLegendState].
extension MapLegendStatePatterns on MapLegendState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MapLegendState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MapLegendState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MapLegendState value)  $default,){
final _that = this;
switch (_that) {
case _MapLegendState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MapLegendState value)?  $default,){
final _that = this;
switch (_that) {
case _MapLegendState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool locate,  bool intensity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MapLegendState() when $default != null:
return $default(_that.locate,_that.intensity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool locate,  bool intensity)  $default,) {final _that = this;
switch (_that) {
case _MapLegendState():
return $default(_that.locate,_that.intensity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool locate,  bool intensity)?  $default,) {final _that = this;
switch (_that) {
case _MapLegendState() when $default != null:
return $default(_that.locate,_that.intensity);case _:
  return null;

}
}

}

/// @nodoc


class _MapLegendState implements MapLegendState {
  const _MapLegendState({this.locate = false, this.intensity = false});
  

@override@JsonKey() final  bool locate;
@override@JsonKey() final  bool intensity;

/// Create a copy of MapLegendState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MapLegendStateCopyWith<_MapLegendState> get copyWith => __$MapLegendStateCopyWithImpl<_MapLegendState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MapLegendState&&(identical(other.locate, locate) || other.locate == locate)&&(identical(other.intensity, intensity) || other.intensity == intensity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,locate,intensity);
}

@override
String toString() {
    return 'MapLegendState(locate: $locate, intensity: $intensity)';
}


}

/// @nodoc
abstract mixin class _$MapLegendStateCopyWith<$Res> implements $MapLegendStateCopyWith<$Res> {
  factory _$MapLegendStateCopyWith(_MapLegendState value, $Res Function(_MapLegendState) _then) = __$MapLegendStateCopyWithImpl;
@override @useResult
$Res call({
 bool locate, bool intensity
});




}
/// @nodoc
class __$MapLegendStateCopyWithImpl<$Res>
    implements _$MapLegendStateCopyWith<$Res> {
  __$MapLegendStateCopyWithImpl(this._self, this._then);

  final _MapLegendState _self;
  final $Res Function(_MapLegendState) _then;

/// Create a copy of MapLegendState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? locate = null,Object? intensity = null,}) {
  return _then(_MapLegendState(
locate: null == locate ? _self.locate : locate // ignore: cast_nullable_to_non_nullable
as bool,intensity: null == intensity ? _self.intensity : intensity // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$HeliState {

 String? get nslc; bool get follow; int get lineS; int get spanH; double? get end; WaveFilter get filter; RowKind get kind;
/// Create a copy of HeliState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HeliStateCopyWith<HeliState> get copyWith => _$HeliStateCopyWithImpl<HeliState>(this as HeliState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HeliState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HeliState&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc)&&(identical(other.follow, _this.follow) || other.follow == _this.follow)&&(identical(other.lineS, _this.lineS) || other.lineS == _this.lineS)&&(identical(other.spanH, _this.spanH) || other.spanH == _this.spanH)&&(identical(other.end, _this.end) || other.end == _this.end)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}


@override
int get hashCode {
  final _this = this as HeliState;
  return Object.hash(runtimeType,_this.nslc,_this.follow,_this.lineS,_this.spanH,_this.end,_this.filter,_this.kind);
}

@override
String toString() {
  final _this = this as HeliState;
  return 'HeliState(nslc: ${_this.nslc}, follow: ${_this.follow}, lineS: ${_this.lineS}, spanH: ${_this.spanH}, end: ${_this.end}, filter: ${_this.filter}, kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $HeliStateCopyWith<$Res>  {
  factory $HeliStateCopyWith(HeliState value, $Res Function(HeliState) _then) = _$HeliStateCopyWithImpl;
@useResult
$Res call({
 String? nslc, bool follow, int lineS, int spanH, double? end, WaveFilter filter, RowKind kind
});


$WaveFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$HeliStateCopyWithImpl<$Res>
    implements $HeliStateCopyWith<$Res> {
  _$HeliStateCopyWithImpl(this._self, this._then);

  final HeliState _self;
  final $Res Function(HeliState) _then;

/// Create a copy of HeliState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nslc = freezed,Object? follow = null,Object? lineS = null,Object? spanH = null,Object? end = freezed,Object? filter = null,Object? kind = null,}) {
  return _then(HeliState(
nslc: freezed == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String?,follow: null == follow ? _self.follow : follow // ignore: cast_nullable_to_non_nullable
as bool,lineS: null == lineS ? _self.lineS : lineS // ignore: cast_nullable_to_non_nullable
as int,spanH: null == spanH ? _self.spanH : spanH // ignore: cast_nullable_to_non_nullable
as int,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WaveFilter,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,
  ));
}
/// Create a copy of HeliState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get filter {
  
  return $WaveFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [HeliState].
extension HeliStatePatterns on HeliState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HeliState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HeliState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HeliState value)  $default,){
final _that = this;
switch (_that) {
case _HeliState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HeliState value)?  $default,){
final _that = this;
switch (_that) {
case _HeliState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? nslc,  bool follow,  int lineS,  int spanH,  double? end,  WaveFilter filter,  RowKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HeliState() when $default != null:
return $default(_that.nslc,_that.follow,_that.lineS,_that.spanH,_that.end,_that.filter,_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? nslc,  bool follow,  int lineS,  int spanH,  double? end,  WaveFilter filter,  RowKind kind)  $default,) {final _that = this;
switch (_that) {
case _HeliState():
return $default(_that.nslc,_that.follow,_that.lineS,_that.spanH,_that.end,_that.filter,_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? nslc,  bool follow,  int lineS,  int spanH,  double? end,  WaveFilter filter,  RowKind kind)?  $default,) {final _that = this;
switch (_that) {
case _HeliState() when $default != null:
return $default(_that.nslc,_that.follow,_that.lineS,_that.spanH,_that.end,_that.filter,_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _HeliState implements HeliState {
  const _HeliState({this.nslc, this.follow = true, this.lineS = 900, this.spanH = 12, this.end, this.filter = const NoFilter(), this.kind = RowKind.wave});
  

@override final  String? nslc;
@override@JsonKey() final  bool follow;
@override@JsonKey() final  int lineS;
@override@JsonKey() final  int spanH;
@override final  double? end;
@override@JsonKey() final  WaveFilter filter;
@override@JsonKey() final  RowKind kind;

/// Create a copy of HeliState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HeliStateCopyWith<_HeliState> get copyWith => __$HeliStateCopyWithImpl<_HeliState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HeliState&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.follow, follow) || other.follow == follow)&&(identical(other.lineS, lineS) || other.lineS == lineS)&&(identical(other.spanH, spanH) || other.spanH == spanH)&&(identical(other.end, end) || other.end == end)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nslc,follow,lineS,spanH,end,filter,kind);
}

@override
String toString() {
    return 'HeliState(nslc: $nslc, follow: $follow, lineS: $lineS, spanH: $spanH, end: $end, filter: $filter, kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$HeliStateCopyWith<$Res> implements $HeliStateCopyWith<$Res> {
  factory _$HeliStateCopyWith(_HeliState value, $Res Function(_HeliState) _then) = __$HeliStateCopyWithImpl;
@override @useResult
$Res call({
 String? nslc, bool follow, int lineS, int spanH, double? end, WaveFilter filter, RowKind kind
});


@override $WaveFilterCopyWith<$Res> get filter;

}
/// @nodoc
class __$HeliStateCopyWithImpl<$Res>
    implements _$HeliStateCopyWith<$Res> {
  __$HeliStateCopyWithImpl(this._self, this._then);

  final _HeliState _self;
  final $Res Function(_HeliState) _then;

/// Create a copy of HeliState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? nslc = freezed,Object? follow = null,Object? lineS = null,Object? spanH = null,Object? end = freezed,Object? filter = null,Object? kind = null,}) {
  return _then(_HeliState(
nslc: freezed == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String?,follow: null == follow ? _self.follow : follow // ignore: cast_nullable_to_non_nullable
as bool,lineS: null == lineS ? _self.lineS : lineS // ignore: cast_nullable_to_non_nullable
as int,spanH: null == spanH ? _self.spanH : spanH // ignore: cast_nullable_to_non_nullable
as int,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as double?,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WaveFilter,kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as RowKind,
  ));
}

/// Create a copy of HeliState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get filter {
  
  return $WaveFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc
mixin _$Cursor {

 double get t; String? get nslc;
/// Create a copy of Cursor
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CursorCopyWith<Cursor> get copyWith => _$CursorCopyWithImpl<Cursor>(this as Cursor, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Cursor;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cursor&&(identical(other.t, _this.t) || other.t == _this.t)&&(identical(other.nslc, _this.nslc) || other.nslc == _this.nslc));
}


@override
int get hashCode {
  final _this = this as Cursor;
  return Object.hash(runtimeType,_this.t,_this.nslc);
}

@override
String toString() {
  final _this = this as Cursor;
  return 'Cursor(t: ${_this.t}, nslc: ${_this.nslc})';
}


}

/// @nodoc
abstract mixin class $CursorCopyWith<$Res>  {
  factory $CursorCopyWith(Cursor value, $Res Function(Cursor) _then) = _$CursorCopyWithImpl;
@useResult
$Res call({
 double t, String? nslc
});




}
/// @nodoc
class _$CursorCopyWithImpl<$Res>
    implements $CursorCopyWith<$Res> {
  _$CursorCopyWithImpl(this._self, this._then);

  final Cursor _self;
  final $Res Function(Cursor) _then;

/// Create a copy of Cursor
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? t = null,Object? nslc = freezed,}) {
  return _then(Cursor(
t: null == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as double,nslc: freezed == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Cursor].
extension CursorPatterns on Cursor {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Cursor value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Cursor() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Cursor value)  $default,){
final _that = this;
switch (_that) {
case _Cursor():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Cursor value)?  $default,){
final _that = this;
switch (_that) {
case _Cursor() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double t,  String? nslc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cursor() when $default != null:
return $default(_that.t,_that.nslc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double t,  String? nslc)  $default,) {final _that = this;
switch (_that) {
case _Cursor():
return $default(_that.t,_that.nslc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double t,  String? nslc)?  $default,) {final _that = this;
switch (_that) {
case _Cursor() when $default != null:
return $default(_that.t,_that.nslc);case _:
  return null;

}
}

}

/// @nodoc


class _Cursor implements Cursor {
  const _Cursor({required this.t, this.nslc});
  

@override final  double t;
@override final  String? nslc;

/// Create a copy of Cursor
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CursorCopyWith<_Cursor> get copyWith => __$CursorCopyWithImpl<_Cursor>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cursor&&(identical(other.t, t) || other.t == t)&&(identical(other.nslc, nslc) || other.nslc == nslc));
}


@override
int get hashCode {
    return Object.hash(runtimeType,t,nslc);
}

@override
String toString() {
    return 'Cursor(t: $t, nslc: $nslc)';
}


}

/// @nodoc
abstract mixin class _$CursorCopyWith<$Res> implements $CursorCopyWith<$Res> {
  factory _$CursorCopyWith(_Cursor value, $Res Function(_Cursor) _then) = __$CursorCopyWithImpl;
@override @useResult
$Res call({
 double t, String? nslc
});




}
/// @nodoc
class __$CursorCopyWithImpl<$Res>
    implements _$CursorCopyWith<$Res> {
  __$CursorCopyWithImpl(this._self, this._then);

  final _Cursor _self;
  final $Res Function(_Cursor) _then;

/// Create a copy of Cursor
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? t = null,Object? nslc = freezed,}) {
  return _then(_Cursor(
t: null == t ? _self.t : t // ignore: cast_nullable_to_non_nullable
as double,nslc: freezed == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ConfirmAction {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmAction);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConfirmAction()';
}


}

/// @nodoc
class $ConfirmActionCopyWith<$Res>  {
$ConfirmActionCopyWith(ConfirmAction _, $Res Function(ConfirmAction) __);
}


/// Adds pattern-matching-related methods to [ConfirmAction].
extension ConfirmActionPatterns on ConfirmAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RemoveEvent value)?  removeEvent,TResult Function( ClearWorkspace value)?  clearWorkspace,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RemoveEvent() when removeEvent != null:
return removeEvent(_that);case ClearWorkspace() when clearWorkspace != null:
return clearWorkspace(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RemoveEvent value)  removeEvent,required TResult Function( ClearWorkspace value)  clearWorkspace,}){
final _that = this;
switch (_that) {
case RemoveEvent():
return removeEvent(_that);case ClearWorkspace():
return clearWorkspace(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RemoveEvent value)?  removeEvent,TResult? Function( ClearWorkspace value)?  clearWorkspace,}){
final _that = this;
switch (_that) {
case RemoveEvent() when removeEvent != null:
return removeEvent(_that);case ClearWorkspace() when clearWorkspace != null:
return clearWorkspace(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String id,  bool keepPicks)?  removeEvent,TResult Function()?  clearWorkspace,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RemoveEvent() when removeEvent != null:
return removeEvent(_that.id,_that.keepPicks);case ClearWorkspace() when clearWorkspace != null:
return clearWorkspace();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String id,  bool keepPicks)  removeEvent,required TResult Function()  clearWorkspace,}) {final _that = this;
switch (_that) {
case RemoveEvent():
return removeEvent(_that.id,_that.keepPicks);case ClearWorkspace():
return clearWorkspace();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String id,  bool keepPicks)?  removeEvent,TResult? Function()?  clearWorkspace,}) {final _that = this;
switch (_that) {
case RemoveEvent() when removeEvent != null:
return removeEvent(_that.id,_that.keepPicks);case ClearWorkspace() when clearWorkspace != null:
return clearWorkspace();case _:
  return null;

}
}

}

/// @nodoc


class RemoveEvent extends ConfirmAction {
  const RemoveEvent({required this.id, required this.keepPicks}): super._();
  

 final  String id;
 final  bool keepPicks;

/// Create a copy of ConfirmAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveEventCopyWith<RemoveEvent> get copyWith => _$RemoveEventCopyWithImpl<RemoveEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.keepPicks, keepPicks) || other.keepPicks == keepPicks));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,keepPicks);
}

@override
String toString() {
    return 'ConfirmAction.removeEvent(id: $id, keepPicks: $keepPicks)';
}


}

/// @nodoc
abstract mixin class $RemoveEventCopyWith<$Res> implements $ConfirmActionCopyWith<$Res> {
  factory $RemoveEventCopyWith(RemoveEvent value, $Res Function(RemoveEvent) _then) = _$RemoveEventCopyWithImpl;
@useResult
$Res call({
 String id, bool keepPicks
});




}
/// @nodoc
class _$RemoveEventCopyWithImpl<$Res>
    implements $RemoveEventCopyWith<$Res> {
  _$RemoveEventCopyWithImpl(this._self, this._then);

  final RemoveEvent _self;
  final $Res Function(RemoveEvent) _then;

/// Create a copy of ConfirmAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? keepPicks = null,}) {
  return _then(RemoveEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,keepPicks: null == keepPicks ? _self.keepPicks : keepPicks // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ClearWorkspace extends ConfirmAction {
  const ClearWorkspace(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearWorkspace);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ConfirmAction.clearWorkspace()';
}


}




/// @nodoc
mixin _$OpenAction {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenAction);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenAction()';
}


}

/// @nodoc
class $OpenActionCopyWith<$Res>  {
$OpenActionCopyWith(OpenAction _, $Res Function(OpenAction) __);
}


/// Adds pattern-matching-related methods to [OpenAction].
extension OpenActionPatterns on OpenAction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NewEvent value)?  newEvent,TResult Function( OpenCatalogEvent value)?  catalogEvent,TResult Function( OpenSavedEvent value)?  savedEvent,TResult Function( OpenAutoEvent value)?  autoEvent,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NewEvent() when newEvent != null:
return newEvent(_that);case OpenCatalogEvent() when catalogEvent != null:
return catalogEvent(_that);case OpenSavedEvent() when savedEvent != null:
return savedEvent(_that);case OpenAutoEvent() when autoEvent != null:
return autoEvent(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NewEvent value)  newEvent,required TResult Function( OpenCatalogEvent value)  catalogEvent,required TResult Function( OpenSavedEvent value)  savedEvent,required TResult Function( OpenAutoEvent value)  autoEvent,}){
final _that = this;
switch (_that) {
case NewEvent():
return newEvent(_that);case OpenCatalogEvent():
return catalogEvent(_that);case OpenSavedEvent():
return savedEvent(_that);case OpenAutoEvent():
return autoEvent(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NewEvent value)?  newEvent,TResult? Function( OpenCatalogEvent value)?  catalogEvent,TResult? Function( OpenSavedEvent value)?  savedEvent,TResult? Function( OpenAutoEvent value)?  autoEvent,}){
final _that = this;
switch (_that) {
case NewEvent() when newEvent != null:
return newEvent(_that);case OpenCatalogEvent() when catalogEvent != null:
return catalogEvent(_that);case OpenSavedEvent() when savedEvent != null:
return savedEvent(_that);case OpenAutoEvent() when autoEvent != null:
return autoEvent(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  newEvent,TResult Function( String id)?  catalogEvent,TResult Function( String path)?  savedEvent,TResult Function( String id)?  autoEvent,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NewEvent() when newEvent != null:
return newEvent();case OpenCatalogEvent() when catalogEvent != null:
return catalogEvent(_that.id);case OpenSavedEvent() when savedEvent != null:
return savedEvent(_that.path);case OpenAutoEvent() when autoEvent != null:
return autoEvent(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  newEvent,required TResult Function( String id)  catalogEvent,required TResult Function( String path)  savedEvent,required TResult Function( String id)  autoEvent,}) {final _that = this;
switch (_that) {
case NewEvent():
return newEvent();case OpenCatalogEvent():
return catalogEvent(_that.id);case OpenSavedEvent():
return savedEvent(_that.path);case OpenAutoEvent():
return autoEvent(_that.id);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  newEvent,TResult? Function( String id)?  catalogEvent,TResult? Function( String path)?  savedEvent,TResult? Function( String id)?  autoEvent,}) {final _that = this;
switch (_that) {
case NewEvent() when newEvent != null:
return newEvent();case OpenCatalogEvent() when catalogEvent != null:
return catalogEvent(_that.id);case OpenSavedEvent() when savedEvent != null:
return savedEvent(_that.path);case OpenAutoEvent() when autoEvent != null:
return autoEvent(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class NewEvent extends OpenAction {
  const NewEvent(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NewEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'OpenAction.newEvent()';
}


}




/// @nodoc


class OpenCatalogEvent extends OpenAction {
  const OpenCatalogEvent(this.id): super._();
  

 final  String id;

/// Create a copy of OpenAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenCatalogEventCopyWith<OpenCatalogEvent> get copyWith => _$OpenCatalogEventCopyWithImpl<OpenCatalogEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenCatalogEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'OpenAction.catalogEvent(id: $id)';
}


}

/// @nodoc
abstract mixin class $OpenCatalogEventCopyWith<$Res> implements $OpenActionCopyWith<$Res> {
  factory $OpenCatalogEventCopyWith(OpenCatalogEvent value, $Res Function(OpenCatalogEvent) _then) = _$OpenCatalogEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$OpenCatalogEventCopyWithImpl<$Res>
    implements $OpenCatalogEventCopyWith<$Res> {
  _$OpenCatalogEventCopyWithImpl(this._self, this._then);

  final OpenCatalogEvent _self;
  final $Res Function(OpenCatalogEvent) _then;

/// Create a copy of OpenAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(OpenCatalogEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OpenSavedEvent extends OpenAction {
  const OpenSavedEvent(this.path): super._();
  

 final  String path;

/// Create a copy of OpenAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenSavedEventCopyWith<OpenSavedEvent> get copyWith => _$OpenSavedEventCopyWithImpl<OpenSavedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenSavedEvent&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode {
    return Object.hash(runtimeType,path);
}

@override
String toString() {
    return 'OpenAction.savedEvent(path: $path)';
}


}

/// @nodoc
abstract mixin class $OpenSavedEventCopyWith<$Res> implements $OpenActionCopyWith<$Res> {
  factory $OpenSavedEventCopyWith(OpenSavedEvent value, $Res Function(OpenSavedEvent) _then) = _$OpenSavedEventCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$OpenSavedEventCopyWithImpl<$Res>
    implements $OpenSavedEventCopyWith<$Res> {
  _$OpenSavedEventCopyWithImpl(this._self, this._then);

  final OpenSavedEvent _self;
  final $Res Function(OpenSavedEvent) _then;

/// Create a copy of OpenAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(OpenSavedEvent(
null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OpenAutoEvent extends OpenAction {
  const OpenAutoEvent(this.id): super._();
  

 final  String id;

/// Create a copy of OpenAction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenAutoEventCopyWith<OpenAutoEvent> get copyWith => _$OpenAutoEventCopyWithImpl<OpenAutoEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenAutoEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'OpenAction.autoEvent(id: $id)';
}


}

/// @nodoc
abstract mixin class $OpenAutoEventCopyWith<$Res> implements $OpenActionCopyWith<$Res> {
  factory $OpenAutoEventCopyWith(OpenAutoEvent value, $Res Function(OpenAutoEvent) _then) = _$OpenAutoEventCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$OpenAutoEventCopyWithImpl<$Res>
    implements $OpenAutoEventCopyWith<$Res> {
  _$OpenAutoEventCopyWithImpl(this._self, this._then);

  final OpenAutoEvent _self;
  final $Res Function(OpenAutoEvent) _then;

/// Create a copy of OpenAction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(OpenAutoEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$WorkspaceModal {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WorkspaceModal);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WorkspaceModal()';
}


}

/// @nodoc
class $WorkspaceModalCopyWith<$Res>  {
$WorkspaceModalCopyWith(WorkspaceModal _, $Res Function(WorkspaceModal) __);
}


/// Adds pattern-matching-related methods to [WorkspaceModal].
extension WorkspaceModalPatterns on WorkspaceModal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ConfirmModal value)?  confirm,TResult Function( ConfirmAutopickModal value)?  confirmAutopick,TResult Function( DeleteAutoModal value)?  deleteAuto,TResult Function( ShareReportModal value)?  shareReport,TResult Function( ShareIntensityModal value)?  shareIntensity,TResult Function( ChannelDetailsModal value)?  channelDetails,TResult Function( ResponseImportModal value)?  responseImport,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ConfirmModal() when confirm != null:
return confirm(_that);case ConfirmAutopickModal() when confirmAutopick != null:
return confirmAutopick(_that);case DeleteAutoModal() when deleteAuto != null:
return deleteAuto(_that);case ShareReportModal() when shareReport != null:
return shareReport(_that);case ShareIntensityModal() when shareIntensity != null:
return shareIntensity(_that);case ChannelDetailsModal() when channelDetails != null:
return channelDetails(_that);case ResponseImportModal() when responseImport != null:
return responseImport(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ConfirmModal value)  confirm,required TResult Function( ConfirmAutopickModal value)  confirmAutopick,required TResult Function( DeleteAutoModal value)  deleteAuto,required TResult Function( ShareReportModal value)  shareReport,required TResult Function( ShareIntensityModal value)  shareIntensity,required TResult Function( ChannelDetailsModal value)  channelDetails,required TResult Function( ResponseImportModal value)  responseImport,}){
final _that = this;
switch (_that) {
case ConfirmModal():
return confirm(_that);case ConfirmAutopickModal():
return confirmAutopick(_that);case DeleteAutoModal():
return deleteAuto(_that);case ShareReportModal():
return shareReport(_that);case ShareIntensityModal():
return shareIntensity(_that);case ChannelDetailsModal():
return channelDetails(_that);case ResponseImportModal():
return responseImport(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ConfirmModal value)?  confirm,TResult? Function( ConfirmAutopickModal value)?  confirmAutopick,TResult? Function( DeleteAutoModal value)?  deleteAuto,TResult? Function( ShareReportModal value)?  shareReport,TResult? Function( ShareIntensityModal value)?  shareIntensity,TResult? Function( ChannelDetailsModal value)?  channelDetails,TResult? Function( ResponseImportModal value)?  responseImport,}){
final _that = this;
switch (_that) {
case ConfirmModal() when confirm != null:
return confirm(_that);case ConfirmAutopickModal() when confirmAutopick != null:
return confirmAutopick(_that);case DeleteAutoModal() when deleteAuto != null:
return deleteAuto(_that);case ShareReportModal() when shareReport != null:
return shareReport(_that);case ShareIntensityModal() when shareIntensity != null:
return shareIntensity(_that);case ChannelDetailsModal() when channelDetails != null:
return channelDetails(_that);case ResponseImportModal() when responseImport != null:
return responseImport(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ConfirmAction then)?  confirm,TResult Function( int manualCount,  EventCommand command)?  confirmAutopick,TResult Function( String id)?  deleteAuto,TResult Function( String? waitAutoId)?  shareReport,TResult Function( String scale,  double t0,  double t1)?  shareIntensity,TResult Function( String nslc,  double? t0,  double? t1)?  channelDetails,TResult Function( List<String> paths)?  responseImport,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ConfirmModal() when confirm != null:
return confirm(_that.then);case ConfirmAutopickModal() when confirmAutopick != null:
return confirmAutopick(_that.manualCount,_that.command);case DeleteAutoModal() when deleteAuto != null:
return deleteAuto(_that.id);case ShareReportModal() when shareReport != null:
return shareReport(_that.waitAutoId);case ShareIntensityModal() when shareIntensity != null:
return shareIntensity(_that.scale,_that.t0,_that.t1);case ChannelDetailsModal() when channelDetails != null:
return channelDetails(_that.nslc,_that.t0,_that.t1);case ResponseImportModal() when responseImport != null:
return responseImport(_that.paths);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ConfirmAction then)  confirm,required TResult Function( int manualCount,  EventCommand command)  confirmAutopick,required TResult Function( String id)  deleteAuto,required TResult Function( String? waitAutoId)  shareReport,required TResult Function( String scale,  double t0,  double t1)  shareIntensity,required TResult Function( String nslc,  double? t0,  double? t1)  channelDetails,required TResult Function( List<String> paths)  responseImport,}) {final _that = this;
switch (_that) {
case ConfirmModal():
return confirm(_that.then);case ConfirmAutopickModal():
return confirmAutopick(_that.manualCount,_that.command);case DeleteAutoModal():
return deleteAuto(_that.id);case ShareReportModal():
return shareReport(_that.waitAutoId);case ShareIntensityModal():
return shareIntensity(_that.scale,_that.t0,_that.t1);case ChannelDetailsModal():
return channelDetails(_that.nslc,_that.t0,_that.t1);case ResponseImportModal():
return responseImport(_that.paths);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ConfirmAction then)?  confirm,TResult? Function( int manualCount,  EventCommand command)?  confirmAutopick,TResult? Function( String id)?  deleteAuto,TResult? Function( String? waitAutoId)?  shareReport,TResult? Function( String scale,  double t0,  double t1)?  shareIntensity,TResult? Function( String nslc,  double? t0,  double? t1)?  channelDetails,TResult? Function( List<String> paths)?  responseImport,}) {final _that = this;
switch (_that) {
case ConfirmModal() when confirm != null:
return confirm(_that.then);case ConfirmAutopickModal() when confirmAutopick != null:
return confirmAutopick(_that.manualCount,_that.command);case DeleteAutoModal() when deleteAuto != null:
return deleteAuto(_that.id);case ShareReportModal() when shareReport != null:
return shareReport(_that.waitAutoId);case ShareIntensityModal() when shareIntensity != null:
return shareIntensity(_that.scale,_that.t0,_that.t1);case ChannelDetailsModal() when channelDetails != null:
return channelDetails(_that.nslc,_that.t0,_that.t1);case ResponseImportModal() when responseImport != null:
return responseImport(_that.paths);case _:
  return null;

}
}

}

/// @nodoc


class ConfirmModal implements WorkspaceModal {
  const ConfirmModal(this.then);
  

 final  ConfirmAction then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmModalCopyWith<ConfirmModal> get copyWith => _$ConfirmModalCopyWithImpl<ConfirmModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmModal&&(identical(other.then, then) || other.then == then));
}


@override
int get hashCode {
    return Object.hash(runtimeType,then);
}

@override
String toString() {
    return 'WorkspaceModal.confirm(then: $then)';
}


}

/// @nodoc
abstract mixin class $ConfirmModalCopyWith<$Res> implements $WorkspaceModalCopyWith<$Res> {
  factory $ConfirmModalCopyWith(ConfirmModal value, $Res Function(ConfirmModal) _then) = _$ConfirmModalCopyWithImpl;
@useResult
$Res call({
 ConfirmAction then
});


$ConfirmActionCopyWith<$Res> get then;

}
/// @nodoc
class _$ConfirmModalCopyWithImpl<$Res>
    implements $ConfirmModalCopyWith<$Res> {
  _$ConfirmModalCopyWithImpl(this._self, this._then);

  final ConfirmModal _self;
  final $Res Function(ConfirmModal) _then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? then = null,}) {
  return _then(ConfirmModal(
null == then ? _self.then : then // ignore: cast_nullable_to_non_nullable
as ConfirmAction,
  ));
}

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfirmActionCopyWith<$Res> get then {
  
  return $ConfirmActionCopyWith<$Res>(_self.then, (value) {
    return _then(_self.copyWith(then: value));
  });
}
}

/// @nodoc


class ConfirmAutopickModal implements WorkspaceModal {
  const ConfirmAutopickModal({required this.manualCount, required this.command});
  

 final  int manualCount;
 final  EventCommand command;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfirmAutopickModalCopyWith<ConfirmAutopickModal> get copyWith => _$ConfirmAutopickModalCopyWithImpl<ConfirmAutopickModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ConfirmAutopickModal&&(identical(other.manualCount, manualCount) || other.manualCount == manualCount)&&(identical(other.command, command) || other.command == command));
}


@override
int get hashCode {
    return Object.hash(runtimeType,manualCount,command);
}

@override
String toString() {
    return 'WorkspaceModal.confirmAutopick(manualCount: $manualCount, command: $command)';
}


}

/// @nodoc
abstract mixin class $ConfirmAutopickModalCopyWith<$Res> implements $WorkspaceModalCopyWith<$Res> {
  factory $ConfirmAutopickModalCopyWith(ConfirmAutopickModal value, $Res Function(ConfirmAutopickModal) _then) = _$ConfirmAutopickModalCopyWithImpl;
@useResult
$Res call({
 int manualCount, EventCommand command
});




}
/// @nodoc
class _$ConfirmAutopickModalCopyWithImpl<$Res>
    implements $ConfirmAutopickModalCopyWith<$Res> {
  _$ConfirmAutopickModalCopyWithImpl(this._self, this._then);

  final ConfirmAutopickModal _self;
  final $Res Function(ConfirmAutopickModal) _then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? manualCount = null,Object? command = null,}) {
  return _then(ConfirmAutopickModal(
manualCount: null == manualCount ? _self.manualCount : manualCount // ignore: cast_nullable_to_non_nullable
as int,command: null == command ? _self.command : command // ignore: cast_nullable_to_non_nullable
as EventCommand,
  ));
}


}

/// @nodoc


class DeleteAutoModal implements WorkspaceModal {
  const DeleteAutoModal(this.id);
  

 final  String id;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteAutoModalCopyWith<DeleteAutoModal> get copyWith => _$DeleteAutoModalCopyWithImpl<DeleteAutoModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteAutoModal&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'WorkspaceModal.deleteAuto(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteAutoModalCopyWith<$Res> implements $WorkspaceModalCopyWith<$Res> {
  factory $DeleteAutoModalCopyWith(DeleteAutoModal value, $Res Function(DeleteAutoModal) _then) = _$DeleteAutoModalCopyWithImpl;
@useResult
$Res call({
 String id
});




}
/// @nodoc
class _$DeleteAutoModalCopyWithImpl<$Res>
    implements $DeleteAutoModalCopyWith<$Res> {
  _$DeleteAutoModalCopyWithImpl(this._self, this._then);

  final DeleteAutoModal _self;
  final $Res Function(DeleteAutoModal) _then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteAutoModal(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ShareReportModal implements WorkspaceModal {
  const ShareReportModal({this.waitAutoId});
  

 final  String? waitAutoId;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareReportModalCopyWith<ShareReportModal> get copyWith => _$ShareReportModalCopyWithImpl<ShareReportModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareReportModal&&(identical(other.waitAutoId, waitAutoId) || other.waitAutoId == waitAutoId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,waitAutoId);
}

@override
String toString() {
    return 'WorkspaceModal.shareReport(waitAutoId: $waitAutoId)';
}


}

/// @nodoc
abstract mixin class $ShareReportModalCopyWith<$Res> implements $WorkspaceModalCopyWith<$Res> {
  factory $ShareReportModalCopyWith(ShareReportModal value, $Res Function(ShareReportModal) _then) = _$ShareReportModalCopyWithImpl;
@useResult
$Res call({
 String? waitAutoId
});




}
/// @nodoc
class _$ShareReportModalCopyWithImpl<$Res>
    implements $ShareReportModalCopyWith<$Res> {
  _$ShareReportModalCopyWithImpl(this._self, this._then);

  final ShareReportModal _self;
  final $Res Function(ShareReportModal) _then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? waitAutoId = freezed,}) {
  return _then(ShareReportModal(
waitAutoId: freezed == waitAutoId ? _self.waitAutoId : waitAutoId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class ShareIntensityModal implements WorkspaceModal {
  const ShareIntensityModal({required this.scale, required this.t0, required this.t1});
  

 final  String scale;
 final  double t0;
 final  double t1;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShareIntensityModalCopyWith<ShareIntensityModal> get copyWith => _$ShareIntensityModalCopyWithImpl<ShareIntensityModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShareIntensityModal&&(identical(other.scale, scale) || other.scale == scale)&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1));
}


@override
int get hashCode {
    return Object.hash(runtimeType,scale,t0,t1);
}

@override
String toString() {
    return 'WorkspaceModal.shareIntensity(scale: $scale, t0: $t0, t1: $t1)';
}


}

/// @nodoc
abstract mixin class $ShareIntensityModalCopyWith<$Res> implements $WorkspaceModalCopyWith<$Res> {
  factory $ShareIntensityModalCopyWith(ShareIntensityModal value, $Res Function(ShareIntensityModal) _then) = _$ShareIntensityModalCopyWithImpl;
@useResult
$Res call({
 String scale, double t0, double t1
});




}
/// @nodoc
class _$ShareIntensityModalCopyWithImpl<$Res>
    implements $ShareIntensityModalCopyWith<$Res> {
  _$ShareIntensityModalCopyWithImpl(this._self, this._then);

  final ShareIntensityModal _self;
  final $Res Function(ShareIntensityModal) _then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? scale = null,Object? t0 = null,Object? t1 = null,}) {
  return _then(ShareIntensityModal(
scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as String,t0: null == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double,t1: null == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class ChannelDetailsModal implements WorkspaceModal {
  const ChannelDetailsModal({required this.nslc, this.t0, this.t1});
  

 final  String nslc;
 final  double? t0;
 final  double? t1;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelDetailsModalCopyWith<ChannelDetailsModal> get copyWith => _$ChannelDetailsModalCopyWithImpl<ChannelDetailsModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelDetailsModal&&(identical(other.nslc, nslc) || other.nslc == nslc)&&(identical(other.t0, t0) || other.t0 == t0)&&(identical(other.t1, t1) || other.t1 == t1));
}


@override
int get hashCode {
    return Object.hash(runtimeType,nslc,t0,t1);
}

@override
String toString() {
    return 'WorkspaceModal.channelDetails(nslc: $nslc, t0: $t0, t1: $t1)';
}


}

/// @nodoc
abstract mixin class $ChannelDetailsModalCopyWith<$Res> implements $WorkspaceModalCopyWith<$Res> {
  factory $ChannelDetailsModalCopyWith(ChannelDetailsModal value, $Res Function(ChannelDetailsModal) _then) = _$ChannelDetailsModalCopyWithImpl;
@useResult
$Res call({
 String nslc, double? t0, double? t1
});




}
/// @nodoc
class _$ChannelDetailsModalCopyWithImpl<$Res>
    implements $ChannelDetailsModalCopyWith<$Res> {
  _$ChannelDetailsModalCopyWithImpl(this._self, this._then);

  final ChannelDetailsModal _self;
  final $Res Function(ChannelDetailsModal) _then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? nslc = null,Object? t0 = freezed,Object? t1 = freezed,}) {
  return _then(ChannelDetailsModal(
nslc: null == nslc ? _self.nslc : nslc // ignore: cast_nullable_to_non_nullable
as String,t0: freezed == t0 ? _self.t0 : t0 // ignore: cast_nullable_to_non_nullable
as double?,t1: freezed == t1 ? _self.t1 : t1 // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc


class ResponseImportModal implements WorkspaceModal {
  const ResponseImportModal(this.paths);
  

 final  List<String> paths;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponseImportModalCopyWith<ResponseImportModal> get copyWith => _$ResponseImportModalCopyWithImpl<ResponseImportModal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponseImportModal&&const DeepCollectionEquality().equals(other.paths, paths));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(paths));
}

@override
String toString() {
    return 'WorkspaceModal.responseImport(paths: $paths)';
}


}

/// @nodoc
abstract mixin class $ResponseImportModalCopyWith<$Res> implements $WorkspaceModalCopyWith<$Res> {
  factory $ResponseImportModalCopyWith(ResponseImportModal value, $Res Function(ResponseImportModal) _then) = _$ResponseImportModalCopyWithImpl;
@useResult
$Res call({
 List<String> paths
});




}
/// @nodoc
class _$ResponseImportModalCopyWithImpl<$Res>
    implements $ResponseImportModalCopyWith<$Res> {
  _$ResponseImportModalCopyWithImpl(this._self, this._then);

  final ResponseImportModal _self;
  final $Res Function(ResponseImportModal) _then;

/// Create a copy of WorkspaceModal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? paths = null,}) {
  return _then(ResponseImportModal(
null == paths ? _self.paths : paths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
mixin _$MapFocus {

 int get seq;
/// Create a copy of MapFocus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapFocusCopyWith<MapFocus> get copyWith => _$MapFocusCopyWithImpl<MapFocus>(this as MapFocus, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MapFocus;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MapFocus&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as MapFocus;
  return Object.hash(runtimeType,_this.seq);
}

@override
String toString() {
  final _this = this as MapFocus;
  return 'MapFocus(seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $MapFocusCopyWith<$Res>  {
  factory $MapFocusCopyWith(MapFocus value, $Res Function(MapFocus) _then) = _$MapFocusCopyWithImpl;
@useResult
$Res call({
 int seq
});




}
/// @nodoc
class _$MapFocusCopyWithImpl<$Res>
    implements $MapFocusCopyWith<$Res> {
  _$MapFocusCopyWithImpl(this._self, this._then);

  final MapFocus _self;
  final $Res Function(MapFocus) _then;

/// Create a copy of MapFocus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? seq = null,}) {
  return _then(_self.copyWith(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MapFocus].
extension MapFocusPatterns on MapFocus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( MapFocusPoint value)?  point,TResult Function( MapFocusReset value)?  reset,required TResult orElse(),}){
final _that = this;
switch (_that) {
case MapFocusPoint() when point != null:
return point(_that);case MapFocusReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( MapFocusPoint value)  point,required TResult Function( MapFocusReset value)  reset,}){
final _that = this;
switch (_that) {
case MapFocusPoint():
return point(_that);case MapFocusReset():
return reset(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( MapFocusPoint value)?  point,TResult? Function( MapFocusReset value)?  reset,}){
final _that = this;
switch (_that) {
case MapFocusPoint() when point != null:
return point(_that);case MapFocusReset() when reset != null:
return reset(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( double lat,  double lon,  int seq)?  point,TResult Function( int seq)?  reset,required TResult orElse(),}) {final _that = this;
switch (_that) {
case MapFocusPoint() when point != null:
return point(_that.lat,_that.lon,_that.seq);case MapFocusReset() when reset != null:
return reset(_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( double lat,  double lon,  int seq)  point,required TResult Function( int seq)  reset,}) {final _that = this;
switch (_that) {
case MapFocusPoint():
return point(_that.lat,_that.lon,_that.seq);case MapFocusReset():
return reset(_that.seq);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( double lat,  double lon,  int seq)?  point,TResult? Function( int seq)?  reset,}) {final _that = this;
switch (_that) {
case MapFocusPoint() when point != null:
return point(_that.lat,_that.lon,_that.seq);case MapFocusReset() when reset != null:
return reset(_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class MapFocusPoint implements MapFocus {
  const MapFocusPoint({required this.lat, required this.lon, required this.seq});
  

 final  double lat;
 final  double lon;
@override final  int seq;

/// Create a copy of MapFocus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapFocusPointCopyWith<MapFocusPoint> get copyWith => _$MapFocusPointCopyWithImpl<MapFocusPoint>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MapFocusPoint&&(identical(other.lat, lat) || other.lat == lat)&&(identical(other.lon, lon) || other.lon == lon)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,lat,lon,seq);
}

@override
String toString() {
    return 'MapFocus.point(lat: $lat, lon: $lon, seq: $seq)';
}


}

/// @nodoc
abstract mixin class $MapFocusPointCopyWith<$Res> implements $MapFocusCopyWith<$Res> {
  factory $MapFocusPointCopyWith(MapFocusPoint value, $Res Function(MapFocusPoint) _then) = _$MapFocusPointCopyWithImpl;
@override @useResult
$Res call({
 double lat, double lon, int seq
});




}
/// @nodoc
class _$MapFocusPointCopyWithImpl<$Res>
    implements $MapFocusPointCopyWith<$Res> {
  _$MapFocusPointCopyWithImpl(this._self, this._then);

  final MapFocusPoint _self;
  final $Res Function(MapFocusPoint) _then;

/// Create a copy of MapFocus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? lat = null,Object? lon = null,Object? seq = null,}) {
  return _then(MapFocusPoint(
lat: null == lat ? _self.lat : lat // ignore: cast_nullable_to_non_nullable
as double,lon: null == lon ? _self.lon : lon // ignore: cast_nullable_to_non_nullable
as double,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class MapFocusReset implements MapFocus {
  const MapFocusReset({required this.seq});
  

@override final  int seq;

/// Create a copy of MapFocus
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MapFocusResetCopyWith<MapFocusReset> get copyWith => _$MapFocusResetCopyWithImpl<MapFocusReset>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MapFocusReset&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,seq);
}

@override
String toString() {
    return 'MapFocus.reset(seq: $seq)';
}


}

/// @nodoc
abstract mixin class $MapFocusResetCopyWith<$Res> implements $MapFocusCopyWith<$Res> {
  factory $MapFocusResetCopyWith(MapFocusReset value, $Res Function(MapFocusReset) _then) = _$MapFocusResetCopyWithImpl;
@override @useResult
$Res call({
 int seq
});




}
/// @nodoc
class _$MapFocusResetCopyWithImpl<$Res>
    implements $MapFocusResetCopyWith<$Res> {
  _$MapFocusResetCopyWithImpl(this._self, this._then);

  final MapFocusReset _self;
  final $Res Function(MapFocusReset) _then;

/// Create a copy of MapFocus
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? seq = null,}) {
  return _then(MapFocusReset(
seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$InspectorReveal {

 EventSection get section; int get seq;
/// Create a copy of InspectorReveal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InspectorRevealCopyWith<InspectorReveal> get copyWith => _$InspectorRevealCopyWithImpl<InspectorReveal>(this as InspectorReveal, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as InspectorReveal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InspectorReveal&&(identical(other.section, _this.section) || other.section == _this.section)&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as InspectorReveal;
  return Object.hash(runtimeType,_this.section,_this.seq);
}

@override
String toString() {
  final _this = this as InspectorReveal;
  return 'InspectorReveal(section: ${_this.section}, seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $InspectorRevealCopyWith<$Res>  {
  factory $InspectorRevealCopyWith(InspectorReveal value, $Res Function(InspectorReveal) _then) = _$InspectorRevealCopyWithImpl;
@useResult
$Res call({
 EventSection section, int seq
});




}
/// @nodoc
class _$InspectorRevealCopyWithImpl<$Res>
    implements $InspectorRevealCopyWith<$Res> {
  _$InspectorRevealCopyWithImpl(this._self, this._then);

  final InspectorReveal _self;
  final $Res Function(InspectorReveal) _then;

/// Create a copy of InspectorReveal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? section = null,Object? seq = null,}) {
  return _then(InspectorReveal(
section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as EventSection,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InspectorReveal].
extension InspectorRevealPatterns on InspectorReveal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InspectorReveal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InspectorReveal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InspectorReveal value)  $default,){
final _that = this;
switch (_that) {
case _InspectorReveal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InspectorReveal value)?  $default,){
final _that = this;
switch (_that) {
case _InspectorReveal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( EventSection section,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InspectorReveal() when $default != null:
return $default(_that.section,_that.seq);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( EventSection section,  int seq)  $default,) {final _that = this;
switch (_that) {
case _InspectorReveal():
return $default(_that.section,_that.seq);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( EventSection section,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _InspectorReveal() when $default != null:
return $default(_that.section,_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class _InspectorReveal implements InspectorReveal {
  const _InspectorReveal({required this.section, required this.seq});
  

@override final  EventSection section;
@override final  int seq;

/// Create a copy of InspectorReveal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InspectorRevealCopyWith<_InspectorReveal> get copyWith => __$InspectorRevealCopyWithImpl<_InspectorReveal>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InspectorReveal&&(identical(other.section, section) || other.section == section)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,section,seq);
}

@override
String toString() {
    return 'InspectorReveal(section: $section, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$InspectorRevealCopyWith<$Res> implements $InspectorRevealCopyWith<$Res> {
  factory _$InspectorRevealCopyWith(_InspectorReveal value, $Res Function(_InspectorReveal) _then) = __$InspectorRevealCopyWithImpl;
@override @useResult
$Res call({
 EventSection section, int seq
});




}
/// @nodoc
class __$InspectorRevealCopyWithImpl<$Res>
    implements _$InspectorRevealCopyWith<$Res> {
  __$InspectorRevealCopyWithImpl(this._self, this._then);

  final _InspectorReveal _self;
  final $Res Function(_InspectorReveal) _then;

/// Create a copy of InspectorReveal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? section = null,Object? seq = null,}) {
  return _then(_InspectorReveal(
section: null == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as EventSection,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$WorkspaceState {

/// The wave rows, top to bottom.
 List<WaveRow> get rows;/// The user's rows from before an event was opened. Leaving the event puts
/// them back. Never persisted over the user's own.
 List<WaveRow>? get savedRows;/// The user's window from before an event was opened.
 TimeWindow? get savedWindow;/// Selected rows, always in row order.
 List<String> get selection;/// Where a range selection starts.
 String? get anchor;/// What the waves show.
 TimeWindow get window;/// Earlier windows, latest last.
 List<TimeWindow> get history;/// The display filter.
 WaveFilter get filter;/// The last filter that was on.
 WaveFilter get lastFilter;/// The phase the next tap on the plot picks.
 PickPhase? get armed;/// The left panel.
 LeftState get left;/// The right column.
 EventPanelState get eventPanel;/// The map's legend.
 MapLegendState get mapLegend;/// The left panel's width where the panels stand beside the waves.
 double get leftWidth;/// The right column's width there.
 double get rightWidth;/// The helicorder.
 HeliState get heli;/// The crosshair.
 Cursor? get cursor;/// The selected pick: ringed on the rows, marked in the tables, and what
/// the pick actions act on.
 String? get selectedPick;/// Log lines when the log was last looked at.
 int get logSeen;/// Automatic events the user has seen.
 AutoSeen get autoSeen;/// The one modal.
 WorkspaceModal? get modal;/// Response files picked while another modal was open.
 List<String> get pendingResponses;/// Where the map should fly.
 MapFocus? get mapFocus;/// What the inspector should scroll to.
 InspectorReveal? get inspectorReveal;
/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkspaceStateCopyWith<WorkspaceState> get copyWith => _$WorkspaceStateCopyWithImpl<WorkspaceState>(this as WorkspaceState, _$identity);





@override
String toString() {
  final _this = this as WorkspaceState;
  return 'WorkspaceState(rows: ${_this.rows}, savedRows: ${_this.savedRows}, savedWindow: ${_this.savedWindow}, selection: ${_this.selection}, anchor: ${_this.anchor}, window: ${_this.window}, history: ${_this.history}, filter: ${_this.filter}, lastFilter: ${_this.lastFilter}, armed: ${_this.armed}, left: ${_this.left}, eventPanel: ${_this.eventPanel}, mapLegend: ${_this.mapLegend}, leftWidth: ${_this.leftWidth}, rightWidth: ${_this.rightWidth}, heli: ${_this.heli}, cursor: ${_this.cursor}, selectedPick: ${_this.selectedPick}, logSeen: ${_this.logSeen}, autoSeen: ${_this.autoSeen}, modal: ${_this.modal}, pendingResponses: ${_this.pendingResponses}, mapFocus: ${_this.mapFocus}, inspectorReveal: ${_this.inspectorReveal})';
}


}

/// @nodoc
abstract mixin class $WorkspaceStateCopyWith<$Res>  {
  factory $WorkspaceStateCopyWith(WorkspaceState value, $Res Function(WorkspaceState) _then) = _$WorkspaceStateCopyWithImpl;
@useResult
$Res call({
 List<WaveRow> rows, List<WaveRow>? savedRows, TimeWindow? savedWindow, List<String> selection, String? anchor, TimeWindow window, List<TimeWindow> history, WaveFilter filter, WaveFilter lastFilter, PickPhase? armed, LeftState left, EventPanelState eventPanel, MapLegendState mapLegend, double leftWidth, double rightWidth, HeliState heli, Cursor? cursor, String? selectedPick, int logSeen, AutoSeen autoSeen, WorkspaceModal? modal, List<String> pendingResponses, MapFocus? mapFocus, InspectorReveal? inspectorReveal
});


$TimeWindowCopyWith<$Res>? get savedWindow;$TimeWindowCopyWith<$Res> get window;$WaveFilterCopyWith<$Res> get filter;$WaveFilterCopyWith<$Res> get lastFilter;$LeftStateCopyWith<$Res> get left;$EventPanelStateCopyWith<$Res> get eventPanel;$MapLegendStateCopyWith<$Res> get mapLegend;$HeliStateCopyWith<$Res> get heli;$CursorCopyWith<$Res>? get cursor;$WorkspaceModalCopyWith<$Res>? get modal;$MapFocusCopyWith<$Res>? get mapFocus;$InspectorRevealCopyWith<$Res>? get inspectorReveal;

}
/// @nodoc
class _$WorkspaceStateCopyWithImpl<$Res>
    implements $WorkspaceStateCopyWith<$Res> {
  _$WorkspaceStateCopyWithImpl(this._self, this._then);

  final WorkspaceState _self;
  final $Res Function(WorkspaceState) _then;

/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rows = null,Object? savedRows = freezed,Object? savedWindow = freezed,Object? selection = null,Object? anchor = freezed,Object? window = null,Object? history = null,Object? filter = null,Object? lastFilter = null,Object? armed = freezed,Object? left = null,Object? eventPanel = null,Object? mapLegend = null,Object? leftWidth = null,Object? rightWidth = null,Object? heli = null,Object? cursor = freezed,Object? selectedPick = freezed,Object? logSeen = null,Object? autoSeen = null,Object? modal = freezed,Object? pendingResponses = null,Object? mapFocus = freezed,Object? inspectorReveal = freezed,}) {
  return _then(WorkspaceState(
rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<WaveRow>,savedRows: freezed == savedRows ? _self.savedRows : savedRows // ignore: cast_nullable_to_non_nullable
as List<WaveRow>?,savedWindow: freezed == savedWindow ? _self.savedWindow : savedWindow // ignore: cast_nullable_to_non_nullable
as TimeWindow?,selection: null == selection ? _self.selection : selection // ignore: cast_nullable_to_non_nullable
as List<String>,anchor: freezed == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String?,window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as TimeWindow,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<TimeWindow>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WaveFilter,lastFilter: null == lastFilter ? _self.lastFilter : lastFilter // ignore: cast_nullable_to_non_nullable
as WaveFilter,armed: freezed == armed ? _self.armed : armed // ignore: cast_nullable_to_non_nullable
as PickPhase?,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as LeftState,eventPanel: null == eventPanel ? _self.eventPanel : eventPanel // ignore: cast_nullable_to_non_nullable
as EventPanelState,mapLegend: null == mapLegend ? _self.mapLegend : mapLegend // ignore: cast_nullable_to_non_nullable
as MapLegendState,leftWidth: null == leftWidth ? _self.leftWidth : leftWidth // ignore: cast_nullable_to_non_nullable
as double,rightWidth: null == rightWidth ? _self.rightWidth : rightWidth // ignore: cast_nullable_to_non_nullable
as double,heli: null == heli ? _self.heli : heli // ignore: cast_nullable_to_non_nullable
as HeliState,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as Cursor?,selectedPick: freezed == selectedPick ? _self.selectedPick : selectedPick // ignore: cast_nullable_to_non_nullable
as String?,logSeen: null == logSeen ? _self.logSeen : logSeen // ignore: cast_nullable_to_non_nullable
as int,autoSeen: null == autoSeen ? _self.autoSeen : autoSeen // ignore: cast_nullable_to_non_nullable
as AutoSeen,modal: freezed == modal ? _self.modal : modal // ignore: cast_nullable_to_non_nullable
as WorkspaceModal?,pendingResponses: null == pendingResponses ? _self.pendingResponses : pendingResponses // ignore: cast_nullable_to_non_nullable
as List<String>,mapFocus: freezed == mapFocus ? _self.mapFocus : mapFocus // ignore: cast_nullable_to_non_nullable
as MapFocus?,inspectorReveal: freezed == inspectorReveal ? _self.inspectorReveal : inspectorReveal // ignore: cast_nullable_to_non_nullable
as InspectorReveal?,
  ));
}
/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res>? get savedWindow {
    if (_self.savedWindow == null) {
    return null;
  }

  return $TimeWindowCopyWith<$Res>(_self.savedWindow!, (value) {
    return _then(_self.copyWith(savedWindow: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get window {
  
  return $TimeWindowCopyWith<$Res>(_self.window, (value) {
    return _then(_self.copyWith(window: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get filter {
  
  return $WaveFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get lastFilter {
  
  return $WaveFilterCopyWith<$Res>(_self.lastFilter, (value) {
    return _then(_self.copyWith(lastFilter: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeftStateCopyWith<$Res> get left {
  
  return $LeftStateCopyWith<$Res>(_self.left, (value) {
    return _then(_self.copyWith(left: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventPanelStateCopyWith<$Res> get eventPanel {
  
  return $EventPanelStateCopyWith<$Res>(_self.eventPanel, (value) {
    return _then(_self.copyWith(eventPanel: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLegendStateCopyWith<$Res> get mapLegend {
  
  return $MapLegendStateCopyWith<$Res>(_self.mapLegend, (value) {
    return _then(_self.copyWith(mapLegend: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HeliStateCopyWith<$Res> get heli {
  
  return $HeliStateCopyWith<$Res>(_self.heli, (value) {
    return _then(_self.copyWith(heli: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CursorCopyWith<$Res>? get cursor {
    if (_self.cursor == null) {
    return null;
  }

  return $CursorCopyWith<$Res>(_self.cursor!, (value) {
    return _then(_self.copyWith(cursor: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceModalCopyWith<$Res>? get modal {
    if (_self.modal == null) {
    return null;
  }

  return $WorkspaceModalCopyWith<$Res>(_self.modal!, (value) {
    return _then(_self.copyWith(modal: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapFocusCopyWith<$Res>? get mapFocus {
    if (_self.mapFocus == null) {
    return null;
  }

  return $MapFocusCopyWith<$Res>(_self.mapFocus!, (value) {
    return _then(_self.copyWith(mapFocus: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InspectorRevealCopyWith<$Res>? get inspectorReveal {
    if (_self.inspectorReveal == null) {
    return null;
  }

  return $InspectorRevealCopyWith<$Res>(_self.inspectorReveal!, (value) {
    return _then(_self.copyWith(inspectorReveal: value));
  });
}
}


/// Adds pattern-matching-related methods to [WorkspaceState].
extension WorkspaceStatePatterns on WorkspaceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WorkspaceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WorkspaceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WorkspaceState value)  $default,){
final _that = this;
switch (_that) {
case _WorkspaceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WorkspaceState value)?  $default,){
final _that = this;
switch (_that) {
case _WorkspaceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<WaveRow> rows,  List<WaveRow>? savedRows,  TimeWindow? savedWindow,  List<String> selection,  String? anchor,  TimeWindow window,  List<TimeWindow> history,  WaveFilter filter,  WaveFilter lastFilter,  PickPhase? armed,  LeftState left,  EventPanelState eventPanel,  MapLegendState mapLegend,  double leftWidth,  double rightWidth,  HeliState heli,  Cursor? cursor,  String? selectedPick,  int logSeen,  AutoSeen autoSeen,  WorkspaceModal? modal,  List<String> pendingResponses,  MapFocus? mapFocus,  InspectorReveal? inspectorReveal)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WorkspaceState() when $default != null:
return $default(_that.rows,_that.savedRows,_that.savedWindow,_that.selection,_that.anchor,_that.window,_that.history,_that.filter,_that.lastFilter,_that.armed,_that.left,_that.eventPanel,_that.mapLegend,_that.leftWidth,_that.rightWidth,_that.heli,_that.cursor,_that.selectedPick,_that.logSeen,_that.autoSeen,_that.modal,_that.pendingResponses,_that.mapFocus,_that.inspectorReveal);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<WaveRow> rows,  List<WaveRow>? savedRows,  TimeWindow? savedWindow,  List<String> selection,  String? anchor,  TimeWindow window,  List<TimeWindow> history,  WaveFilter filter,  WaveFilter lastFilter,  PickPhase? armed,  LeftState left,  EventPanelState eventPanel,  MapLegendState mapLegend,  double leftWidth,  double rightWidth,  HeliState heli,  Cursor? cursor,  String? selectedPick,  int logSeen,  AutoSeen autoSeen,  WorkspaceModal? modal,  List<String> pendingResponses,  MapFocus? mapFocus,  InspectorReveal? inspectorReveal)  $default,) {final _that = this;
switch (_that) {
case _WorkspaceState():
return $default(_that.rows,_that.savedRows,_that.savedWindow,_that.selection,_that.anchor,_that.window,_that.history,_that.filter,_that.lastFilter,_that.armed,_that.left,_that.eventPanel,_that.mapLegend,_that.leftWidth,_that.rightWidth,_that.heli,_that.cursor,_that.selectedPick,_that.logSeen,_that.autoSeen,_that.modal,_that.pendingResponses,_that.mapFocus,_that.inspectorReveal);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<WaveRow> rows,  List<WaveRow>? savedRows,  TimeWindow? savedWindow,  List<String> selection,  String? anchor,  TimeWindow window,  List<TimeWindow> history,  WaveFilter filter,  WaveFilter lastFilter,  PickPhase? armed,  LeftState left,  EventPanelState eventPanel,  MapLegendState mapLegend,  double leftWidth,  double rightWidth,  HeliState heli,  Cursor? cursor,  String? selectedPick,  int logSeen,  AutoSeen autoSeen,  WorkspaceModal? modal,  List<String> pendingResponses,  MapFocus? mapFocus,  InspectorReveal? inspectorReveal)?  $default,) {final _that = this;
switch (_that) {
case _WorkspaceState() when $default != null:
return $default(_that.rows,_that.savedRows,_that.savedWindow,_that.selection,_that.anchor,_that.window,_that.history,_that.filter,_that.lastFilter,_that.armed,_that.left,_that.eventPanel,_that.mapLegend,_that.leftWidth,_that.rightWidth,_that.heli,_that.cursor,_that.selectedPick,_that.logSeen,_that.autoSeen,_that.modal,_that.pendingResponses,_that.mapFocus,_that.inspectorReveal);case _:
  return null;

}
}

}

/// @nodoc


class _WorkspaceState implements WorkspaceState {
  const _WorkspaceState({required this.rows, this.savedRows, this.savedWindow, this.selection = const [], this.anchor, required this.window, this.history = const [], this.filter = const NoFilter(), this.lastFilter = defaultLastFilter, this.armed, required this.left, required this.eventPanel, this.mapLegend = const MapLegendState(), required this.leftWidth, required this.rightWidth, this.heli = const HeliState(), this.cursor, this.selectedPick, this.logSeen = 0, this.autoSeen = const {}, this.modal, this.pendingResponses = const [], this.mapFocus, this.inspectorReveal});
  

/// The wave rows, top to bottom.
@override final  List<WaveRow> rows;
/// The user's rows from before an event was opened. Leaving the event puts
/// them back. Never persisted over the user's own.
@override final  List<WaveRow>? savedRows;
/// The user's window from before an event was opened.
@override final  TimeWindow? savedWindow;
/// Selected rows, always in row order.
@override@JsonKey() final  List<String> selection;
/// Where a range selection starts.
@override final  String? anchor;
/// What the waves show.
@override final  TimeWindow window;
/// Earlier windows, latest last.
@override@JsonKey() final  List<TimeWindow> history;
/// The display filter.
@override@JsonKey() final  WaveFilter filter;
/// The last filter that was on.
@override@JsonKey() final  WaveFilter lastFilter;
/// The phase the next tap on the plot picks.
@override final  PickPhase? armed;
/// The left panel.
@override final  LeftState left;
/// The right column.
@override final  EventPanelState eventPanel;
/// The map's legend.
@override@JsonKey() final  MapLegendState mapLegend;
/// The left panel's width where the panels stand beside the waves.
@override final  double leftWidth;
/// The right column's width there.
@override final  double rightWidth;
/// The helicorder.
@override@JsonKey() final  HeliState heli;
/// The crosshair.
@override final  Cursor? cursor;
/// The selected pick: ringed on the rows, marked in the tables, and what
/// the pick actions act on.
@override final  String? selectedPick;
/// Log lines when the log was last looked at.
@override@JsonKey() final  int logSeen;
/// Automatic events the user has seen.
@override@JsonKey() final  AutoSeen autoSeen;
/// The one modal.
@override final  WorkspaceModal? modal;
/// Response files picked while another modal was open.
@override@JsonKey() final  List<String> pendingResponses;
/// Where the map should fly.
@override final  MapFocus? mapFocus;
/// What the inspector should scroll to.
@override final  InspectorReveal? inspectorReveal;

/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkspaceStateCopyWith<_WorkspaceState> get copyWith => __$WorkspaceStateCopyWithImpl<_WorkspaceState>(this, _$identity);





@override
String toString() {
    return 'WorkspaceState(rows: $rows, savedRows: $savedRows, savedWindow: $savedWindow, selection: $selection, anchor: $anchor, window: $window, history: $history, filter: $filter, lastFilter: $lastFilter, armed: $armed, left: $left, eventPanel: $eventPanel, mapLegend: $mapLegend, leftWidth: $leftWidth, rightWidth: $rightWidth, heli: $heli, cursor: $cursor, selectedPick: $selectedPick, logSeen: $logSeen, autoSeen: $autoSeen, modal: $modal, pendingResponses: $pendingResponses, mapFocus: $mapFocus, inspectorReveal: $inspectorReveal)';
}


}

/// @nodoc
abstract mixin class _$WorkspaceStateCopyWith<$Res> implements $WorkspaceStateCopyWith<$Res> {
  factory _$WorkspaceStateCopyWith(_WorkspaceState value, $Res Function(_WorkspaceState) _then) = __$WorkspaceStateCopyWithImpl;
@override @useResult
$Res call({
 List<WaveRow> rows, List<WaveRow>? savedRows, TimeWindow? savedWindow, List<String> selection, String? anchor, TimeWindow window, List<TimeWindow> history, WaveFilter filter, WaveFilter lastFilter, PickPhase? armed, LeftState left, EventPanelState eventPanel, MapLegendState mapLegend, double leftWidth, double rightWidth, HeliState heli, Cursor? cursor, String? selectedPick, int logSeen, AutoSeen autoSeen, WorkspaceModal? modal, List<String> pendingResponses, MapFocus? mapFocus, InspectorReveal? inspectorReveal
});


@override $TimeWindowCopyWith<$Res>? get savedWindow;@override $TimeWindowCopyWith<$Res> get window;@override $WaveFilterCopyWith<$Res> get filter;@override $WaveFilterCopyWith<$Res> get lastFilter;@override $LeftStateCopyWith<$Res> get left;@override $EventPanelStateCopyWith<$Res> get eventPanel;@override $MapLegendStateCopyWith<$Res> get mapLegend;@override $HeliStateCopyWith<$Res> get heli;@override $CursorCopyWith<$Res>? get cursor;@override $WorkspaceModalCopyWith<$Res>? get modal;@override $MapFocusCopyWith<$Res>? get mapFocus;@override $InspectorRevealCopyWith<$Res>? get inspectorReveal;

}
/// @nodoc
class __$WorkspaceStateCopyWithImpl<$Res>
    implements _$WorkspaceStateCopyWith<$Res> {
  __$WorkspaceStateCopyWithImpl(this._self, this._then);

  final _WorkspaceState _self;
  final $Res Function(_WorkspaceState) _then;

/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rows = null,Object? savedRows = freezed,Object? savedWindow = freezed,Object? selection = null,Object? anchor = freezed,Object? window = null,Object? history = null,Object? filter = null,Object? lastFilter = null,Object? armed = freezed,Object? left = null,Object? eventPanel = null,Object? mapLegend = null,Object? leftWidth = null,Object? rightWidth = null,Object? heli = null,Object? cursor = freezed,Object? selectedPick = freezed,Object? logSeen = null,Object? autoSeen = null,Object? modal = freezed,Object? pendingResponses = null,Object? mapFocus = freezed,Object? inspectorReveal = freezed,}) {
  return _then(_WorkspaceState(
rows: null == rows ? _self.rows : rows // ignore: cast_nullable_to_non_nullable
as List<WaveRow>,savedRows: freezed == savedRows ? _self.savedRows : savedRows // ignore: cast_nullable_to_non_nullable
as List<WaveRow>?,savedWindow: freezed == savedWindow ? _self.savedWindow : savedWindow // ignore: cast_nullable_to_non_nullable
as TimeWindow?,selection: null == selection ? _self.selection : selection // ignore: cast_nullable_to_non_nullable
as List<String>,anchor: freezed == anchor ? _self.anchor : anchor // ignore: cast_nullable_to_non_nullable
as String?,window: null == window ? _self.window : window // ignore: cast_nullable_to_non_nullable
as TimeWindow,history: null == history ? _self.history : history // ignore: cast_nullable_to_non_nullable
as List<TimeWindow>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as WaveFilter,lastFilter: null == lastFilter ? _self.lastFilter : lastFilter // ignore: cast_nullable_to_non_nullable
as WaveFilter,armed: freezed == armed ? _self.armed : armed // ignore: cast_nullable_to_non_nullable
as PickPhase?,left: null == left ? _self.left : left // ignore: cast_nullable_to_non_nullable
as LeftState,eventPanel: null == eventPanel ? _self.eventPanel : eventPanel // ignore: cast_nullable_to_non_nullable
as EventPanelState,mapLegend: null == mapLegend ? _self.mapLegend : mapLegend // ignore: cast_nullable_to_non_nullable
as MapLegendState,leftWidth: null == leftWidth ? _self.leftWidth : leftWidth // ignore: cast_nullable_to_non_nullable
as double,rightWidth: null == rightWidth ? _self.rightWidth : rightWidth // ignore: cast_nullable_to_non_nullable
as double,heli: null == heli ? _self.heli : heli // ignore: cast_nullable_to_non_nullable
as HeliState,cursor: freezed == cursor ? _self.cursor : cursor // ignore: cast_nullable_to_non_nullable
as Cursor?,selectedPick: freezed == selectedPick ? _self.selectedPick : selectedPick // ignore: cast_nullable_to_non_nullable
as String?,logSeen: null == logSeen ? _self.logSeen : logSeen // ignore: cast_nullable_to_non_nullable
as int,autoSeen: null == autoSeen ? _self.autoSeen : autoSeen // ignore: cast_nullable_to_non_nullable
as AutoSeen,modal: freezed == modal ? _self.modal : modal // ignore: cast_nullable_to_non_nullable
as WorkspaceModal?,pendingResponses: null == pendingResponses ? _self.pendingResponses : pendingResponses // ignore: cast_nullable_to_non_nullable
as List<String>,mapFocus: freezed == mapFocus ? _self.mapFocus : mapFocus // ignore: cast_nullable_to_non_nullable
as MapFocus?,inspectorReveal: freezed == inspectorReveal ? _self.inspectorReveal : inspectorReveal // ignore: cast_nullable_to_non_nullable
as InspectorReveal?,
  ));
}

/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res>? get savedWindow {
    if (_self.savedWindow == null) {
    return null;
  }

  return $TimeWindowCopyWith<$Res>(_self.savedWindow!, (value) {
    return _then(_self.copyWith(savedWindow: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TimeWindowCopyWith<$Res> get window {
  
  return $TimeWindowCopyWith<$Res>(_self.window, (value) {
    return _then(_self.copyWith(window: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get filter {
  
  return $WaveFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WaveFilterCopyWith<$Res> get lastFilter {
  
  return $WaveFilterCopyWith<$Res>(_self.lastFilter, (value) {
    return _then(_self.copyWith(lastFilter: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LeftStateCopyWith<$Res> get left {
  
  return $LeftStateCopyWith<$Res>(_self.left, (value) {
    return _then(_self.copyWith(left: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$EventPanelStateCopyWith<$Res> get eventPanel {
  
  return $EventPanelStateCopyWith<$Res>(_self.eventPanel, (value) {
    return _then(_self.copyWith(eventPanel: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapLegendStateCopyWith<$Res> get mapLegend {
  
  return $MapLegendStateCopyWith<$Res>(_self.mapLegend, (value) {
    return _then(_self.copyWith(mapLegend: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$HeliStateCopyWith<$Res> get heli {
  
  return $HeliStateCopyWith<$Res>(_self.heli, (value) {
    return _then(_self.copyWith(heli: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CursorCopyWith<$Res>? get cursor {
    if (_self.cursor == null) {
    return null;
  }

  return $CursorCopyWith<$Res>(_self.cursor!, (value) {
    return _then(_self.copyWith(cursor: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WorkspaceModalCopyWith<$Res>? get modal {
    if (_self.modal == null) {
    return null;
  }

  return $WorkspaceModalCopyWith<$Res>(_self.modal!, (value) {
    return _then(_self.copyWith(modal: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MapFocusCopyWith<$Res>? get mapFocus {
    if (_self.mapFocus == null) {
    return null;
  }

  return $MapFocusCopyWith<$Res>(_self.mapFocus!, (value) {
    return _then(_self.copyWith(mapFocus: value));
  });
}/// Create a copy of WorkspaceState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InspectorRevealCopyWith<$Res>? get inspectorReveal {
    if (_self.inspectorReveal == null) {
    return null;
  }

  return $InspectorRevealCopyWith<$Res>(_self.inspectorReveal!, (value) {
    return _then(_self.copyWith(inspectorReveal: value));
  });
}
}

// dart format on
