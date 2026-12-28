// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'developer_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeveloperState {

 PanelInfo? get info; Set<Permission> get permissions; Permission? get selected; String? get result; bool get loading; bool get denied; bool get compact;
/// Create a copy of DeveloperState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeveloperStateCopyWith<DeveloperState> get copyWith => _$DeveloperStateCopyWithImpl<DeveloperState>(this as DeveloperState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeveloperState&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other.permissions, permissions)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.result, result) || other.result == result)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.denied, denied) || other.denied == denied)&&(identical(other.compact, compact) || other.compact == compact));
}


@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(permissions),selected,result,loading,denied,compact);

@override
String toString() {
  return 'DeveloperState(info: $info, permissions: $permissions, selected: $selected, result: $result, loading: $loading, denied: $denied, compact: $compact)';
}


}

/// @nodoc
abstract mixin class $DeveloperStateCopyWith<$Res>  {
  factory $DeveloperStateCopyWith(DeveloperState value, $Res Function(DeveloperState) _then) = _$DeveloperStateCopyWithImpl;
@useResult
$Res call({
 PanelInfo? info, Set<Permission> permissions, Permission? selected, String? result, bool loading, bool denied, bool compact
});




}
/// @nodoc
class _$DeveloperStateCopyWithImpl<$Res>
    implements $DeveloperStateCopyWith<$Res> {
  _$DeveloperStateCopyWithImpl(this._self, this._then);

  final DeveloperState _self;
  final $Res Function(DeveloperState) _then;

/// Create a copy of DeveloperState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? info = freezed,Object? permissions = null,Object? selected = freezed,Object? result = freezed,Object? loading = null,Object? denied = null,Object? compact = null,}) {
  return _then(_self.copyWith(
info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as PanelInfo?,permissions: null == permissions ? _self.permissions : permissions // ignore: cast_nullable_to_non_nullable
as Set<Permission>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Permission?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,denied: null == denied ? _self.denied : denied // ignore: cast_nullable_to_non_nullable
as bool,compact: null == compact ? _self.compact : compact // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DeveloperState].
extension DeveloperStatePatterns on DeveloperState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeveloperState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeveloperState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeveloperState value)  $default,){
final _that = this;
switch (_that) {
case _DeveloperState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeveloperState value)?  $default,){
final _that = this;
switch (_that) {
case _DeveloperState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PanelInfo? info,  Set<Permission> permissions,  Permission? selected,  String? result,  bool loading,  bool denied,  bool compact)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeveloperState() when $default != null:
return $default(_that.info,_that.permissions,_that.selected,_that.result,_that.loading,_that.denied,_that.compact);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PanelInfo? info,  Set<Permission> permissions,  Permission? selected,  String? result,  bool loading,  bool denied,  bool compact)  $default,) {final _that = this;
switch (_that) {
case _DeveloperState():
return $default(_that.info,_that.permissions,_that.selected,_that.result,_that.loading,_that.denied,_that.compact);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PanelInfo? info,  Set<Permission> permissions,  Permission? selected,  String? result,  bool loading,  bool denied,  bool compact)?  $default,) {final _that = this;
switch (_that) {
case _DeveloperState() when $default != null:
return $default(_that.info,_that.permissions,_that.selected,_that.result,_that.loading,_that.denied,_that.compact);case _:
  return null;

}
}

}

/// @nodoc


class _DeveloperState implements DeveloperState {
  const _DeveloperState({this.info, final  Set<Permission> permissions = const <Permission>{}, this.selected, this.result, this.loading = true, this.denied = false, this.compact = false}): _permissions = permissions;
  

@override final  PanelInfo? info;
 final  Set<Permission> _permissions;
@override@JsonKey() Set<Permission> get permissions {
  if (_permissions is EqualUnmodifiableSetView) return _permissions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_permissions);
}

@override final  Permission? selected;
@override final  String? result;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool denied;
@override@JsonKey() final  bool compact;

/// Create a copy of DeveloperState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeveloperStateCopyWith<_DeveloperState> get copyWith => __$DeveloperStateCopyWithImpl<_DeveloperState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeveloperState&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other._permissions, _permissions)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.result, result) || other.result == result)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.denied, denied) || other.denied == denied)&&(identical(other.compact, compact) || other.compact == compact));
}


@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(_permissions),selected,result,loading,denied,compact);

@override
String toString() {
  return 'DeveloperState(info: $info, permissions: $permissions, selected: $selected, result: $result, loading: $loading, denied: $denied, compact: $compact)';
}


}

/// @nodoc
abstract mixin class _$DeveloperStateCopyWith<$Res> implements $DeveloperStateCopyWith<$Res> {
  factory _$DeveloperStateCopyWith(_DeveloperState value, $Res Function(_DeveloperState) _then) = __$DeveloperStateCopyWithImpl;
@override @useResult
$Res call({
 PanelInfo? info, Set<Permission> permissions, Permission? selected, String? result, bool loading, bool denied, bool compact
});




}
/// @nodoc
class __$DeveloperStateCopyWithImpl<$Res>
    implements _$DeveloperStateCopyWith<$Res> {
  __$DeveloperStateCopyWithImpl(this._self, this._then);

  final _DeveloperState _self;
  final $Res Function(_DeveloperState) _then;

/// Create a copy of DeveloperState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? info = freezed,Object? permissions = null,Object? selected = freezed,Object? result = freezed,Object? loading = null,Object? denied = null,Object? compact = null,}) {
  return _then(_DeveloperState(
info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as PanelInfo?,permissions: null == permissions ? _self._permissions : permissions // ignore: cast_nullable_to_non_nullable
as Set<Permission>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Permission?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,denied: null == denied ? _self.denied : denied // ignore: cast_nullable_to_non_nullable
as bool,compact: null == compact ? _self.compact : compact // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
