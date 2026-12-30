// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analysis_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnalysisState {

 AnalysisRequest get request; bool get busy; Analysis? get result; String? get message;
/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnalysisStateCopyWith<AnalysisState> get copyWith => _$AnalysisStateCopyWithImpl<AnalysisState>(this as AnalysisState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalysisState&&(identical(other.request, request) || other.request == request)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.result, result) || other.result == result)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,request,busy,result,message);

@override
String toString() {
  return 'AnalysisState(request: $request, busy: $busy, result: $result, message: $message)';
}


}

/// @nodoc
abstract mixin class $AnalysisStateCopyWith<$Res>  {
  factory $AnalysisStateCopyWith(AnalysisState value, $Res Function(AnalysisState) _then) = _$AnalysisStateCopyWithImpl;
@useResult
$Res call({
 AnalysisRequest request, bool busy, Analysis? result, String? message
});




}
/// @nodoc
class _$AnalysisStateCopyWithImpl<$Res>
    implements $AnalysisStateCopyWith<$Res> {
  _$AnalysisStateCopyWithImpl(this._self, this._then);

  final AnalysisState _self;
  final $Res Function(AnalysisState) _then;

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? request = null,Object? busy = null,Object? result = freezed,Object? message = freezed,}) {
  return _then(_self.copyWith(
request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as AnalysisRequest,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Analysis?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AnalysisState].
extension AnalysisStatePatterns on AnalysisState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnalysisState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnalysisState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnalysisState value)  $default,){
final _that = this;
switch (_that) {
case _AnalysisState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnalysisState value)?  $default,){
final _that = this;
switch (_that) {
case _AnalysisState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AnalysisRequest request,  bool busy,  Analysis? result,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnalysisState() when $default != null:
return $default(_that.request,_that.busy,_that.result,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AnalysisRequest request,  bool busy,  Analysis? result,  String? message)  $default,) {final _that = this;
switch (_that) {
case _AnalysisState():
return $default(_that.request,_that.busy,_that.result,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AnalysisRequest request,  bool busy,  Analysis? result,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _AnalysisState() when $default != null:
return $default(_that.request,_that.busy,_that.result,_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _AnalysisState implements AnalysisState {
  const _AnalysisState(this.request, {this.busy = false, this.result, this.message});
  

@override final  AnalysisRequest request;
@override@JsonKey() final  bool busy;
@override final  Analysis? result;
@override final  String? message;

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnalysisStateCopyWith<_AnalysisState> get copyWith => __$AnalysisStateCopyWithImpl<_AnalysisState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnalysisState&&(identical(other.request, request) || other.request == request)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.result, result) || other.result == result)&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,request,busy,result,message);

@override
String toString() {
  return 'AnalysisState(request: $request, busy: $busy, result: $result, message: $message)';
}


}

/// @nodoc
abstract mixin class _$AnalysisStateCopyWith<$Res> implements $AnalysisStateCopyWith<$Res> {
  factory _$AnalysisStateCopyWith(_AnalysisState value, $Res Function(_AnalysisState) _then) = __$AnalysisStateCopyWithImpl;
@override @useResult
$Res call({
 AnalysisRequest request, bool busy, Analysis? result, String? message
});




}
/// @nodoc
class __$AnalysisStateCopyWithImpl<$Res>
    implements _$AnalysisStateCopyWith<$Res> {
  __$AnalysisStateCopyWithImpl(this._self, this._then);

  final _AnalysisState _self;
  final $Res Function(_AnalysisState) _then;

/// Create a copy of AnalysisState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? request = null,Object? busy = null,Object? result = freezed,Object? message = freezed,}) {
  return _then(_AnalysisState(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as AnalysisRequest,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as Analysis?,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
