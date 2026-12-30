// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'activity_logs_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StaffActivityLogsEvent {

 StaffActivityLogsRequest get request;
/// Create a copy of StaffActivityLogsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffActivityLogsEventCopyWith<StaffActivityLogsEvent> get copyWith => _$StaffActivityLogsEventCopyWithImpl<StaffActivityLogsEvent>(this as StaffActivityLogsEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffActivityLogsEvent&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode => Object.hash(runtimeType,request);

@override
String toString() {
  return 'StaffActivityLogsEvent(request: $request)';
}


}

/// @nodoc
abstract mixin class $StaffActivityLogsEventCopyWith<$Res>  {
  factory $StaffActivityLogsEventCopyWith(StaffActivityLogsEvent value, $Res Function(StaffActivityLogsEvent) _then) = _$StaffActivityLogsEventCopyWithImpl;
@useResult
$Res call({
 StaffActivityLogsRequest request
});




}
/// @nodoc
class _$StaffActivityLogsEventCopyWithImpl<$Res>
    implements $StaffActivityLogsEventCopyWith<$Res> {
  _$StaffActivityLogsEventCopyWithImpl(this._self, this._then);

  final StaffActivityLogsEvent _self;
  final $Res Function(StaffActivityLogsEvent) _then;

/// Create a copy of StaffActivityLogsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? request = null,}) {
  return _then(_self.copyWith(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as StaffActivityLogsRequest,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffActivityLogsEvent].
extension StaffActivityLogsEventPatterns on StaffActivityLogsEvent {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( StaffActivityLogsRequest request)?  run,required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( StaffActivityLogsRequest request)  run,}) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( StaffActivityLogsRequest request)?  run,}) {final _that = this;
switch (_that) {
case _Run() when run != null:
return run(_that.request);case _:
  return null;

}
}

}

/// @nodoc


class _Run implements StaffActivityLogsEvent {
  const _Run(this.request);
  

@override final  StaffActivityLogsRequest request;

/// Create a copy of StaffActivityLogsEvent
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
  return 'StaffActivityLogsEvent.run(request: $request)';
}


}

/// @nodoc
abstract mixin class _$RunCopyWith<$Res> implements $StaffActivityLogsEventCopyWith<$Res> {
  factory _$RunCopyWith(_Run value, $Res Function(_Run) _then) = __$RunCopyWithImpl;
@override @useResult
$Res call({
 StaffActivityLogsRequest request
});




}
/// @nodoc
class __$RunCopyWithImpl<$Res>
    implements _$RunCopyWith<$Res> {
  __$RunCopyWithImpl(this._self, this._then);

  final _Run _self;
  final $Res Function(_Run) _then;

/// Create a copy of StaffActivityLogsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_Run(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as StaffActivityLogsRequest,
  ));
}


}

/// @nodoc
mixin _$StaffActivityLogsState {

 bool get busy; List<StaffActivityLogsItem> get items; String? get error; String? get done;
/// Create a copy of StaffActivityLogsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StaffActivityLogsStateCopyWith<StaffActivityLogsState> get copyWith => _$StaffActivityLogsStateCopyWithImpl<StaffActivityLogsState>(this as StaffActivityLogsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StaffActivityLogsState&&(identical(other.busy, busy) || other.busy == busy)&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.error, error) || other.error == error)&&(identical(other.done, done) || other.done == done));
}


@override
int get hashCode => Object.hash(runtimeType,busy,const DeepCollectionEquality().hash(items),error,done);

@override
String toString() {
  return 'StaffActivityLogsState(busy: $busy, items: $items, error: $error, done: $done)';
}


}

/// @nodoc
abstract mixin class $StaffActivityLogsStateCopyWith<$Res>  {
  factory $StaffActivityLogsStateCopyWith(StaffActivityLogsState value, $Res Function(StaffActivityLogsState) _then) = _$StaffActivityLogsStateCopyWithImpl;
@useResult
$Res call({
 bool busy, List<StaffActivityLogsItem> items, String? error, String? done
});




}
/// @nodoc
class _$StaffActivityLogsStateCopyWithImpl<$Res>
    implements $StaffActivityLogsStateCopyWith<$Res> {
  _$StaffActivityLogsStateCopyWithImpl(this._self, this._then);

  final StaffActivityLogsState _self;
  final $Res Function(StaffActivityLogsState) _then;

/// Create a copy of StaffActivityLogsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? busy = null,Object? items = null,Object? error = freezed,Object? done = freezed,}) {
  return _then(_self.copyWith(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<StaffActivityLogsItem>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StaffActivityLogsState].
extension StaffActivityLogsStatePatterns on StaffActivityLogsState {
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool busy,  List<StaffActivityLogsItem> items,  String? error,  String? done)?  $default,{required TResult orElse(),}) {final _that = this;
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool busy,  List<StaffActivityLogsItem> items,  String? error,  String? done)  $default,) {final _that = this;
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool busy,  List<StaffActivityLogsItem> items,  String? error,  String? done)?  $default,) {final _that = this;
switch (_that) {
case _Ready() when $default != null:
return $default(_that.busy,_that.items,_that.error,_that.done);case _:
  return null;

}
}

}

/// @nodoc


class _Ready implements StaffActivityLogsState {
  const _Ready({this.busy = false, final  List<StaffActivityLogsItem> items = const <StaffActivityLogsItem>[], this.error, this.done}): _items = items;
  

@override@JsonKey() final  bool busy;
 final  List<StaffActivityLogsItem> _items;
@override@JsonKey() List<StaffActivityLogsItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  String? error;
@override final  String? done;

/// Create a copy of StaffActivityLogsState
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
  return 'StaffActivityLogsState(busy: $busy, items: $items, error: $error, done: $done)';
}


}

/// @nodoc
abstract mixin class _$ReadyCopyWith<$Res> implements $StaffActivityLogsStateCopyWith<$Res> {
  factory _$ReadyCopyWith(_Ready value, $Res Function(_Ready) _then) = __$ReadyCopyWithImpl;
@override @useResult
$Res call({
 bool busy, List<StaffActivityLogsItem> items, String? error, String? done
});




}
/// @nodoc
class __$ReadyCopyWithImpl<$Res>
    implements _$ReadyCopyWith<$Res> {
  __$ReadyCopyWithImpl(this._self, this._then);

  final _Ready _self;
  final $Res Function(_Ready) _then;

/// Create a copy of StaffActivityLogsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? busy = null,Object? items = null,Object? error = freezed,Object? done = freezed,}) {
  return _then(_Ready(
busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<StaffActivityLogsItem>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
