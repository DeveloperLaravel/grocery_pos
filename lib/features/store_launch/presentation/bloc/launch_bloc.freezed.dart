// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'launch_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LaunchEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LaunchEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LaunchEvent()';
}


}

/// @nodoc
class $LaunchEventCopyWith<$Res>  {
$LaunchEventCopyWith(LaunchEvent _, $Res Function(LaunchEvent) __);
}


/// Adds pattern-matching-related methods to [LaunchEvent].
extension LaunchEventPatterns on LaunchEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadWorkspace value)?  load,TResult Function( SetupStore value)?  create,TResult Function( EnterDesk value)?  enter,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadWorkspace() when load != null:
return load(_that);case SetupStore() when create != null:
return create(_that);case EnterDesk() when enter != null:
return enter(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadWorkspace value)  load,required TResult Function( SetupStore value)  create,required TResult Function( EnterDesk value)  enter,}){
final _that = this;
switch (_that) {
case LoadWorkspace():
return load(_that);case SetupStore():
return create(_that);case EnterDesk():
return enter(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadWorkspace value)?  load,TResult? Function( SetupStore value)?  create,TResult? Function( EnterDesk value)?  enter,}){
final _that = this;
switch (_that) {
case LoadWorkspace() when load != null:
return load(_that);case SetupStore() when create != null:
return create(_that);case EnterDesk() when enter != null:
return enter(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LaunchScreen screen)?  load,TResult Function( Setup data)?  create,TResult Function( Desk desk,  String amount)?  enter,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadWorkspace() when load != null:
return load(_that.screen);case SetupStore() when create != null:
return create(_that.data);case EnterDesk() when enter != null:
return enter(_that.desk,_that.amount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LaunchScreen screen)  load,required TResult Function( Setup data)  create,required TResult Function( Desk desk,  String amount)  enter,}) {final _that = this;
switch (_that) {
case LoadWorkspace():
return load(_that.screen);case SetupStore():
return create(_that.data);case EnterDesk():
return enter(_that.desk,_that.amount);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LaunchScreen screen)?  load,TResult? Function( Setup data)?  create,TResult? Function( Desk desk,  String amount)?  enter,}) {final _that = this;
switch (_that) {
case LoadWorkspace() when load != null:
return load(_that.screen);case SetupStore() when create != null:
return create(_that.data);case EnterDesk() when enter != null:
return enter(_that.desk,_that.amount);case _:
  return null;

}
}

}

/// @nodoc


class LoadWorkspace implements LaunchEvent {
  const LoadWorkspace(this.screen);
  

 final  LaunchScreen screen;

/// Create a copy of LaunchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadWorkspaceCopyWith<LoadWorkspace> get copyWith => _$LoadWorkspaceCopyWithImpl<LoadWorkspace>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadWorkspace&&(identical(other.screen, screen) || other.screen == screen));
}


@override
int get hashCode => Object.hash(runtimeType,screen);

@override
String toString() {
  return 'LaunchEvent.load(screen: $screen)';
}


}

/// @nodoc
abstract mixin class $LoadWorkspaceCopyWith<$Res> implements $LaunchEventCopyWith<$Res> {
  factory $LoadWorkspaceCopyWith(LoadWorkspace value, $Res Function(LoadWorkspace) _then) = _$LoadWorkspaceCopyWithImpl;
@useResult
$Res call({
 LaunchScreen screen
});




}
/// @nodoc
class _$LoadWorkspaceCopyWithImpl<$Res>
    implements $LoadWorkspaceCopyWith<$Res> {
  _$LoadWorkspaceCopyWithImpl(this._self, this._then);

  final LoadWorkspace _self;
  final $Res Function(LoadWorkspace) _then;

/// Create a copy of LaunchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? screen = null,}) {
  return _then(LoadWorkspace(
null == screen ? _self.screen : screen // ignore: cast_nullable_to_non_nullable
as LaunchScreen,
  ));
}


}

/// @nodoc


class SetupStore implements LaunchEvent {
  const SetupStore(this.data);
  

 final  Setup data;

/// Create a copy of LaunchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SetupStoreCopyWith<SetupStore> get copyWith => _$SetupStoreCopyWithImpl<SetupStore>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SetupStore&&(identical(other.data, data) || other.data == data));
}


@override
int get hashCode => Object.hash(runtimeType,data);

@override
String toString() {
  return 'LaunchEvent.create(data: $data)';
}


}

/// @nodoc
abstract mixin class $SetupStoreCopyWith<$Res> implements $LaunchEventCopyWith<$Res> {
  factory $SetupStoreCopyWith(SetupStore value, $Res Function(SetupStore) _then) = _$SetupStoreCopyWithImpl;
@useResult
$Res call({
 Setup data
});




}
/// @nodoc
class _$SetupStoreCopyWithImpl<$Res>
    implements $SetupStoreCopyWith<$Res> {
  _$SetupStoreCopyWithImpl(this._self, this._then);

  final SetupStore _self;
  final $Res Function(SetupStore) _then;

/// Create a copy of LaunchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? data = null,}) {
  return _then(SetupStore(
null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Setup,
  ));
}


}

/// @nodoc


class EnterDesk implements LaunchEvent {
  const EnterDesk(this.desk, this.amount);
  

 final  Desk desk;
 final  String amount;

/// Create a copy of LaunchEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnterDeskCopyWith<EnterDesk> get copyWith => _$EnterDeskCopyWithImpl<EnterDesk>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnterDesk&&(identical(other.desk, desk) || other.desk == desk)&&(identical(other.amount, amount) || other.amount == amount));
}


@override
int get hashCode => Object.hash(runtimeType,desk,amount);

@override
String toString() {
  return 'LaunchEvent.enter(desk: $desk, amount: $amount)';
}


}

/// @nodoc
abstract mixin class $EnterDeskCopyWith<$Res> implements $LaunchEventCopyWith<$Res> {
  factory $EnterDeskCopyWith(EnterDesk value, $Res Function(EnterDesk) _then) = _$EnterDeskCopyWithImpl;
@useResult
$Res call({
 Desk desk, String amount
});




}
/// @nodoc
class _$EnterDeskCopyWithImpl<$Res>
    implements $EnterDeskCopyWith<$Res> {
  _$EnterDeskCopyWithImpl(this._self, this._then);

  final EnterDesk _self;
  final $Res Function(EnterDesk) _then;

/// Create a copy of LaunchEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? desk = null,Object? amount = null,}) {
  return _then(EnterDesk(
null == desk ? _self.desk : desk // ignore: cast_nullable_to_non_nullable
as Desk,null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$LaunchState {

 Workspace? get workspace; bool get busy; bool get wizard; int? get shift; LaunchIssue? get error;
/// Create a copy of LaunchState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LaunchStateCopyWith<LaunchState> get copyWith => _$LaunchStateCopyWithImpl<LaunchState>(this as LaunchState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LaunchState&&(identical(other.workspace, workspace) || other.workspace == workspace)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.wizard, wizard) || other.wizard == wizard)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,workspace,busy,wizard,shift,error);

@override
String toString() {
  return 'LaunchState(workspace: $workspace, busy: $busy, wizard: $wizard, shift: $shift, error: $error)';
}


}

/// @nodoc
abstract mixin class $LaunchStateCopyWith<$Res>  {
  factory $LaunchStateCopyWith(LaunchState value, $Res Function(LaunchState) _then) = _$LaunchStateCopyWithImpl;
@useResult
$Res call({
 Workspace? workspace, bool busy, bool wizard, int? shift, LaunchIssue? error
});




}
/// @nodoc
class _$LaunchStateCopyWithImpl<$Res>
    implements $LaunchStateCopyWith<$Res> {
  _$LaunchStateCopyWithImpl(this._self, this._then);

  final LaunchState _self;
  final $Res Function(LaunchState) _then;

/// Create a copy of LaunchState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workspace = freezed,Object? busy = null,Object? wizard = null,Object? shift = freezed,Object? error = freezed,}) {
  return _then(_self.copyWith(
workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as Workspace?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,wizard: null == wizard ? _self.wizard : wizard // ignore: cast_nullable_to_non_nullable
as bool,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as LaunchIssue?,
  ));
}

}


/// Adds pattern-matching-related methods to [LaunchState].
extension LaunchStatePatterns on LaunchState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LaunchState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LaunchState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LaunchState value)  $default,){
final _that = this;
switch (_that) {
case _LaunchState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LaunchState value)?  $default,){
final _that = this;
switch (_that) {
case _LaunchState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Workspace? workspace,  bool busy,  bool wizard,  int? shift,  LaunchIssue? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LaunchState() when $default != null:
return $default(_that.workspace,_that.busy,_that.wizard,_that.shift,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Workspace? workspace,  bool busy,  bool wizard,  int? shift,  LaunchIssue? error)  $default,) {final _that = this;
switch (_that) {
case _LaunchState():
return $default(_that.workspace,_that.busy,_that.wizard,_that.shift,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Workspace? workspace,  bool busy,  bool wizard,  int? shift,  LaunchIssue? error)?  $default,) {final _that = this;
switch (_that) {
case _LaunchState() when $default != null:
return $default(_that.workspace,_that.busy,_that.wizard,_that.shift,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _LaunchState implements LaunchState {
  const _LaunchState({this.workspace, this.busy = true, this.wizard = false, this.shift, this.error});
  

@override final  Workspace? workspace;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool wizard;
@override final  int? shift;
@override final  LaunchIssue? error;

/// Create a copy of LaunchState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LaunchStateCopyWith<_LaunchState> get copyWith => __$LaunchStateCopyWithImpl<_LaunchState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LaunchState&&(identical(other.workspace, workspace) || other.workspace == workspace)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.wizard, wizard) || other.wizard == wizard)&&(identical(other.shift, shift) || other.shift == shift)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,workspace,busy,wizard,shift,error);

@override
String toString() {
  return 'LaunchState(workspace: $workspace, busy: $busy, wizard: $wizard, shift: $shift, error: $error)';
}


}

/// @nodoc
abstract mixin class _$LaunchStateCopyWith<$Res> implements $LaunchStateCopyWith<$Res> {
  factory _$LaunchStateCopyWith(_LaunchState value, $Res Function(_LaunchState) _then) = __$LaunchStateCopyWithImpl;
@override @useResult
$Res call({
 Workspace? workspace, bool busy, bool wizard, int? shift, LaunchIssue? error
});




}
/// @nodoc
class __$LaunchStateCopyWithImpl<$Res>
    implements _$LaunchStateCopyWith<$Res> {
  __$LaunchStateCopyWithImpl(this._self, this._then);

  final _LaunchState _self;
  final $Res Function(_LaunchState) _then;

/// Create a copy of LaunchState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workspace = freezed,Object? busy = null,Object? wizard = null,Object? shift = freezed,Object? error = freezed,}) {
  return _then(_LaunchState(
workspace: freezed == workspace ? _self.workspace : workspace // ignore: cast_nullable_to_non_nullable
as Workspace?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,wizard: null == wizard ? _self.wizard : wizard // ignore: cast_nullable_to_non_nullable
as bool,shift: freezed == shift ? _self.shift : shift // ignore: cast_nullable_to_non_nullable
as int?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as LaunchIssue?,
  ));
}


}

// dart format on
