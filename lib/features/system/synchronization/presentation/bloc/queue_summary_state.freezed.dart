// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'queue_summary_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$QueueSummaryState {

 QueueSummary? get value; bool get loading; bool get failed;
/// Create a copy of QueueSummaryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QueueSummaryStateCopyWith<QueueSummaryState> get copyWith => _$QueueSummaryStateCopyWithImpl<QueueSummaryState>(this as QueueSummaryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QueueSummaryState&&(identical(other.value, value) || other.value == value)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode => Object.hash(runtimeType,value,loading,failed);

@override
String toString() {
  return 'QueueSummaryState(value: $value, loading: $loading, failed: $failed)';
}


}

/// @nodoc
abstract mixin class $QueueSummaryStateCopyWith<$Res>  {
  factory $QueueSummaryStateCopyWith(QueueSummaryState value, $Res Function(QueueSummaryState) _then) = _$QueueSummaryStateCopyWithImpl;
@useResult
$Res call({
 QueueSummary? value, bool loading, bool failed
});




}
/// @nodoc
class _$QueueSummaryStateCopyWithImpl<$Res>
    implements $QueueSummaryStateCopyWith<$Res> {
  _$QueueSummaryStateCopyWithImpl(this._self, this._then);

  final QueueSummaryState _self;
  final $Res Function(QueueSummaryState) _then;

/// Create a copy of QueueSummaryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? value = freezed,Object? loading = null,Object? failed = null,}) {
  return _then(_self.copyWith(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as QueueSummary?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [QueueSummaryState].
extension QueueSummaryStatePatterns on QueueSummaryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QueueSummaryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QueueSummaryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QueueSummaryState value)  $default,){
final _that = this;
switch (_that) {
case _QueueSummaryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QueueSummaryState value)?  $default,){
final _that = this;
switch (_that) {
case _QueueSummaryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( QueueSummary? value,  bool loading,  bool failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QueueSummaryState() when $default != null:
return $default(_that.value,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( QueueSummary? value,  bool loading,  bool failed)  $default,) {final _that = this;
switch (_that) {
case _QueueSummaryState():
return $default(_that.value,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( QueueSummary? value,  bool loading,  bool failed)?  $default,) {final _that = this;
switch (_that) {
case _QueueSummaryState() when $default != null:
return $default(_that.value,_that.loading,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _QueueSummaryState implements QueueSummaryState {
  const _QueueSummaryState({this.value, this.loading = false, this.failed = false});
  

@override final  QueueSummary? value;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool failed;

/// Create a copy of QueueSummaryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QueueSummaryStateCopyWith<_QueueSummaryState> get copyWith => __$QueueSummaryStateCopyWithImpl<_QueueSummaryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QueueSummaryState&&(identical(other.value, value) || other.value == value)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode => Object.hash(runtimeType,value,loading,failed);

@override
String toString() {
  return 'QueueSummaryState(value: $value, loading: $loading, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$QueueSummaryStateCopyWith<$Res> implements $QueueSummaryStateCopyWith<$Res> {
  factory _$QueueSummaryStateCopyWith(_QueueSummaryState value, $Res Function(_QueueSummaryState) _then) = __$QueueSummaryStateCopyWithImpl;
@override @useResult
$Res call({
 QueueSummary? value, bool loading, bool failed
});




}
/// @nodoc
class __$QueueSummaryStateCopyWithImpl<$Res>
    implements _$QueueSummaryStateCopyWith<$Res> {
  __$QueueSummaryStateCopyWithImpl(this._self, this._then);

  final _QueueSummaryState _self;
  final $Res Function(_QueueSummaryState) _then;

/// Create a copy of QueueSummaryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? value = freezed,Object? loading = null,Object? failed = null,}) {
  return _then(_QueueSummaryState(
value: freezed == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as QueueSummary?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
