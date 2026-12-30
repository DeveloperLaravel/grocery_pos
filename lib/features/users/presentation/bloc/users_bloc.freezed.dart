// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'users_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffUsersEvent {

 StaffUsersRequest get request;
/// Create a copy of StaffUsersEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffUsersEventCopyWith<StaffUsersEvent> get copyWith => _$StaffUsersEventCopyWithImpl<StaffUsersEvent>(this as StaffUsersEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffUsersEvent&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'StaffUsersEvent(request: $request)';
}


}

/// @nodoc
abstract mixin class $StaffUsersEventCopyWith<$Res>  {
  factory $StaffUsersEventCopyWith(StaffUsersEvent value, $Res Function(StaffUsersEvent) _then) = _$StaffUsersEventCopyWithImpl;
@useResult
$Res call({
 StaffUsersRequest request
});




}
/// @nodoc
class _$StaffUsersEventCopyWithImpl<$Res>
    implements $StaffUsersEventCopyWith<$Res> {
  _$StaffUsersEventCopyWithImpl(this._self, this._then);

  final StaffUsersEvent _self;
  final $Res Function(StaffUsersEvent) _then;

/// Create a copy of StaffUsersEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? request = null,}) {
  return _then(_self.copyWith(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as StaffUsersRequest,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffUsersEvent].
extension StaffUsersEventPatterns on StaffUsersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Run value)?  run,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Run() when run != null:
return run(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Run value)  run,}){
final _that = this;
switch (_that) {
case _Run():
return run(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Run value)?  run,}){
final _that = this;
switch (_that) {
case _Run() when run != null:
return run(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( StaffUsersRequest request)?  run,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Run() when run != null:
return run(_that.request);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( StaffUsersRequest request)  run,}) {final _that = this;
switch (_that) {
case _Run():
return run(_that.request);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( StaffUsersRequest request)?  run,}) {final _that = this;
switch (_that) {
case _Run() when run != null:
return run(_that.request);case _:
  return null;

}
}

}

/// @nodoc


class _Run implements StaffUsersEvent {
  const _Run(this.request);
  

@override final  StaffUsersRequest request;

/// Create a copy of StaffUsersEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RunCopyWith<_Run> get copyWith => __$RunCopyWithImpl<_Run>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Run&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'StaffUsersEvent.run(request: $request)';
}


}

/// @nodoc
abstract mixin class _$RunCopyWith<$Res> implements $StaffUsersEventCopyWith<$Res> {
  factory _$RunCopyWith(_Run value, $Res Function(_Run) _then) = __$RunCopyWithImpl;
@override @useResult
$Res call({
 StaffUsersRequest request
});




}
/// @nodoc
class __$RunCopyWithImpl<$Res>
    implements _$RunCopyWith<$Res> {
  __$RunCopyWithImpl(this._self, this._then);

  final _Run _self;
  final $Res Function(_Run) _then;

/// Create a copy of StaffUsersEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_Run(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as StaffUsersRequest,
  ));
}


}

/// @nodoc
mixin _$StaffUsersState {

 bool get busy; List<StaffUsersItem> get items; String? get error; String? get done;
/// Create a copy of StaffUsersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffUsersStateCopyWith<StaffUsersState> get copyWith => _$StaffUsersStateCopyWithImpl<StaffUsersState>(this as StaffUsersState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffUsersState&&(identical(other.busy, busy) || other.busy == busy)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.error, error) || other.error == error)&&(identical(other.done, done) || other.done == done));
}


@override
int get hashCode => Object.hash(runtimeType,busy,const DeepCollectionEquality().hash(items),error,done);

@override
String toString() {
  return 'StaffUsersState(busy: $busy, items: $items, error: $error, done: $done)';
}


}

/// @nodoc
abstract mixin class $StaffUsersStateCopyWith<$Res>  {
  factory $StaffUsersStateCopyWith(StaffUsersState value, $Res Function(StaffUsersState) _then) = _$StaffUsersStateCopyWithImpl;
@useResult
$Res call({
 bool busy, List<StaffUsersItem> items, String? error, String? done
});




}
/// @nodoc
class _$StaffUsersStateCopyWithImpl<$Res>
    implements $StaffUsersStateCopyWith<$Res> {
  _$StaffUsersStateCopyWithImpl(this._self, this._then);

  final StaffUsersState _self;
  final $Res Function(StaffUsersState) _then;

/// Create a copy of StaffUsersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? items = null,Object? error = freezed,Object? done = freezed,}) {
  return _then(_self.copyWith(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StaffUsersItem>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffUsersState].
extension StaffUsersStatePatterns on StaffUsersState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  List<StaffUsersItem> items,  String? error,  String? done)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ready() when $default != null:
return $default(_that.busy,_that.items,_that.error,_that.done);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  List<StaffUsersItem> items,  String? error,  String? done)  $default,) {final _that = this;
switch (_that) {
case _Ready():
return $default(_that.busy,_that.items,_that.error,_that.done);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  List<StaffUsersItem> items,  String? error,  String? done)?  $default,) {final _that = this;
switch (_that) {
case _Ready() when $default != null:
return $default(_that.busy,_that.items,_that.error,_that.done);case _:
  return null;

}
}

}

/// @nodoc


class _Ready implements StaffUsersState {
  const _Ready({this.busy = false, final  List<StaffUsersItem> items = const <StaffUsersItem>[], this.error, this.done}): _items = items;
  

@override@JsonKey() final  bool busy;
 final  List<StaffUsersItem> _items;
@override@JsonKey() List<StaffUsersItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? error;
@override final  String? done;

/// Create a copy of StaffUsersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadyCopyWith<_Ready> get copyWith => __$ReadyCopyWithImpl<_Ready>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.busy, busy) || other.busy == busy)&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.error, error) || other.error == error)&&(identical(other.done, done) || other.done == done));
}


@override
int get hashCode => Object.hash(runtimeType,busy,const DeepCollectionEquality().hash(_items),error,done);

@override
String toString() {
  return 'StaffUsersState(busy: $busy, items: $items, error: $error, done: $done)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $StaffUsersStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@override @useResult
$Res call({
 bool busy, List<StaffUsersItem> items, String? error, String? done
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of StaffUsersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? items = null,Object? error = freezed,Object? done = freezed,}) {
  return _then(_Ready(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StaffUsersItem>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
