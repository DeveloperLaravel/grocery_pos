// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CatalogFilter {

 String get query; int? get category; int? get brand; int get activity; int get stock; int get sort; bool get missing; bool get grid;
/// Create a copy of CatalogFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFilterCopyWith<CatalogFilter> get copyWith => _$CatalogFilterCopyWithImpl<CatalogFilter>(this as CatalogFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.missing, missing) || other.missing == missing)&&(identical(other.grid, grid) || other.grid == grid));
}


@override
int get hashCode => Object.hash(runtimeType,query,category,brand,activity,stock,sort,missing,grid);

@override
String toString() {
  return 'CatalogFilter(query: $query, category: $category, brand: $brand, activity: $activity, stock: $stock, sort: $sort, missing: $missing, grid: $grid)';
}


}

/// @nodoc
abstract mixin class $CatalogFilterCopyWith<$Res>  {
  factory $CatalogFilterCopyWith(CatalogFilter value, $Res Function(CatalogFilter) _then) = _$CatalogFilterCopyWithImpl;
@useResult
$Res call({
 String query, int? category, int? brand, int activity, int stock, int sort, bool missing, bool grid
});




}
/// @nodoc
class _$CatalogFilterCopyWithImpl<$Res>
    implements $CatalogFilterCopyWith<$Res> {
  _$CatalogFilterCopyWithImpl(this._self, this._then);

  final CatalogFilter _self;
  final $Res Function(CatalogFilter) _then;

/// Create a copy of CatalogFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? category = freezed,Object? brand = freezed,Object? activity = null,Object? stock = null,Object? sort = null,Object? missing = null,Object? grid = null,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as int?,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as int,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as bool,grid: null == grid ? _self.grid : grid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogFilter].
extension CatalogFilterPatterns on CatalogFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogFilter value)  $default,){
final _that = this;
switch (_that) {
case _CatalogFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogFilter value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  int? category,  int? brand,  int activity,  int stock,  int sort,  bool missing,  bool grid)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogFilter() when $default != null:
return $default(_that.query,_that.category,_that.brand,_that.activity,_that.stock,_that.sort,_that.missing,_that.grid);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  int? category,  int? brand,  int activity,  int stock,  int sort,  bool missing,  bool grid)  $default,) {final _that = this;
switch (_that) {
case _CatalogFilter():
return $default(_that.query,_that.category,_that.brand,_that.activity,_that.stock,_that.sort,_that.missing,_that.grid);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  int? category,  int? brand,  int activity,  int stock,  int sort,  bool missing,  bool grid)?  $default,) {final _that = this;
switch (_that) {
case _CatalogFilter() when $default != null:
return $default(_that.query,_that.category,_that.brand,_that.activity,_that.stock,_that.sort,_that.missing,_that.grid);case _:
  return null;

}
}

}

/// @nodoc


class _CatalogFilter extends CatalogFilter {
  const _CatalogFilter({this.query = '', this.category, this.brand, this.activity = 0, this.stock = 0, this.sort = 0, this.missing = false, this.grid = true}): super._();
  

@override@JsonKey() final  String query;
@override final  int? category;
@override final  int? brand;
@override@JsonKey() final  int activity;
@override@JsonKey() final  int stock;
@override@JsonKey() final  int sort;
@override@JsonKey() final  bool missing;
@override@JsonKey() final  bool grid;

/// Create a copy of CatalogFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogFilterCopyWith<_CatalogFilter> get copyWith => __$CatalogFilterCopyWithImpl<_CatalogFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogFilter&&(identical(other.query, query) || other.query == query)&&(identical(other.category, category) || other.category == category)&&(identical(other.brand, brand) || other.brand == brand)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.stock, stock) || other.stock == stock)&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.missing, missing) || other.missing == missing)&&(identical(other.grid, grid) || other.grid == grid));
}


@override
int get hashCode => Object.hash(runtimeType,query,category,brand,activity,stock,sort,missing,grid);

@override
String toString() {
  return 'CatalogFilter(query: $query, category: $category, brand: $brand, activity: $activity, stock: $stock, sort: $sort, missing: $missing, grid: $grid)';
}


}

/// @nodoc
abstract mixin class _$CatalogFilterCopyWith<$Res> implements $CatalogFilterCopyWith<$Res> {
  factory _$CatalogFilterCopyWith(_CatalogFilter value, $Res Function(_CatalogFilter) _then) = __$CatalogFilterCopyWithImpl;
@override @useResult
$Res call({
 String query, int? category, int? brand, int activity, int stock, int sort, bool missing, bool grid
});




}
/// @nodoc
class __$CatalogFilterCopyWithImpl<$Res>
    implements _$CatalogFilterCopyWith<$Res> {
  __$CatalogFilterCopyWithImpl(this._self, this._then);

  final _CatalogFilter _self;
  final $Res Function(_CatalogFilter) _then;

/// Create a copy of CatalogFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? category = freezed,Object? brand = freezed,Object? activity = null,Object? stock = null,Object? sort = null,Object? missing = null,Object? grid = null,}) {
  return _then(_CatalogFilter(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as int?,brand: freezed == brand ? _self.brand : brand // ignore: cast_nullable_to_non_nullable
as int?,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as int,stock: null == stock ? _self.stock : stock // ignore: cast_nullable_to_non_nullable
as int,sort: null == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as int,missing: null == missing ? _self.missing : missing // ignore: cast_nullable_to_non_nullable
as bool,grid: null == grid ? _self.grid : grid // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
