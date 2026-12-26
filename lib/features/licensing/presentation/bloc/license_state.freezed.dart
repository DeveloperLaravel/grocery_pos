// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'license_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LicenseState {

 LicenseStatus get status; LicenseEntity? get license; List<LicenseDeviceEntity> get devices; bool get deviceDisabled; String? get message;
/// Create a copy of LicenseState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LicenseStateCopyWith<LicenseState> get copyWith => _$LicenseStateCopyWithImpl<LicenseState>(this as LicenseState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LicenseState&&(identical(other.status, status) || other.status == status)&&(identical(other.license, license) || other.license == license)&&const DeepCollectionEquality().equals(other.devices, devices)&&(identical(other.deviceDisabled, deviceDisabled) || other.deviceDisabled == deviceDisabled)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,license,const DeepCollectionEquality().hash(devices),deviceDisabled,message);

@override
String toString() {
  return 'LicenseState(status: $status, license: $license, devices: $devices, deviceDisabled: $deviceDisabled, message: $message)';
}


}

/// @nodoc
abstract mixin class $LicenseStateCopyWith<$Res>  {
  factory $LicenseStateCopyWith(LicenseState value, $Res Function(LicenseState) _then) = _$LicenseStateCopyWithImpl;
@useResult
$Res call({
 LicenseStatus status, LicenseEntity? license, List<LicenseDeviceEntity> devices, bool deviceDisabled, String? message
});




}
/// @nodoc
class _$LicenseStateCopyWithImpl<$Res>
    implements $LicenseStateCopyWith<$Res> {
  _$LicenseStateCopyWithImpl(this._self, this._then);

  final LicenseState _self;
  final $Res Function(LicenseState) _then;

/// Create a copy of LicenseState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? license = freezed,Object? devices = null,Object? deviceDisabled = null,Object? message = freezed,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LicenseStatus,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as LicenseEntity?,devices: null == devices ? _self.devices : devices // ignore: cast_nullable_to_non_nullable
as List<LicenseDeviceEntity>,deviceDisabled: null == deviceDisabled ? _self.deviceDisabled : deviceDisabled // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LicenseState].
extension LicenseStatePatterns on LicenseState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LicenseState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LicenseState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LicenseState value)  $default,){
final _that = this;
switch (_that) {
case _LicenseState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LicenseState value)?  $default,){
final _that = this;
switch (_that) {
case _LicenseState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LicenseStatus status,  LicenseEntity? license,  List<LicenseDeviceEntity> devices,  bool deviceDisabled,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LicenseState() when $default != null:
return $default(_that.status,_that.license,_that.devices,_that.deviceDisabled,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LicenseStatus status,  LicenseEntity? license,  List<LicenseDeviceEntity> devices,  bool deviceDisabled,  String? message)  $default,) {final _that = this;
switch (_that) {
case _LicenseState():
return $default(_that.status,_that.license,_that.devices,_that.deviceDisabled,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LicenseStatus status,  LicenseEntity? license,  List<LicenseDeviceEntity> devices,  bool deviceDisabled,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _LicenseState() when $default != null:
return $default(_that.status,_that.license,_that.devices,_that.deviceDisabled,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _LicenseState implements LicenseState {
  const _LicenseState({this.status = LicenseStatus.initial, this.license, final  List<LicenseDeviceEntity> devices = const <LicenseDeviceEntity>[], this.deviceDisabled = false, this.message}): _devices = devices;
  

@override@JsonKey() final  LicenseStatus status;
@override final  LicenseEntity? license;
 final  List<LicenseDeviceEntity> _devices;
@override@JsonKey() List<LicenseDeviceEntity> get devices {
  if (_devices is EqualUnmodifiableListView) return _devices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_devices);
}

@override@JsonKey() final  bool deviceDisabled;
@override final  String? message;

/// Create a copy of LicenseState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LicenseStateCopyWith<_LicenseState> get copyWith => __$LicenseStateCopyWithImpl<_LicenseState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LicenseState&&(identical(other.status, status) || other.status == status)&&(identical(other.license, license) || other.license == license)&&const DeepCollectionEquality().equals(other._devices, _devices)&&(identical(other.deviceDisabled, deviceDisabled) || other.deviceDisabled == deviceDisabled)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,status,license,const DeepCollectionEquality().hash(_devices),deviceDisabled,message);

@override
String toString() {
  return 'LicenseState(status: $status, license: $license, devices: $devices, deviceDisabled: $deviceDisabled, message: $message)';
}


}

/// @nodoc
abstract mixin class _$LicenseStateCopyWith<$Res> implements $LicenseStateCopyWith<$Res> {
  factory _$LicenseStateCopyWith(_LicenseState value, $Res Function(_LicenseState) _then) = __$LicenseStateCopyWithImpl;
@override @useResult
$Res call({
 LicenseStatus status, LicenseEntity? license, List<LicenseDeviceEntity> devices, bool deviceDisabled, String? message
});




}
/// @nodoc
class __$LicenseStateCopyWithImpl<$Res>
    implements _$LicenseStateCopyWith<$Res> {
  __$LicenseStateCopyWithImpl(this._self, this._then);

  final _LicenseState _self;
  final $Res Function(_LicenseState) _then;

/// Create a copy of LicenseState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? license = freezed,Object? devices = null,Object? deviceDisabled = null,Object? message = freezed,}) {
  return _then(_LicenseState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LicenseStatus,license: freezed == license ? _self.license : license // ignore: cast_nullable_to_non_nullable
as LicenseEntity?,devices: null == devices ? _self._devices : devices // ignore: cast_nullable_to_non_nullable
as List<LicenseDeviceEntity>,deviceDisabled: null == deviceDisabled ? _self.deviceDisabled : deviceDisabled // ignore: cast_nullable_to_non_nullable
as bool,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
