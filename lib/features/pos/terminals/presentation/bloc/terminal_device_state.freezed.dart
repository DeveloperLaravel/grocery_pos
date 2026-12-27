// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'terminal_device_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TerminalDeviceState {

 bool get loading; TerminalDevice? get device; String? get message; bool get blocked;
/// Create a copy of TerminalDeviceState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TerminalDeviceStateCopyWith<TerminalDeviceState> get copyWith => _$TerminalDeviceStateCopyWithImpl<TerminalDeviceState>(this as TerminalDeviceState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TerminalDeviceState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.device, device) || other.device == device)&&(identical(other.message, message) || other.message == message)&&(identical(other.blocked, blocked) || other.blocked == blocked));
}


@override
int get hashCode => Object.hash(runtimeType,loading,device,message,blocked);

@override
String toString() {
  return 'TerminalDeviceState(loading: $loading, device: $device, message: $message, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class $TerminalDeviceStateCopyWith<$Res>  {
  factory $TerminalDeviceStateCopyWith(TerminalDeviceState value, $Res Function(TerminalDeviceState) _then) = _$TerminalDeviceStateCopyWithImpl;
@useResult
$Res call({
 bool loading, TerminalDevice? device, String? message, bool blocked
});




}
/// @nodoc
class _$TerminalDeviceStateCopyWithImpl<$Res>
    implements $TerminalDeviceStateCopyWith<$Res> {
  _$TerminalDeviceStateCopyWithImpl(this._self, this._then);

  final TerminalDeviceState _self;
  final $Res Function(TerminalDeviceState) _then;

/// Create a copy of TerminalDeviceState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? device = freezed,Object? message = freezed,Object? blocked = null,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as TerminalDevice?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TerminalDeviceState].
extension TerminalDeviceStatePatterns on TerminalDeviceState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TerminalDeviceState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TerminalDeviceState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TerminalDeviceState value)  $default,){
final _that = this;
switch (_that) {
case _TerminalDeviceState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TerminalDeviceState value)?  $default,){
final _that = this;
switch (_that) {
case _TerminalDeviceState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  TerminalDevice? device,  String? message,  bool blocked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TerminalDeviceState() when $default != null:
return $default(_that.loading,_that.device,_that.message,_that.blocked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  TerminalDevice? device,  String? message,  bool blocked)  $default,) {final _that = this;
switch (_that) {
case _TerminalDeviceState():
return $default(_that.loading,_that.device,_that.message,_that.blocked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  TerminalDevice? device,  String? message,  bool blocked)?  $default,) {final _that = this;
switch (_that) {
case _TerminalDeviceState() when $default != null:
return $default(_that.loading,_that.device,_that.message,_that.blocked);case _:
  return null;

}
}

}

/// @nodoc


class _TerminalDeviceState implements TerminalDeviceState {
  const _TerminalDeviceState({this.loading = false, this.device, this.message, this.blocked = false});
  

@override@JsonKey() final  bool loading;
@override final  TerminalDevice? device;
@override final  String? message;
@override@JsonKey() final  bool blocked;

/// Create a copy of TerminalDeviceState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TerminalDeviceStateCopyWith<_TerminalDeviceState> get copyWith => __$TerminalDeviceStateCopyWithImpl<_TerminalDeviceState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TerminalDeviceState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.device, device) || other.device == device)&&(identical(other.message, message) || other.message == message)&&(identical(other.blocked, blocked) || other.blocked == blocked));
}


@override
int get hashCode => Object.hash(runtimeType,loading,device,message,blocked);

@override
String toString() {
  return 'TerminalDeviceState(loading: $loading, device: $device, message: $message, blocked: $blocked)';
}


}

/// @nodoc
abstract mixin class _$TerminalDeviceStateCopyWith<$Res> implements $TerminalDeviceStateCopyWith<$Res> {
  factory _$TerminalDeviceStateCopyWith(_TerminalDeviceState value, $Res Function(_TerminalDeviceState) _then) = __$TerminalDeviceStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, TerminalDevice? device, String? message, bool blocked
});




}
/// @nodoc
class __$TerminalDeviceStateCopyWithImpl<$Res>
    implements _$TerminalDeviceStateCopyWith<$Res> {
  __$TerminalDeviceStateCopyWithImpl(this._self, this._then);

  final _TerminalDeviceState _self;
  final $Res Function(_TerminalDeviceState) _then;

/// Create a copy of TerminalDeviceState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? device = freezed,Object? message = freezed,Object? blocked = null,}) {
  return _then(_TerminalDeviceState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,device: freezed == device ? _self.device : device // ignore: cast_nullable_to_non_nullable
as TerminalDevice?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,blocked: null == blocked ? _self.blocked : blocked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
