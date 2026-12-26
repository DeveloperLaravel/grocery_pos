// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'manager_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ManagerState {

 bool get busy; String get message; List<String> get docs;
/// Create a copy of ManagerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ManagerStateCopyWith<ManagerState> get copyWith => _$ManagerStateCopyWithImpl<ManagerState>(this as ManagerState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ManagerState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.docs, docs));
}


@override
int get hashCode => Object.hash(runtimeType,busy,message,const DeepCollectionEquality().hash(docs));

@override
String toString() {
  return 'ManagerState(busy: $busy, message: $message, docs: $docs)';
}


}

/// @nodoc
abstract mixin class $ManagerStateCopyWith<$Res>  {
  factory $ManagerStateCopyWith(ManagerState value, $Res Function(ManagerState) _then) = _$ManagerStateCopyWithImpl;
@useResult
$Res call({
 bool busy, String message, List<String> docs
});




}
/// @nodoc
class _$ManagerStateCopyWithImpl<$Res>
    implements $ManagerStateCopyWith<$Res> {
  _$ManagerStateCopyWithImpl(this._self, this._then);

  final ManagerState _self;
  final $Res Function(ManagerState) _then;

/// Create a copy of ManagerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? message = null,Object? docs = null,}) {
  return _then(_self.copyWith(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,docs: null == docs ? _self.docs : docs // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [ManagerState].
extension ManagerStatePatterns on ManagerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ManagerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ManagerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ManagerState value)  $default,){
final _that = this;
switch (_that) {
case _ManagerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ManagerState value)?  $default,){
final _that = this;
switch (_that) {
case _ManagerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  String message,  List<String> docs)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ManagerState() when $default != null:
return $default(_that.busy,_that.message,_that.docs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  String message,  List<String> docs)  $default,) {final _that = this;
switch (_that) {
case _ManagerState():
return $default(_that.busy,_that.message,_that.docs);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  String message,  List<String> docs)?  $default,) {final _that = this;
switch (_that) {
case _ManagerState() when $default != null:
return $default(_that.busy,_that.message,_that.docs);case _:
  return null;

}
}

}

/// @nodoc


class _ManagerState implements ManagerState {
  const _ManagerState({required this.busy, required this.message, required final  List<String> docs}): _docs = docs;
  

@override final  bool busy;
@override final  String message;
 final  List<String> _docs;
@override List<String> get docs {
  if (_docs is EqualUnmodifiableListView) return _docs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_docs);
}


/// Create a copy of ManagerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ManagerStateCopyWith<_ManagerState> get copyWith => __$ManagerStateCopyWithImpl<_ManagerState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ManagerState&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other._docs, _docs));
}


@override
int get hashCode => Object.hash(runtimeType,busy,message,const DeepCollectionEquality().hash(_docs));

@override
String toString() {
  return 'ManagerState(busy: $busy, message: $message, docs: $docs)';
}


}

/// @nodoc
abstract mixin class _$ManagerStateCopyWith<$Res> implements $ManagerStateCopyWith<$Res> {
  factory _$ManagerStateCopyWith(_ManagerState value, $Res Function(_ManagerState) _then) = __$ManagerStateCopyWithImpl;
@override @useResult
$Res call({
 bool busy, String message, List<String> docs
});




}
/// @nodoc
class __$ManagerStateCopyWithImpl<$Res>
    implements _$ManagerStateCopyWith<$Res> {
  __$ManagerStateCopyWithImpl(this._self, this._then);

  final _ManagerState _self;
  final $Res Function(_ManagerState) _then;

/// Create a copy of ManagerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? message = null,Object? docs = null,}) {
  return _then(_ManagerState(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,docs: null == docs ? _self._docs : docs // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
