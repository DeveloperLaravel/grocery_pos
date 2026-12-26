// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reports_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ReportsEvent {

 DateTime get start; DateTime get end;
/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportsEventCopyWith<ReportsEvent> get copyWith => _$ReportsEventCopyWithImpl<ReportsEvent>(this as ReportsEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsEvent&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'ReportsEvent(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class $ReportsEventCopyWith<$Res>  {
  factory $ReportsEventCopyWith(ReportsEvent value, $Res Function(ReportsEvent) _then) = _$ReportsEventCopyWithImpl;
@useResult
$Res call({
 DateTime start, DateTime end
});




}
/// @nodoc
class _$ReportsEventCopyWithImpl<$Res>
    implements $ReportsEventCopyWith<$Res> {
  _$ReportsEventCopyWithImpl(this._self, this._then);

  final ReportsEvent _self;
  final $Res Function(ReportsEvent) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,}) {
  return _then(_self.copyWith(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [ReportsEvent].
extension ReportsEventPatterns on ReportsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadReports value)?  load,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadReports() when load != null:
return load(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadReports value)  load,}){
final _that = this;
switch (_that) {
case LoadReports():
return load(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadReports value)?  load,}){
final _that = this;
switch (_that) {
case LoadReports() when load != null:
return load(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( DateTime start,  DateTime end)?  load,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadReports() when load != null:
return load(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( DateTime start,  DateTime end)  load,}) {final _that = this;
switch (_that) {
case LoadReports():
return load(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( DateTime start,  DateTime end)?  load,}) {final _that = this;
switch (_that) {
case LoadReports() when load != null:
return load(_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc


class LoadReports implements ReportsEvent {
  const LoadReports(this.start, this.end);
  

@override final  DateTime start;
@override final  DateTime end;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadReportsCopyWith<LoadReports> get copyWith => _$LoadReportsCopyWithImpl<LoadReports>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadReports&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}


@override
int get hashCode => Object.hash(runtimeType,start,end);

@override
String toString() {
  return 'ReportsEvent.load(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class $LoadReportsCopyWith<$Res> implements $ReportsEventCopyWith<$Res> {
  factory $LoadReportsCopyWith(LoadReports value, $Res Function(LoadReports) _then) = _$LoadReportsCopyWithImpl;
@override @useResult
$Res call({
 DateTime start, DateTime end
});




}
/// @nodoc
class _$LoadReportsCopyWithImpl<$Res>
    implements $LoadReportsCopyWith<$Res> {
  _$LoadReportsCopyWithImpl(this._self, this._then);

  final LoadReports _self;
  final $Res Function(LoadReports) _then;

/// Create a copy of ReportsEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,}) {
  return _then(LoadReports(
null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime,null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc
mixin _$ReportsState {

 bool get loading; DateTime? get start; DateTime? get end; SalesReportEntity? get summary; List<DailySalesReportEntity> get days; List<TopProductReportEntity> get products; String? get error;
/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReportsStateCopyWith<ReportsState> get copyWith => _$ReportsStateCopyWithImpl<ReportsState>(this as ReportsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReportsState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other.days, days)&&const DeepCollectionEquality().equals(other.products, products)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loading,start,end,summary,const DeepCollectionEquality().hash(days),const DeepCollectionEquality().hash(products),error);

@override
String toString() {
  return 'ReportsState(loading: $loading, start: $start, end: $end, summary: $summary, days: $days, products: $products, error: $error)';
}


}

/// @nodoc
abstract mixin class $ReportsStateCopyWith<$Res>  {
  factory $ReportsStateCopyWith(ReportsState value, $Res Function(ReportsState) _then) = _$ReportsStateCopyWithImpl;
@useResult
$Res call({
 bool loading, DateTime? start, DateTime? end, SalesReportEntity? summary, List<DailySalesReportEntity> days, List<TopProductReportEntity> products, String? error
});


$SalesReportEntityCopyWith<$Res>? get summary;

}
/// @nodoc
class _$ReportsStateCopyWithImpl<$Res>
    implements $ReportsStateCopyWith<$Res> {
  _$ReportsStateCopyWithImpl(this._self, this._then);

  final ReportsState _self;
  final $Res Function(ReportsState) _then;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loading = null,Object? start = freezed,Object? end = freezed,Object? summary = freezed,Object? days = null,Object? products = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as SalesReportEntity?,days: null == days ? _self.days : days // ignore: cast_nullable_to_non_nullable
as List<DailySalesReportEntity>,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<TopProductReportEntity>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesReportEntityCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $SalesReportEntityCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReportsState].
extension ReportsStatePatterns on ReportsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReportsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReportsState value)  $default,){
final _that = this;
switch (_that) {
case _ReportsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReportsState value)?  $default,){
final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool loading,  DateTime? start,  DateTime? end,  SalesReportEntity? summary,  List<DailySalesReportEntity> days,  List<TopProductReportEntity> products,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
return $default(_that.loading,_that.start,_that.end,_that.summary,_that.days,_that.products,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool loading,  DateTime? start,  DateTime? end,  SalesReportEntity? summary,  List<DailySalesReportEntity> days,  List<TopProductReportEntity> products,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ReportsState():
return $default(_that.loading,_that.start,_that.end,_that.summary,_that.days,_that.products,_that.error);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool loading,  DateTime? start,  DateTime? end,  SalesReportEntity? summary,  List<DailySalesReportEntity> days,  List<TopProductReportEntity> products,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ReportsState() when $default != null:
return $default(_that.loading,_that.start,_that.end,_that.summary,_that.days,_that.products,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ReportsState implements ReportsState {
  const _ReportsState({this.loading = false, this.start, this.end, this.summary, final  List<DailySalesReportEntity> days = const <DailySalesReportEntity>[], final  List<TopProductReportEntity> products = const <TopProductReportEntity>[], this.error}): _days = days,_products = products;
  

@override@JsonKey() final  bool loading;
@override final  DateTime? start;
@override final  DateTime? end;
@override final  SalesReportEntity? summary;
 final  List<DailySalesReportEntity> _days;
@override@JsonKey() List<DailySalesReportEntity> get days {
  if (_days is EqualUnmodifiableListView) return _days;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_days);
}

 final  List<TopProductReportEntity> _products;
@override@JsonKey() List<TopProductReportEntity> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override final  String? error;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReportsStateCopyWith<_ReportsState> get copyWith => __$ReportsStateCopyWithImpl<_ReportsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReportsState&&(identical(other.loading, loading) || other.loading == loading)&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end)&&(identical(other.summary, summary) || other.summary == summary)&&const DeepCollectionEquality().equals(other._days, _days)&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,loading,start,end,summary,const DeepCollectionEquality().hash(_days),const DeepCollectionEquality().hash(_products),error);

@override
String toString() {
  return 'ReportsState(loading: $loading, start: $start, end: $end, summary: $summary, days: $days, products: $products, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ReportsStateCopyWith<$Res> implements $ReportsStateCopyWith<$Res> {
  factory _$ReportsStateCopyWith(_ReportsState value, $Res Function(_ReportsState) _then) = __$ReportsStateCopyWithImpl;
@override @useResult
$Res call({
 bool loading, DateTime? start, DateTime? end, SalesReportEntity? summary, List<DailySalesReportEntity> days, List<TopProductReportEntity> products, String? error
});


@override $SalesReportEntityCopyWith<$Res>? get summary;

}
/// @nodoc
class __$ReportsStateCopyWithImpl<$Res>
    implements _$ReportsStateCopyWith<$Res> {
  __$ReportsStateCopyWithImpl(this._self, this._then);

  final _ReportsState _self;
  final $Res Function(_ReportsState) _then;

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loading = null,Object? start = freezed,Object? end = freezed,Object? summary = freezed,Object? days = null,Object? products = null,Object? error = freezed,}) {
  return _then(_ReportsState(
loading: null == loading ? _self.loading : loading // ignore: cast_nullable_to_non_nullable
as bool,start: freezed == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as DateTime?,end: freezed == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as DateTime?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as SalesReportEntity?,days: null == days ? _self._days : days // ignore: cast_nullable_to_non_nullable
as List<DailySalesReportEntity>,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<TopProductReportEntity>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ReportsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SalesReportEntityCopyWith<$Res>? get summary {
    if (_self.summary == null) {
    return null;
  }

  return $SalesReportEntityCopyWith<$Res>(_self.summary!, (value) {
    return _then(_self.copyWith(summary: value));
  });
}
}

// dart format on
