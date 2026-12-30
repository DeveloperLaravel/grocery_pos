// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'developer_activation_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeveloperActivationState {

 String? get fingerprint; String? get error; bool get busy; bool get activated;
/// Create a copy of DeveloperActivationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeveloperActivationStateCopyWith<DeveloperActivationState> get copyWith => _$DeveloperActivationStateCopyWithImpl<DeveloperActivationState>(this as DeveloperActivationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeveloperActivationState&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint)&&(identical(other.error, error) || other.error == error)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.activated, activated) || other.activated == activated));
}


@override
int get hashCode => Object.hash(runtimeType,fingerprint,error,busy,activated);

@override
String toString() {
  return 'DeveloperActivationState(fingerprint: $fingerprint, error: $error, busy: $busy, activated: $activated)';
}


}

/// @nodoc
abstract mixin class $DeveloperActivationStateCopyWith<$Res>  {
  factory $DeveloperActivationStateCopyWith(DeveloperActivationState value, $Res Function(DeveloperActivationState) _then) = _$DeveloperActivationStateCopyWithImpl;
@useResult
$Res call({
 String? fingerprint, String? error, bool busy, bool activated
});




}
/// @nodoc
class _$DeveloperActivationStateCopyWithImpl<$Res>
    implements $DeveloperActivationStateCopyWith<$Res> {
  _$DeveloperActivationStateCopyWithImpl(this._self, this._then);

  final DeveloperActivationState _self;
  final $Res Function(DeveloperActivationState) _then;

/// Create a copy of DeveloperActivationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fingerprint = freezed,Object? error = freezed,Object? busy = null,Object? activated = null,}) {
  return _then(_self.copyWith(
fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,activated: null == activated ? _self.activated : activated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DeveloperActivationState].
extension DeveloperActivationStatePatterns on DeveloperActivationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeveloperActivationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeveloperActivationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeveloperActivationState value)  $default,){
final _that = this;
switch (_that) {
case _DeveloperActivationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeveloperActivationState value)?  $default,){
final _that = this;
switch (_that) {
case _DeveloperActivationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? fingerprint,  String? error,  bool busy,  bool activated)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeveloperActivationState() when $default != null:
return $default(_that.fingerprint,_that.error,_that.busy,_that.activated);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? fingerprint,  String? error,  bool busy,  bool activated)  $default,) {final _that = this;
switch (_that) {
case _DeveloperActivationState():
return $default(_that.fingerprint,_that.error,_that.busy,_that.activated);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? fingerprint,  String? error,  bool busy,  bool activated)?  $default,) {final _that = this;
switch (_that) {
case _DeveloperActivationState() when $default != null:
return $default(_that.fingerprint,_that.error,_that.busy,_that.activated);case _:
  return null;

}
}

}

/// @nodoc


class _DeveloperActivationState implements DeveloperActivationState {
  const _DeveloperActivationState({this.fingerprint, this.error, this.busy = false, this.activated = false});
  

@override final  String? fingerprint;
@override final  String? error;
@override@JsonKey() final  bool busy;
@override@JsonKey() final  bool activated;

/// Create a copy of DeveloperActivationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeveloperActivationStateCopyWith<_DeveloperActivationState> get copyWith => __$DeveloperActivationStateCopyWithImpl<_DeveloperActivationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeveloperActivationState&&(identical(other.fingerprint, fingerprint) || other.fingerprint == fingerprint)&&(identical(other.error, error) || other.error == error)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.activated, activated) || other.activated == activated));
}


@override
int get hashCode => Object.hash(runtimeType,fingerprint,error,busy,activated);

@override
String toString() {
  return 'DeveloperActivationState(fingerprint: $fingerprint, error: $error, busy: $busy, activated: $activated)';
}


}

/// @nodoc
abstract mixin class _$DeveloperActivationStateCopyWith<$Res> implements $DeveloperActivationStateCopyWith<$Res> {
  factory _$DeveloperActivationStateCopyWith(_DeveloperActivationState value, $Res Function(_DeveloperActivationState) _then) = __$DeveloperActivationStateCopyWithImpl;
@override @useResult
$Res call({
 String? fingerprint, String? error, bool busy, bool activated
});




}
/// @nodoc
class __$DeveloperActivationStateCopyWithImpl<$Res>
    implements _$DeveloperActivationStateCopyWith<$Res> {
  __$DeveloperActivationStateCopyWithImpl(this._self, this._then);

  final _DeveloperActivationState _self;
  final $Res Function(_DeveloperActivationState) _then;

/// Create a copy of DeveloperActivationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fingerprint = freezed,Object? error = freezed,Object? busy = null,Object? activated = null,}) {
  return _then(_DeveloperActivationState(
fingerprint: freezed == fingerprint ? _self.fingerprint : fingerprint // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,activated: null == activated ? _self.activated : activated // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
