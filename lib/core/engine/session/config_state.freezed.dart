// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResponsesState {

 ResponseInventorySummary get summary; int? get revision;
/// Create a copy of ResponsesState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResponsesStateCopyWith<ResponsesState> get copyWith => _$ResponsesStateCopyWithImpl<ResponsesState>(this as ResponsesState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ResponsesState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResponsesState&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.revision, _this.revision) || other.revision == _this.revision));
}


@override
int get hashCode {
  final _this = this as ResponsesState;
  return Object.hash(runtimeType,_this.summary,_this.revision);
}

@override
String toString() {
  final _this = this as ResponsesState;
  return 'ResponsesState(summary: ${_this.summary}, revision: ${_this.revision})';
}


}

/// @nodoc
abstract mixin class $ResponsesStateCopyWith<$Res>  {
  factory $ResponsesStateCopyWith(ResponsesState value, $Res Function(ResponsesState) _then) = _$ResponsesStateCopyWithImpl;
@useResult
$Res call({
 ResponseInventorySummary summary, int? revision
});


$ResponseInventorySummaryCopyWith<$Res> get summary;

}
/// @nodoc
class _$ResponsesStateCopyWithImpl<$Res>
    implements $ResponsesStateCopyWith<$Res> {
  _$ResponsesStateCopyWithImpl(this._self, this._then);

  final ResponsesState _self;
  final $Res Function(ResponsesState) _then;

/// Create a copy of ResponsesState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? summary = null,Object? revision = freezed,}) {
  return _then(ResponsesState(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ResponseInventorySummary,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ResponsesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseInventorySummaryCopyWith<$Res> get summary {
  
  return $ResponseInventorySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResponsesState].
extension ResponsesStatePatterns on ResponsesState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResponsesState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResponsesState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResponsesState value)  $default,){
final _that = this;
switch (_that) {
case _ResponsesState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResponsesState value)?  $default,){
final _that = this;
switch (_that) {
case _ResponsesState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ResponseInventorySummary summary,  int? revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResponsesState() when $default != null:
return $default(_that.summary,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ResponseInventorySummary summary,  int? revision)  $default,) {final _that = this;
switch (_that) {
case _ResponsesState():
return $default(_that.summary,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ResponseInventorySummary summary,  int? revision)?  $default,) {final _that = this;
switch (_that) {
case _ResponsesState() when $default != null:
return $default(_that.summary,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _ResponsesState implements ResponsesState {
  const _ResponsesState({required this.summary, required this.revision});
  

@override final  ResponseInventorySummary summary;
@override final  int? revision;

/// Create a copy of ResponsesState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResponsesStateCopyWith<_ResponsesState> get copyWith => __$ResponsesStateCopyWithImpl<_ResponsesState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResponsesState&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode {
    return Object.hash(runtimeType,summary,revision);
}

@override
String toString() {
    return 'ResponsesState(summary: $summary, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$ResponsesStateCopyWith<$Res> implements $ResponsesStateCopyWith<$Res> {
  factory _$ResponsesStateCopyWith(_ResponsesState value, $Res Function(_ResponsesState) _then) = __$ResponsesStateCopyWithImpl;
@override @useResult
$Res call({
 ResponseInventorySummary summary, int? revision
});


@override $ResponseInventorySummaryCopyWith<$Res> get summary;

}
/// @nodoc
class __$ResponsesStateCopyWithImpl<$Res>
    implements _$ResponsesStateCopyWith<$Res> {
  __$ResponsesStateCopyWithImpl(this._self, this._then);

  final _ResponsesState _self;
  final $Res Function(_ResponsesState) _then;

/// Create a copy of ResponsesState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? summary = null,Object? revision = freezed,}) {
  return _then(_ResponsesState(
summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as ResponseInventorySummary,revision: freezed == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ResponsesState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponseInventorySummaryCopyWith<$Res> get summary {
  
  return $ResponseInventorySummaryCopyWith<$Res>(_self.summary, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

/// @nodoc
mixin _$ConfigState {

 bool get ready; ConfigView get view; List<SourceStatusView> get statuses; LinkStatus? get status; ResponsesState? get responses;
/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConfigStateCopyWith<ConfigState> get copyWith => _$ConfigStateCopyWithImpl<ConfigState>(this as ConfigState, _$identity);





@override
String toString() {
  final _this = this as ConfigState;
  return 'ConfigState(ready: ${_this.ready}, view: ${_this.view}, statuses: ${_this.statuses}, status: ${_this.status}, responses: ${_this.responses})';
}


}

/// @nodoc
abstract mixin class $ConfigStateCopyWith<$Res>  {
  factory $ConfigStateCopyWith(ConfigState value, $Res Function(ConfigState) _then) = _$ConfigStateCopyWithImpl;
@useResult
$Res call({
 bool ready, ConfigView view, List<SourceStatusView> statuses, LinkStatus? status, ResponsesState? responses
});


$ConfigViewCopyWith<$Res> get view;$LinkStatusCopyWith<$Res>? get status;$ResponsesStateCopyWith<$Res>? get responses;

}
/// @nodoc
class _$ConfigStateCopyWithImpl<$Res>
    implements $ConfigStateCopyWith<$Res> {
  _$ConfigStateCopyWithImpl(this._self, this._then);

  final ConfigState _self;
  final $Res Function(ConfigState) _then;

/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? ready = null,Object? view = null,Object? statuses = null,Object? status = freezed,Object? responses = freezed,}) {
  return _then(ConfigState(
ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as ConfigView,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<SourceStatusView>,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LinkStatus?,responses: freezed == responses ? _self.responses : responses // ignore: cast_nullable_to_non_nullable
as ResponsesState?,
  ));
}
/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfigViewCopyWith<$Res> get view {
  
  return $ConfigViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkStatusCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $LinkStatusCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponsesStateCopyWith<$Res>? get responses {
    if (_self.responses == null) {
    return null;
  }

  return $ResponsesStateCopyWith<$Res>(_self.responses!, (value) {
    return _then(_self.copyWith(responses: value));
  });
}
}


/// Adds pattern-matching-related methods to [ConfigState].
extension ConfigStatePatterns on ConfigState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConfigState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConfigState value)  $default,){
final _that = this;
switch (_that) {
case _ConfigState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConfigState value)?  $default,){
final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool ready,  ConfigView view,  List<SourceStatusView> statuses,  LinkStatus? status,  ResponsesState? responses)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
return $default(_that.ready,_that.view,_that.statuses,_that.status,_that.responses);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool ready,  ConfigView view,  List<SourceStatusView> statuses,  LinkStatus? status,  ResponsesState? responses)  $default,) {final _that = this;
switch (_that) {
case _ConfigState():
return $default(_that.ready,_that.view,_that.statuses,_that.status,_that.responses);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool ready,  ConfigView view,  List<SourceStatusView> statuses,  LinkStatus? status,  ResponsesState? responses)?  $default,) {final _that = this;
switch (_that) {
case _ConfigState() when $default != null:
return $default(_that.ready,_that.view,_that.statuses,_that.status,_that.responses);case _:
  return null;

}
}

}

/// @nodoc


class _ConfigState implements ConfigState {
  const _ConfigState({this.ready = false, this.view = const ConfigView(), this.statuses = const <SourceStatusView>[], this.status, this.responses});
  

@override@JsonKey() final  bool ready;
@override@JsonKey() final  ConfigView view;
@override@JsonKey() final  List<SourceStatusView> statuses;
@override final  LinkStatus? status;
@override final  ResponsesState? responses;

/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfigStateCopyWith<_ConfigState> get copyWith => __$ConfigStateCopyWithImpl<_ConfigState>(this, _$identity);





@override
String toString() {
    return 'ConfigState(ready: $ready, view: $view, statuses: $statuses, status: $status, responses: $responses)';
}


}

/// @nodoc
abstract mixin class _$ConfigStateCopyWith<$Res> implements $ConfigStateCopyWith<$Res> {
  factory _$ConfigStateCopyWith(_ConfigState value, $Res Function(_ConfigState) _then) = __$ConfigStateCopyWithImpl;
@override @useResult
$Res call({
 bool ready, ConfigView view, List<SourceStatusView> statuses, LinkStatus? status, ResponsesState? responses
});


@override $ConfigViewCopyWith<$Res> get view;@override $LinkStatusCopyWith<$Res>? get status;@override $ResponsesStateCopyWith<$Res>? get responses;

}
/// @nodoc
class __$ConfigStateCopyWithImpl<$Res>
    implements _$ConfigStateCopyWith<$Res> {
  __$ConfigStateCopyWithImpl(this._self, this._then);

  final _ConfigState _self;
  final $Res Function(_ConfigState) _then;

/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? ready = null,Object? view = null,Object? statuses = null,Object? status = freezed,Object? responses = freezed,}) {
  return _then(_ConfigState(
ready: null == ready ? _self.ready : ready // ignore: cast_nullable_to_non_nullable
as bool,view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as ConfigView,statuses: null == statuses ? _self.statuses : statuses // ignore: cast_nullable_to_non_nullable
as List<SourceStatusView>,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LinkStatus?,responses: freezed == responses ? _self.responses : responses // ignore: cast_nullable_to_non_nullable
as ResponsesState?,
  ));
}

/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ConfigViewCopyWith<$Res> get view {
  
  return $ConfigViewCopyWith<$Res>(_self.view, (value) {
    return _then(_self.copyWith(view: value));
  });
}/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LinkStatusCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $LinkStatusCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}/// Create a copy of ConfigState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResponsesStateCopyWith<$Res>? get responses {
    if (_self.responses == null) {
    return null;
  }

  return $ResponsesStateCopyWith<$Res>(_self.responses!, (value) {
    return _then(_self.copyWith(responses: value));
  });
}
}

/// @nodoc
mixin _$SourceRow {

 String get id; DataSourceConfig? get config; SourceStatusView? get status;
/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SourceRowCopyWith<SourceRow> get copyWith => _$SourceRowCopyWithImpl<SourceRow>(this as SourceRow, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SourceRow;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SourceRow&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.config, _this.config) || other.config == _this.config)&&(identical(other.status, _this.status) || other.status == _this.status));
}


@override
int get hashCode {
  final _this = this as SourceRow;
  return Object.hash(runtimeType,_this.id,_this.config,_this.status);
}

@override
String toString() {
  final _this = this as SourceRow;
  return 'SourceRow(id: ${_this.id}, config: ${_this.config}, status: ${_this.status})';
}


}

/// @nodoc
abstract mixin class $SourceRowCopyWith<$Res>  {
  factory $SourceRowCopyWith(SourceRow value, $Res Function(SourceRow) _then) = _$SourceRowCopyWithImpl;
@useResult
$Res call({
 String id, DataSourceConfig? config, SourceStatusView? status
});


$DataSourceConfigCopyWith<$Res>? get config;$SourceStatusViewCopyWith<$Res>? get status;

}
/// @nodoc
class _$SourceRowCopyWithImpl<$Res>
    implements $SourceRowCopyWith<$Res> {
  _$SourceRowCopyWithImpl(this._self, this._then);

  final SourceRow _self;
  final $Res Function(SourceRow) _then;

/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? config = freezed,Object? status = freezed,}) {
  return _then(SourceRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as DataSourceConfig?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceStatusView?,
  ));
}
/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataSourceConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $DataSourceConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceStatusViewCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $SourceStatusViewCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}


/// Adds pattern-matching-related methods to [SourceRow].
extension SourceRowPatterns on SourceRow {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SourceRow value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SourceRow() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SourceRow value)  $default,){
final _that = this;
switch (_that) {
case _SourceRow():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SourceRow value)?  $default,){
final _that = this;
switch (_that) {
case _SourceRow() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  DataSourceConfig? config,  SourceStatusView? status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SourceRow() when $default != null:
return $default(_that.id,_that.config,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  DataSourceConfig? config,  SourceStatusView? status)  $default,) {final _that = this;
switch (_that) {
case _SourceRow():
return $default(_that.id,_that.config,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  DataSourceConfig? config,  SourceStatusView? status)?  $default,) {final _that = this;
switch (_that) {
case _SourceRow() when $default != null:
return $default(_that.id,_that.config,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _SourceRow implements SourceRow {
  const _SourceRow({required this.id, required this.config, required this.status});
  

@override final  String id;
@override final  DataSourceConfig? config;
@override final  SourceStatusView? status;

/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SourceRowCopyWith<_SourceRow> get copyWith => __$SourceRowCopyWithImpl<_SourceRow>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SourceRow&&(identical(other.id, id) || other.id == id)&&(identical(other.config, config) || other.config == config)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,config,status);
}

@override
String toString() {
    return 'SourceRow(id: $id, config: $config, status: $status)';
}


}

/// @nodoc
abstract mixin class _$SourceRowCopyWith<$Res> implements $SourceRowCopyWith<$Res> {
  factory _$SourceRowCopyWith(_SourceRow value, $Res Function(_SourceRow) _then) = __$SourceRowCopyWithImpl;
@override @useResult
$Res call({
 String id, DataSourceConfig? config, SourceStatusView? status
});


@override $DataSourceConfigCopyWith<$Res>? get config;@override $SourceStatusViewCopyWith<$Res>? get status;

}
/// @nodoc
class __$SourceRowCopyWithImpl<$Res>
    implements _$SourceRowCopyWith<$Res> {
  __$SourceRowCopyWithImpl(this._self, this._then);

  final _SourceRow _self;
  final $Res Function(_SourceRow) _then;

/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? config = freezed,Object? status = freezed,}) {
  return _then(_SourceRow(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,config: freezed == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as DataSourceConfig?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as SourceStatusView?,
  ));
}

/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DataSourceConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
    return null;
  }

  return $DataSourceConfigCopyWith<$Res>(_self.config!, (value) {
    return _then(_self.copyWith(config: value));
  });
}/// Create a copy of SourceRow
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SourceStatusViewCopyWith<$Res>? get status {
    if (_self.status == null) {
    return null;
  }

  return $SourceStatusViewCopyWith<$Res>(_self.status!, (value) {
    return _then(_self.copyWith(status: value));
  });
}
}

// dart format on
