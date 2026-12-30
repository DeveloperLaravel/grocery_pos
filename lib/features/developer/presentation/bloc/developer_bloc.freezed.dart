// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'developer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeveloperEvent {

 Permission? get section; bool? get compact; DeveloperDestination? get destination;
/// Create a copy of DeveloperEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeveloperEventCopyWith<DeveloperEvent> get copyWith => _$DeveloperEventCopyWithImpl<DeveloperEvent>(this as DeveloperEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeveloperEvent&&(identical(other.section, section) || other.section == section)&&(identical(other.compact, compact) || other.compact == compact)&&(identical(other.destination, destination) || other.destination == destination));
}


@override
int get hashCode => Object.hash(runtimeType,section,compact,destination);

@override
String toString() {
  return 'DeveloperEvent(section: $section, compact: $compact, destination: $destination)';
}


}

/// @nodoc
abstract mixin class $DeveloperEventCopyWith<$Res>  {
  factory $DeveloperEventCopyWith(DeveloperEvent value, $Res Function(DeveloperEvent) _then) = _$DeveloperEventCopyWithImpl;
@useResult
$Res call({
 Permission? section, bool? compact, DeveloperDestination? destination
});




}
/// @nodoc
class _$DeveloperEventCopyWithImpl<$Res>
    implements $DeveloperEventCopyWith<$Res> {
  _$DeveloperEventCopyWithImpl(this._self, this._then);

  final DeveloperEvent _self;
  final $Res Function(DeveloperEvent) _then;

/// Create a copy of DeveloperEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? section = freezed,Object? compact = freezed,Object? destination = freezed,}) {
  return _then(_self.copyWith(
section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as Permission?,compact: freezed == compact ? _self.compact : compact // ignore: cast_nullable_to_non_nullable
as bool?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as DeveloperDestination?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeveloperEvent].
extension DeveloperEventPatterns on DeveloperEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeveloperEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeveloperEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeveloperEvent value)  $default,){
final _that = this;
switch (_that) {
case _DeveloperEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeveloperEvent value)?  $default,){
final _that = this;
switch (_that) {
case _DeveloperEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Permission? section,  bool? compact,  DeveloperDestination? destination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeveloperEvent() when $default != null:
return $default(_that.section,_that.compact,_that.destination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Permission? section,  bool? compact,  DeveloperDestination? destination)  $default,) {final _that = this;
switch (_that) {
case _DeveloperEvent():
return $default(_that.section,_that.compact,_that.destination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Permission? section,  bool? compact,  DeveloperDestination? destination)?  $default,) {final _that = this;
switch (_that) {
case _DeveloperEvent() when $default != null:
return $default(_that.section,_that.compact,_that.destination);case _:
  return null;

}
}

}

/// @nodoc


class _DeveloperEvent implements DeveloperEvent {
  const _DeveloperEvent({this.section, this.compact, this.destination});
  

@override final  Permission? section;
@override final  bool? compact;
@override final  DeveloperDestination? destination;

/// Create a copy of DeveloperEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeveloperEventCopyWith<_DeveloperEvent> get copyWith => __$DeveloperEventCopyWithImpl<_DeveloperEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeveloperEvent&&(identical(other.section, section) || other.section == section)&&(identical(other.compact, compact) || other.compact == compact)&&(identical(other.destination, destination) || other.destination == destination));
}


@override
int get hashCode => Object.hash(runtimeType,section,compact,destination);

@override
String toString() {
  return 'DeveloperEvent(section: $section, compact: $compact, destination: $destination)';
}


}

/// @nodoc
abstract mixin class _$DeveloperEventCopyWith<$Res> implements $DeveloperEventCopyWith<$Res> {
  factory _$DeveloperEventCopyWith(_DeveloperEvent value, $Res Function(_DeveloperEvent) _then) = __$DeveloperEventCopyWithImpl;
@override @useResult
$Res call({
 Permission? section, bool? compact, DeveloperDestination? destination
});




}
/// @nodoc
class __$DeveloperEventCopyWithImpl<$Res>
    implements _$DeveloperEventCopyWith<$Res> {
  __$DeveloperEventCopyWithImpl(this._self, this._then);

  final _DeveloperEvent _self;
  final $Res Function(_DeveloperEvent) _then;

/// Create a copy of DeveloperEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? section = freezed,Object? compact = freezed,Object? destination = freezed,}) {
  return _then(_DeveloperEvent(
section: freezed == section ? _self.section : section // ignore: cast_nullable_to_non_nullable
as Permission?,compact: freezed == compact ? _self.compact : compact // ignore: cast_nullable_to_non_nullable
as bool?,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as DeveloperDestination?,
  ));
}


}

/// @nodoc
mixin _$DeveloperState {

 PanelInfo? get info; List<Permission> get sections; Permission? get selected; String? get result; bool get loading; bool get denied; bool get compact; DeveloperDestination? get destination;
/// Create a copy of DeveloperState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeveloperStateCopyWith<DeveloperState> get copyWith => _$DeveloperStateCopyWithImpl<DeveloperState>(this as DeveloperState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeveloperState&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other.sections, sections)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.result, result) || other.result == result)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.denied, denied) || other.denied == denied)&&(identical(other.compact, compact) || other.compact == compact)&&(identical(other.destination, destination) || other.destination == destination));
}


@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(sections),selected,result,loading,denied,compact,destination);

@override
String toString() {
  return 'DeveloperState(info: $info, sections: $sections, selected: $selected, result: $result, loading: $loading, denied: $denied, compact: $compact, destination: $destination)';
}


}

/// @nodoc
abstract mixin class $DeveloperStateCopyWith<$Res>  {
  factory $DeveloperStateCopyWith(DeveloperState value, $Res Function(DeveloperState) _then) = _$DeveloperStateCopyWithImpl;
@useResult
$Res call({
 PanelInfo? info, List<Permission> sections, Permission? selected, String? result, bool loading, bool denied, bool compact, DeveloperDestination? destination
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
@pragma('vm:prefer-inline') @override $Res call({Object? info = freezed,Object? sections = null,Object? selected = freezed,Object? result = freezed,Object? loading = null,Object? denied = null,Object? compact = null,Object? destination = freezed,}) {
  return _then(_self.copyWith(
info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as PanelInfo?,sections: null == sections ? _self.sections : sections // ignore: cast_nullable_to_non_nullable
as List<Permission>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Permission?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,denied: null == denied ? _self.denied : denied // ignore: cast_nullable_to_non_nullable
as bool,compact: null == compact ? _self.compact : compact // ignore: cast_nullable_to_non_nullable
as bool,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as DeveloperDestination?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PanelInfo? info,  List<Permission> sections,  Permission? selected,  String? result,  bool loading,  bool denied,  bool compact,  DeveloperDestination? destination)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeveloperState() when $default != null:
return $default(_that.info,_that.sections,_that.selected,_that.result,_that.loading,_that.denied,_that.compact,_that.destination);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PanelInfo? info,  List<Permission> sections,  Permission? selected,  String? result,  bool loading,  bool denied,  bool compact,  DeveloperDestination? destination)  $default,) {final _that = this;
switch (_that) {
case _DeveloperState():
return $default(_that.info,_that.sections,_that.selected,_that.result,_that.loading,_that.denied,_that.compact,_that.destination);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PanelInfo? info,  List<Permission> sections,  Permission? selected,  String? result,  bool loading,  bool denied,  bool compact,  DeveloperDestination? destination)?  $default,) {final _that = this;
switch (_that) {
case _DeveloperState() when $default != null:
return $default(_that.info,_that.sections,_that.selected,_that.result,_that.loading,_that.denied,_that.compact,_that.destination);case _:
  return null;

}
}

}

/// @nodoc


class _DeveloperState implements DeveloperState {
  const _DeveloperState({this.info, final  List<Permission> sections = const <Permission>[], this.selected, this.result, this.loading = true, this.denied = false, this.compact = false, this.destination}): _sections = sections;
  

@override final  PanelInfo? info;
 final  List<Permission> _sections;
@override@JsonKey() List<Permission> get sections {
  if (_sections is EqualUnmodifiableListView) return _sections;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sections);
}

@override final  Permission? selected;
@override final  String? result;
@override@JsonKey() final  bool loading;
@override@JsonKey() final  bool denied;
@override@JsonKey() final  bool compact;
@override final  DeveloperDestination? destination;

/// Create a copy of DeveloperState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeveloperStateCopyWith<_DeveloperState> get copyWith => __$DeveloperStateCopyWithImpl<_DeveloperState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeveloperState&&(identical(other.info, info) || other.info == info)&&const DeepCollectionEquality().equals(other._sections, _sections)&&(identical(other.selected, selected) || other.selected == selected)&&(identical(other.result, result) || other.result == result)&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.denied, denied) || other.denied == denied)&&(identical(other.compact, compact) || other.compact == compact)&&(identical(other.destination, destination) || other.destination == destination));
}


@override
int get hashCode => Object.hash(runtimeType,info,const DeepCollectionEquality().hash(_sections),selected,result,loading,denied,compact,destination);

@override
String toString() {
  return 'DeveloperState(info: $info, sections: $sections, selected: $selected, result: $result, loading: $loading, denied: $denied, compact: $compact, destination: $destination)';
}


}

/// @nodoc
abstract mixin class _$DeveloperStateCopyWith<$Res> implements $DeveloperStateCopyWith<$Res> {
  factory _$DeveloperStateCopyWith(_DeveloperState value, $Res Function(_DeveloperState) _then) = __$DeveloperStateCopyWithImpl;
@override @useResult
$Res call({
 PanelInfo? info, List<Permission> sections, Permission? selected, String? result, bool loading, bool denied, bool compact, DeveloperDestination? destination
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
@override @pragma('vm:prefer-inline') $Res call({Object? info = freezed,Object? sections = null,Object? selected = freezed,Object? result = freezed,Object? loading = null,Object? denied = null,Object? compact = null,Object? destination = freezed,}) {
  return _then(_DeveloperState(
info: freezed == info ? _self.info : info // ignore: cast_nullable_to_non_nullable
as PanelInfo?,sections: null == sections ? _self._sections : sections // ignore: cast_nullable_to_non_nullable
as List<Permission>,selected: freezed == selected ? _self.selected : selected // ignore: cast_nullable_to_non_nullable
as Permission?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as String?,loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,denied: null == denied ? _self.denied : denied // ignore: cast_nullable_to_non_nullable
as bool,compact: null == compact ? _self.compact : compact // ignore: cast_nullable_to_non_nullable
as bool,destination: freezed == destination ? _self.destination : destination // ignore: cast_nullable_to_non_nullable
as DeveloperDestination?,
  ));
}


}

// dart format on
