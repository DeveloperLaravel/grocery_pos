// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffAuthEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffAuthEvent);
}


@override
int get hashCode => runtimeType.hashCode;



}

/// @nodoc
class $StaffAuthEventCopyWith<$Res>  {
$StaffAuthEventCopyWith(StaffAuthEvent _, $Res Function(StaffAuthEvent) __);
}


/// Adds pattern-matching-related methods to [StaffAuthEvent].
extension StaffAuthEventPatterns on StaffAuthEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GetAuthStatus value)?  status,TResult Function( _Login value)?  login,TResult Function( _Logout value)?  logout,TResult Function( _CreateManager value)?  createManager,TResult Function( _ChangePassword value)?  changePassword,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetAuthStatus() when status != null:
return status(_that);case _Login() when login != null:
return login(_that);case _Logout() when logout != null:
return logout(_that);case _CreateManager() when createManager != null:
return createManager(_that);case _ChangePassword() when changePassword != null:
return changePassword(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GetAuthStatus value)  status,required TResult Function( _Login value)  login,required TResult Function( _Logout value)  logout,required TResult Function( _CreateManager value)  createManager,required TResult Function( _ChangePassword value)  changePassword,}){
final _that = this;
switch (_that) {
case _GetAuthStatus():
return status(_that);case _Login():
return login(_that);case _Logout():
return logout(_that);case _CreateManager():
return createManager(_that);case _ChangePassword():
return changePassword(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GetAuthStatus value)?  status,TResult? Function( _Login value)?  login,TResult? Function( _Logout value)?  logout,TResult? Function( _CreateManager value)?  createManager,TResult? Function( _ChangePassword value)?  changePassword,}){
final _that = this;
switch (_that) {
case _GetAuthStatus() when status != null:
return status(_that);case _Login() when login != null:
return login(_that);case _Logout() when logout != null:
return logout(_that);case _CreateManager() when createManager != null:
return createManager(_that);case _ChangePassword() when changePassword != null:
return changePassword(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  status,TResult Function( String name,  String password)?  login,TResult Function()?  logout,TResult Function( String name,  String password,  String confirmation)?  createManager,TResult Function( String password,  String next)?  changePassword,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetAuthStatus() when status != null:
return status();case _Login() when login != null:
return login(_that.name,_that.password);case _Logout() when logout != null:
return logout();case _CreateManager() when createManager != null:
return createManager(_that.name,_that.password,_that.confirmation);case _ChangePassword() when changePassword != null:
return changePassword(_that.password,_that.next);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  status,required TResult Function( String name,  String password)  login,required TResult Function()  logout,required TResult Function( String name,  String password,  String confirmation)  createManager,required TResult Function( String password,  String next)  changePassword,}) {final _that = this;
switch (_that) {
case _GetAuthStatus():
return status();case _Login():
return login(_that.name,_that.password);case _Logout():
return logout();case _CreateManager():
return createManager(_that.name,_that.password,_that.confirmation);case _ChangePassword():
return changePassword(_that.password,_that.next);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  status,TResult? Function( String name,  String password)?  login,TResult? Function()?  logout,TResult? Function( String name,  String password,  String confirmation)?  createManager,TResult? Function( String password,  String next)?  changePassword,}) {final _that = this;
switch (_that) {
case _GetAuthStatus() when status != null:
return status();case _Login() when login != null:
return login(_that.name,_that.password);case _Logout() when logout != null:
return logout();case _CreateManager() when createManager != null:
return createManager(_that.name,_that.password,_that.confirmation);case _ChangePassword() when changePassword != null:
return changePassword(_that.password,_that.next);case _:
  return null;

}
}

}

/// @nodoc


class _GetAuthStatus implements StaffAuthEvent {
  const _GetAuthStatus();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetAuthStatus);
}


@override
int get hashCode => runtimeType.hashCode;



}




/// @nodoc


class _Login implements StaffAuthEvent {
  const _Login(this.name, this.password);
  

 final  String name;
 final  String password;

/// Create a copy of StaffAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginCopyWith<_Login> get copyWith => __$LoginCopyWithImpl<_Login>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Login&&(identical(other.name, name) || other.name == name)&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,name,password);



}

/// @nodoc
abstract mixin class _$LoginCopyWith<$Res> implements $StaffAuthEventCopyWith<$Res> {
  factory _$LoginCopyWith(_Login value, $Res Function(_Login) _then) = __$LoginCopyWithImpl;
@useResult
$Res call({
 String name, String password
});




}
/// @nodoc
class __$LoginCopyWithImpl<$Res>
    implements _$LoginCopyWith<$Res> {
  __$LoginCopyWithImpl(this._self, this._then);

  final _Login _self;
  final $Res Function(_Login) _then;

/// Create a copy of StaffAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? password = null,}) {
  return _then(_Login(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Logout implements StaffAuthEvent {
  const _Logout();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Logout);
}


@override
int get hashCode => runtimeType.hashCode;



}




/// @nodoc


class _CreateManager implements StaffAuthEvent {
  const _CreateManager(this.name, this.password, this.confirmation);
  

 final  String name;
 final  String password;
 final  String confirmation;

/// Create a copy of StaffAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateManagerCopyWith<_CreateManager> get copyWith => __$CreateManagerCopyWithImpl<_CreateManager>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateManager&&(identical(other.name, name) || other.name == name)&&(identical(other.password, password) || other.password == password)&&(identical(other.confirmation, confirmation) || other.confirmation == confirmation));
}


@override
int get hashCode => Object.hash(runtimeType,name,password,confirmation);



}

/// @nodoc
abstract mixin class _$CreateManagerCopyWith<$Res> implements $StaffAuthEventCopyWith<$Res> {
  factory _$CreateManagerCopyWith(_CreateManager value, $Res Function(_CreateManager) _then) = __$CreateManagerCopyWithImpl;
@useResult
$Res call({
 String name, String password, String confirmation
});




}
/// @nodoc
class __$CreateManagerCopyWithImpl<$Res>
    implements _$CreateManagerCopyWith<$Res> {
  __$CreateManagerCopyWithImpl(this._self, this._then);

  final _CreateManager _self;
  final $Res Function(_CreateManager) _then;

/// Create a copy of StaffAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,Object? password = null,Object? confirmation = null,}) {
  return _then(_CreateManager(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,null == confirmation ? _self.confirmation : confirmation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ChangePassword implements StaffAuthEvent {
  const _ChangePassword(this.password, this.next);
  

 final  String password;
 final  String next;

/// Create a copy of StaffAuthEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChangePasswordCopyWith<_ChangePassword> get copyWith => __$ChangePasswordCopyWithImpl<_ChangePassword>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChangePassword&&(identical(other.password, password) || other.password == password)&&(identical(other.next, next) || other.next == next));
}


@override
int get hashCode => Object.hash(runtimeType,password,next);



}

/// @nodoc
abstract mixin class _$ChangePasswordCopyWith<$Res> implements $StaffAuthEventCopyWith<$Res> {
  factory _$ChangePasswordCopyWith(_ChangePassword value, $Res Function(_ChangePassword) _then) = __$ChangePasswordCopyWithImpl;
@useResult
$Res call({
 String password, String next
});




}
/// @nodoc
class __$ChangePasswordCopyWithImpl<$Res>
    implements _$ChangePasswordCopyWith<$Res> {
  __$ChangePasswordCopyWithImpl(this._self, this._then);

  final _ChangePassword _self;
  final $Res Function(_ChangePassword) _then;

/// Create a copy of StaffAuthEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,Object? next = null,}) {
  return _then(_ChangePassword(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$StaffAuthState {

 bool get busy; AuthStatus? get status; String? get error; String? get destination;
/// Create a copy of StaffAuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffAuthStateCopyWith<StaffAuthState> get copyWith => _$StaffAuthStateCopyWithImpl<StaffAuthState>(this as StaffAuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffAuthState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.destination, destination) || other.destination == destination));
}


@override
int get hashCode => Object.hash(runtimeType,busy,status,error,destination);

@override
String toString() {
  return 'StaffAuthState(busy: $busy, status: $status, error: $error, destination: $destination)';
}


}

/// @nodoc
abstract mixin class $StaffAuthStateCopyWith<$Res>  {
  factory $StaffAuthStateCopyWith(StaffAuthState value, $Res Function(StaffAuthState) _then) = _$StaffAuthStateCopyWithImpl;
@useResult
$Res call({
 bool busy, AuthStatus? status, String? error, String? destination
});




}
/// @nodoc
class _$StaffAuthStateCopyWithImpl<$Res>
    implements $StaffAuthStateCopyWith<$Res> {
  _$StaffAuthStateCopyWithImpl(this._self, this._then);

  final StaffAuthState _self;
  final $Res Function(StaffAuthState) _then;

/// Create a copy of StaffAuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? status = freezed,Object? error = freezed,Object? destination = freezed,}) {
  return _then(_self.copyWith(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffAuthState].
extension StaffAuthStatePatterns on StaffAuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ready value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ready() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ready value)  $default,){
final _that = this;
switch (_that) {
case _Ready():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ready value)?  $default,){
final _that = this;
switch (_that) {
case _Ready() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  AuthStatus? status,  String? error,  String? destination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ready() when $default != null:
return $default(_that.busy,_that.status,_that.error,_that.destination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  AuthStatus? status,  String? error,  String? destination)  $default,) {final _that = this;
switch (_that) {
case _Ready():
return $default(_that.busy,_that.status,_that.error,_that.destination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  AuthStatus? status,  String? error,  String? destination)?  $default,) {final _that = this;
switch (_that) {
case _Ready() when $default != null:
return $default(_that.busy,_that.status,_that.error,_that.destination);case _:
  return null;

}
}

}

/// @nodoc


class _Ready implements StaffAuthState {
  const _Ready({this.busy = false, this.status, this.error, this.destination});
  

@override@JsonKey() final  bool busy;
@override final  AuthStatus? status;
@override final  String? error;
@override final  String? destination;

/// Create a copy of StaffAuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error)&&(identical(other.destination, destination) || other.destination == destination));
}


@override
int get hashCode => Object.hash(runtimeType,busy,status,error,destination);

@override
String toString() {
  return 'StaffAuthState(busy: $busy, status: $status, error: $error, destination: $destination)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $StaffAuthStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@override @useResult
$Res call({
 bool busy, AuthStatus? status, String? error, String? destination
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of StaffAuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? status = freezed,Object? error = freezed,Object? destination = freezed,}) {
  return _then(_Ready(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AuthStatus?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
