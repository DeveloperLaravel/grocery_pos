// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'license_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LicenseEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LicenseEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LicenseEvent()';
}


}

/// @nodoc
class $LicenseEventCopyWith<$Res>  {
$LicenseEventCopyWith(LicenseEvent _, $Res Function(LicenseEvent) __);
}


/// Adds pattern-matching-related methods to [LicenseEvent].
extension LicenseEventPatterns on LicenseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadDevices value)?  devices,TResult Function( DisableDevice value)?  disable,TResult Function( LoadLicense value)?  load,TResult Function( ValidateCurrentLicense value)?  validate,TResult Function( ImportLicense value)?  file,TResult Function( RequestLicense value)?  online,TResult Function( RequestRenewal value)?  renew,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadDevices() when devices != null:
return devices(_that);case DisableDevice() when disable != null:
return disable(_that);case LoadLicense() when load != null:
return load(_that);case ValidateCurrentLicense() when validate != null:
return validate(_that);case ImportLicense() when file != null:
return file(_that);case RequestLicense() when online != null:
return online(_that);case RequestRenewal() when renew != null:
return renew(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadDevices value)  devices,required TResult Function( DisableDevice value)  disable,required TResult Function( LoadLicense value)  load,required TResult Function( ValidateCurrentLicense value)  validate,required TResult Function( ImportLicense value)  file,required TResult Function( RequestLicense value)  online,required TResult Function( RequestRenewal value)  renew,}){
final _that = this;
switch (_that) {
case LoadDevices():
return devices(_that);case DisableDevice():
return disable(_that);case LoadLicense():
return load(_that);case ValidateCurrentLicense():
return validate(_that);case ImportLicense():
return file(_that);case RequestLicense():
return online(_that);case RequestRenewal():
return renew(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadDevices value)?  devices,TResult? Function( DisableDevice value)?  disable,TResult? Function( LoadLicense value)?  load,TResult? Function( ValidateCurrentLicense value)?  validate,TResult? Function( ImportLicense value)?  file,TResult? Function( RequestLicense value)?  online,TResult? Function( RequestRenewal value)?  renew,}){
final _that = this;
switch (_that) {
case LoadDevices() when devices != null:
return devices(_that);case DisableDevice() when disable != null:
return disable(_that);case LoadLicense() when load != null:
return load(_that);case ValidateCurrentLicense() when validate != null:
return validate(_that);case ImportLicense() when file != null:
return file(_that);case RequestLicense() when online != null:
return online(_that);case RequestRenewal() when renew != null:
return renew(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  devices,TResult Function( int deviceId)?  disable,TResult Function()?  load,TResult Function()?  validate,TResult Function( List<int> bytes)?  file,TResult Function( String key)?  online,TResult Function()?  renew,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadDevices() when devices != null:
return devices();case DisableDevice() when disable != null:
return disable(_that.deviceId);case LoadLicense() when load != null:
return load();case ValidateCurrentLicense() when validate != null:
return validate();case ImportLicense() when file != null:
return file(_that.bytes);case RequestLicense() when online != null:
return online(_that.key);case RequestRenewal() when renew != null:
return renew();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  devices,required TResult Function( int deviceId)  disable,required TResult Function()  load,required TResult Function()  validate,required TResult Function( List<int> bytes)  file,required TResult Function( String key)  online,required TResult Function()  renew,}) {final _that = this;
switch (_that) {
case LoadDevices():
return devices();case DisableDevice():
return disable(_that.deviceId);case LoadLicense():
return load();case ValidateCurrentLicense():
return validate();case ImportLicense():
return file(_that.bytes);case RequestLicense():
return online(_that.key);case RequestRenewal():
return renew();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  devices,TResult? Function( int deviceId)?  disable,TResult? Function()?  load,TResult? Function()?  validate,TResult? Function( List<int> bytes)?  file,TResult? Function( String key)?  online,TResult? Function()?  renew,}) {final _that = this;
switch (_that) {
case LoadDevices() when devices != null:
return devices();case DisableDevice() when disable != null:
return disable(_that.deviceId);case LoadLicense() when load != null:
return load();case ValidateCurrentLicense() when validate != null:
return validate();case ImportLicense() when file != null:
return file(_that.bytes);case RequestLicense() when online != null:
return online(_that.key);case RequestRenewal() when renew != null:
return renew();case _:
  return null;

}
}

}

/// @nodoc


class LoadDevices implements LicenseEvent {
  const LoadDevices();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadDevices);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LicenseEvent.devices()';
}


}




/// @nodoc


class DisableDevice implements LicenseEvent {
  const DisableDevice(this.deviceId);
  

 final  int deviceId;

/// Create a copy of LicenseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisableDeviceCopyWith<DisableDevice> get copyWith => _$DisableDeviceCopyWithImpl<DisableDevice>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisableDevice&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId));
}


@override
int get hashCode => Object.hash(runtimeType,deviceId);

@override
String toString() {
  return 'LicenseEvent.disable(deviceId: $deviceId)';
}


}

/// @nodoc
abstract mixin class $DisableDeviceCopyWith<$Res> implements $LicenseEventCopyWith<$Res> {
  factory $DisableDeviceCopyWith(DisableDevice value, $Res Function(DisableDevice) _then) = _$DisableDeviceCopyWithImpl;
@useResult
$Res call({
 int deviceId
});




}
/// @nodoc
class _$DisableDeviceCopyWithImpl<$Res>
    implements $DisableDeviceCopyWith<$Res> {
  _$DisableDeviceCopyWithImpl(this._self, this._then);

  final DisableDevice _self;
  final $Res Function(DisableDevice) _then;

/// Create a copy of LicenseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? deviceId = null,}) {
  return _then(DisableDevice(
null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class LoadLicense implements LicenseEvent {
  const LoadLicense();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadLicense);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LicenseEvent.load()';
}


}




/// @nodoc


class ValidateCurrentLicense implements LicenseEvent {
  const ValidateCurrentLicense();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ValidateCurrentLicense);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LicenseEvent.validate()';
}


}




/// @nodoc


class ImportLicense implements LicenseEvent {
  const ImportLicense(final  List<int> bytes): _bytes = bytes;
  

 final  List<int> _bytes;
 List<int> get bytes {
  if (_bytes is EqualUnmodifiableListView) return _bytes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bytes);
}


/// Create a copy of LicenseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportLicenseCopyWith<ImportLicense> get copyWith => _$ImportLicenseCopyWithImpl<ImportLicense>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportLicense&&const DeepCollectionEquality().equals(other._bytes, _bytes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_bytes));

@override
String toString() {
  return 'LicenseEvent.file(bytes: $bytes)';
}


}

/// @nodoc
abstract mixin class $ImportLicenseCopyWith<$Res> implements $LicenseEventCopyWith<$Res> {
  factory $ImportLicenseCopyWith(ImportLicense value, $Res Function(ImportLicense) _then) = _$ImportLicenseCopyWithImpl;
@useResult
$Res call({
 List<int> bytes
});




}
/// @nodoc
class _$ImportLicenseCopyWithImpl<$Res>
    implements $ImportLicenseCopyWith<$Res> {
  _$ImportLicenseCopyWithImpl(this._self, this._then);

  final ImportLicense _self;
  final $Res Function(ImportLicense) _then;

/// Create a copy of LicenseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? bytes = null,}) {
  return _then(ImportLicense(
null == bytes ? _self._bytes : bytes // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}

/// @nodoc


class RequestLicense implements LicenseEvent {
  const RequestLicense(this.key);
  

 final  String key;

/// Create a copy of LicenseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RequestLicenseCopyWith<RequestLicense> get copyWith => _$RequestLicenseCopyWithImpl<RequestLicense>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestLicense&&(identical(other.key, key) || other.key == key));
}


@override
int get hashCode => Object.hash(runtimeType,key);

@override
String toString() {
  return 'LicenseEvent.online(key: $key)';
}


}

/// @nodoc
abstract mixin class $RequestLicenseCopyWith<$Res> implements $LicenseEventCopyWith<$Res> {
  factory $RequestLicenseCopyWith(RequestLicense value, $Res Function(RequestLicense) _then) = _$RequestLicenseCopyWithImpl;
@useResult
$Res call({
 String key
});




}
/// @nodoc
class _$RequestLicenseCopyWithImpl<$Res>
    implements $RequestLicenseCopyWith<$Res> {
  _$RequestLicenseCopyWithImpl(this._self, this._then);

  final RequestLicense _self;
  final $Res Function(RequestLicense) _then;

/// Create a copy of LicenseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,}) {
  return _then(RequestLicense(
null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RequestRenewal implements LicenseEvent {
  const RequestRenewal();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RequestRenewal);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LicenseEvent.renew()';
}


}




// dart format on
