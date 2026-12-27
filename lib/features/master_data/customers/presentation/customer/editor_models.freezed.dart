// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'editor_models.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SaveCustomerProfile {

 int? get id; String get name; String get phone; bool get credit; String get limit;
/// Create a copy of SaveCustomerProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SaveCustomerProfileCopyWith<SaveCustomerProfile> get copyWith => _$SaveCustomerProfileCopyWithImpl<SaveCustomerProfile>(this as SaveCustomerProfile, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SaveCustomerProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,phone,credit,limit);

@override
String toString() {
  return 'SaveCustomerProfile(id: $id, name: $name, phone: $phone, credit: $credit, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $SaveCustomerProfileCopyWith<$Res>  {
  factory $SaveCustomerProfileCopyWith(SaveCustomerProfile value, $Res Function(SaveCustomerProfile) _then) = _$SaveCustomerProfileCopyWithImpl;
@useResult
$Res call({
 int? id, String name, String phone, bool credit, String limit
});




}
/// @nodoc
class _$SaveCustomerProfileCopyWithImpl<$Res>
    implements $SaveCustomerProfileCopyWith<$Res> {
  _$SaveCustomerProfileCopyWithImpl(this._self, this._then);

  final SaveCustomerProfile _self;
  final $Res Function(SaveCustomerProfile) _then;

/// Create a copy of SaveCustomerProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? name = null,Object? phone = null,Object? credit = null,Object? limit = null,}) {
  return _then(_self.copyWith(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SaveCustomerProfile].
extension SaveCustomerProfilePatterns on SaveCustomerProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SaveCustomerProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SaveCustomerProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SaveCustomerProfile value)  $default,){
final _that = this;
switch (_that) {
case _SaveCustomerProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SaveCustomerProfile value)?  $default,){
final _that = this;
switch (_that) {
case _SaveCustomerProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String name,  String phone,  bool credit,  String limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SaveCustomerProfile() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.credit,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String name,  String phone,  bool credit,  String limit)  $default,) {final _that = this;
switch (_that) {
case _SaveCustomerProfile():
return $default(_that.id,_that.name,_that.phone,_that.credit,_that.limit);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String name,  String phone,  bool credit,  String limit)?  $default,) {final _that = this;
switch (_that) {
case _SaveCustomerProfile() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.credit,_that.limit);case _:
  return null;

}
}

}

/// @nodoc


class _SaveCustomerProfile implements SaveCustomerProfile {
  const _SaveCustomerProfile({this.id, required this.name, required this.phone, required this.credit, required this.limit});
  

@override final  int? id;
@override final  String name;
@override final  String phone;
@override final  bool credit;
@override final  String limit;

/// Create a copy of SaveCustomerProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SaveCustomerProfileCopyWith<_SaveCustomerProfile> get copyWith => __$SaveCustomerProfileCopyWithImpl<_SaveCustomerProfile>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SaveCustomerProfile&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.credit, credit) || other.credit == credit)&&(identical(other.limit, limit) || other.limit == limit));
}


@override
int get hashCode => Object.hash(runtimeType,id,name,phone,credit,limit);

@override
String toString() {
  return 'SaveCustomerProfile(id: $id, name: $name, phone: $phone, credit: $credit, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$SaveCustomerProfileCopyWith<$Res> implements $SaveCustomerProfileCopyWith<$Res> {
  factory _$SaveCustomerProfileCopyWith(_SaveCustomerProfile value, $Res Function(_SaveCustomerProfile) _then) = __$SaveCustomerProfileCopyWithImpl;
@override @useResult
$Res call({
 int? id, String name, String phone, bool credit, String limit
});




}
/// @nodoc
class __$SaveCustomerProfileCopyWithImpl<$Res>
    implements _$SaveCustomerProfileCopyWith<$Res> {
  __$SaveCustomerProfileCopyWithImpl(this._self, this._then);

  final _SaveCustomerProfile _self;
  final $Res Function(_SaveCustomerProfile) _then;

/// Create a copy of SaveCustomerProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? name = null,Object? phone = null,Object? credit = null,Object? limit = null,}) {
  return _then(_SaveCustomerProfile(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: null == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String,credit: null == credit ? _self.credit : credit // ignore: cast_nullable_to_non_nullable
as bool,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CustomerEditorState {

 bool get busy; String? get error; int? get savedId;
/// Create a copy of CustomerEditorState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CustomerEditorStateCopyWith<CustomerEditorState> get copyWith => _$CustomerEditorStateCopyWithImpl<CustomerEditorState>(this as CustomerEditorState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CustomerEditorState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.savedId, savedId) || other.savedId == savedId));
}


@override
int get hashCode => Object.hash(runtimeType,busy,error,savedId);

@override
String toString() {
  return 'CustomerEditorState(busy: $busy, error: $error, savedId: $savedId)';
}


}

/// @nodoc
abstract mixin class $CustomerEditorStateCopyWith<$Res>  {
  factory $CustomerEditorStateCopyWith(CustomerEditorState value, $Res Function(CustomerEditorState) _then) = _$CustomerEditorStateCopyWithImpl;
@useResult
$Res call({
 bool busy, String? error, int? savedId
});




}
/// @nodoc
class _$CustomerEditorStateCopyWithImpl<$Res>
    implements $CustomerEditorStateCopyWith<$Res> {
  _$CustomerEditorStateCopyWithImpl(this._self, this._then);

  final CustomerEditorState _self;
  final $Res Function(CustomerEditorState) _then;

/// Create a copy of CustomerEditorState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? error = freezed,Object? savedId = freezed,}) {
  return _then(_self.copyWith(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,savedId: freezed == savedId ? _self.savedId : savedId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [CustomerEditorState].
extension CustomerEditorStatePatterns on CustomerEditorState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CustomerEditorState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CustomerEditorState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CustomerEditorState value)  $default,){
final _that = this;
switch (_that) {
case _CustomerEditorState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CustomerEditorState value)?  $default,){
final _that = this;
switch (_that) {
case _CustomerEditorState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  String? error,  int? savedId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CustomerEditorState() when $default != null:
return $default(_that.busy,_that.error,_that.savedId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  String? error,  int? savedId)  $default,) {final _that = this;
switch (_that) {
case _CustomerEditorState():
return $default(_that.busy,_that.error,_that.savedId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  String? error,  int? savedId)?  $default,) {final _that = this;
switch (_that) {
case _CustomerEditorState() when $default != null:
return $default(_that.busy,_that.error,_that.savedId);case _:
  return null;

}
}

}

/// @nodoc


class _CustomerEditorState implements CustomerEditorState {
  const _CustomerEditorState({this.busy = false, this.error, this.savedId});
  

@override@JsonKey() final  bool busy;
@override final  String? error;
@override final  int? savedId;

/// Create a copy of CustomerEditorState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CustomerEditorStateCopyWith<_CustomerEditorState> get copyWith => __$CustomerEditorStateCopyWithImpl<_CustomerEditorState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CustomerEditorState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.error, error) || other.error == error)&&(identical(other.savedId, savedId) || other.savedId == savedId));
}


@override
int get hashCode => Object.hash(runtimeType,busy,error,savedId);

@override
String toString() {
  return 'CustomerEditorState(busy: $busy, error: $error, savedId: $savedId)';
}


}

/// @nodoc
abstract mixin class _$CustomerEditorStateCopyWith<$Res> implements $CustomerEditorStateCopyWith<$Res> {
  factory _$CustomerEditorStateCopyWith(_CustomerEditorState value, $Res Function(_CustomerEditorState) _then) = __$CustomerEditorStateCopyWithImpl;
@override @useResult
$Res call({
 bool busy, String? error, int? savedId
});




}
/// @nodoc
class __$CustomerEditorStateCopyWithImpl<$Res>
    implements _$CustomerEditorStateCopyWith<$Res> {
  __$CustomerEditorStateCopyWithImpl(this._self, this._then);

  final _CustomerEditorState _self;
  final $Res Function(_CustomerEditorState) _then;

/// Create a copy of CustomerEditorState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? error = freezed,Object? savedId = freezed,}) {
  return _then(_CustomerEditorState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,savedId: freezed == savedId ? _self.savedId : savedId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
