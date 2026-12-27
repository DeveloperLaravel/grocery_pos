// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'counter_catalog_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CounterCatalogState {

 CounterVisuals get visuals; bool get loading; bool get failed;
/// Create a copy of CounterCatalogState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CounterCatalogStateCopyWith<CounterCatalogState> get copyWith => _$CounterCatalogStateCopyWithImpl<CounterCatalogState>(this as CounterCatalogState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CounterCatalogState&&const DeepCollectionEquality().equals(other.visuals, visuals)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(visuals),loading,failed);

@override
String toString() {
  return 'CounterCatalogState(visuals: $visuals, loading: $loading, failed: $failed)';
}


}

/// @nodoc
abstract mixin class $CounterCatalogStateCopyWith<$Res>  {
  factory $CounterCatalogStateCopyWith(CounterCatalogState value, $Res Function(CounterCatalogState) _then) = _$CounterCatalogStateCopyWithImpl;
@useResult
$Res call({
 CounterVisuals visuals, bool loading, bool failed
});




}
/// @nodoc
class _$CounterCatalogStateCopyWithImpl<$Res>
    implements $CounterCatalogStateCopyWith<$Res> {
  _$CounterCatalogStateCopyWithImpl(this._self, this._then);

  final CounterCatalogState _self;
  final $Res Function(CounterCatalogState) _then;

/// Create a copy of CounterCatalogState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? visuals = null,Object? loading = null,Object? failed = null,}) {
  return _then(_self.copyWith(
visuals: null == visuals ? _self.visuals : visuals // ignore: cast_nullable_to_non_nullable
as CounterVisuals,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CounterCatalogState].
extension CounterCatalogStatePatterns on CounterCatalogState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CounterCatalogState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CounterCatalogState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CounterCatalogState value)  $default,){
final _that = this;
switch (_that) {
case _CounterCatalogState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CounterCatalogState value)?  $default,){
final _that = this;
switch (_that) {
case _CounterCatalogState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CounterVisuals visuals,  bool loading,  bool failed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CounterCatalogState() when $default != null:
return $default(_that.visuals,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CounterVisuals visuals,  bool loading,  bool failed)  $default,) {final _that = this;
switch (_that) {
case _CounterCatalogState():
return $default(_that.visuals,_that.loading,_that.failed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CounterVisuals visuals,  bool loading,  bool failed)?  $default,) {final _that = this;
switch (_that) {
case _CounterCatalogState() when $default != null:
return $default(_that.visuals,_that.loading,_that.failed);case _:
  return null;

}
}

}

/// @nodoc


class _CounterCatalogState implements CounterCatalogState {
  const _CounterCatalogState({final  CounterVisuals visuals = const <int, CounterVisual>{}, this.loading = false, this.failed = false}): _visuals = visuals;
  

 final  CounterVisuals _visuals;
@override@JsonKey() CounterVisuals get visuals {
  if (_visuals is EqualUnmodifiableMapView) return _visuals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_visuals);
}

@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool failed;

/// Create a copy of CounterCatalogState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CounterCatalogStateCopyWith<_CounterCatalogState> get copyWith => __$CounterCatalogStateCopyWithImpl<_CounterCatalogState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CounterCatalogState&&const DeepCollectionEquality().equals(other._visuals, _visuals)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.failed, failed) || other.failed == failed));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_visuals),loading,failed);

@override
String toString() {
  return 'CounterCatalogState(visuals: $visuals, loading: $loading, failed: $failed)';
}


}

/// @nodoc
abstract mixin class _$CounterCatalogStateCopyWith<$Res> implements $CounterCatalogStateCopyWith<$Res> {
  factory _$CounterCatalogStateCopyWith(_CounterCatalogState value, $Res Function(_CounterCatalogState) _then) = __$CounterCatalogStateCopyWithImpl;
@override @useResult
$Res call({
 CounterVisuals visuals, bool loading, bool failed
});




}
/// @nodoc
class __$CounterCatalogStateCopyWithImpl<$Res>
    implements _$CounterCatalogStateCopyWith<$Res> {
  __$CounterCatalogStateCopyWithImpl(this._self, this._then);

  final _CounterCatalogState _self;
  final $Res Function(_CounterCatalogState) _then;

/// Create a copy of CounterCatalogState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? visuals = null,Object? loading = null,Object? failed = null,}) {
  return _then(_CounterCatalogState(
visuals: null == visuals ? _self._visuals : visuals // ignore: cast_nullable_to_non_nullable
as CounterVisuals,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,failed: null == failed ? _self.failed : failed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
