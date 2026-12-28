// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsEvent()';
}


}

/// @nodoc
class $ProductsEventCopyWith<$Res>  {
$ProductsEventCopyWith(ProductsEvent _, $Res Function(ProductsEvent) __);
}


/// Adds pattern-matching-related methods to [ProductsEvent].
extension ProductsEventPatterns on ProductsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoadProducts value)?  load,TResult Function( WatchProducts value)?  watch,TResult Function( GetProductByIdEvent value)?  getById,TResult Function( SearchProductsEvent value)?  search,TResult Function( WatchProductsByCategoryEvent value)?  watchByCategory,TResult Function( WatchProductsByBrandEvent value)?  watchByBrand,TResult Function( InsertProductEvent value)?  insert,TResult Function( CreateProductWithBaseUnitEvent value)?  createWithBaseUnit,TResult Function( UpdateProductEvent value)?  update,TResult Function( DeleteProductEvent value)?  delete,TResult Function( ClearProductFilters value)?  clearFilters,TResult Function( ClearProductSelection value)?  clearSelection,TResult Function( ProductsUpdated value)?  productsUpdated,TResult Function( ProductWatchFailed value)?  watchFailed,TResult Function( ImportDraftPhotos value)?  importPhotos,TResult Function( ChooseDraftPhoto value)?  primaryPhoto,TResult Function( RemoveDraftPhoto value)?  removePhoto,TResult Function( IndexChanged value)?  indexChanged,TResult Function( IndexFailed value)?  indexFailed,TResult Function( CatalogFilterChanged value)?  filterChanged,TResult Function( LoadCatalogOptions value)?  loadOptions,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoadProducts() when load != null:
return load(_that);case WatchProducts() when watch != null:
return watch(_that);case GetProductByIdEvent() when getById != null:
return getById(_that);case SearchProductsEvent() when search != null:
return search(_that);case WatchProductsByCategoryEvent() when watchByCategory != null:
return watchByCategory(_that);case WatchProductsByBrandEvent() when watchByBrand != null:
return watchByBrand(_that);case InsertProductEvent() when insert != null:
return insert(_that);case CreateProductWithBaseUnitEvent() when createWithBaseUnit != null:
return createWithBaseUnit(_that);case UpdateProductEvent() when update != null:
return update(_that);case DeleteProductEvent() when delete != null:
return delete(_that);case ClearProductFilters() when clearFilters != null:
return clearFilters(_that);case ClearProductSelection() when clearSelection != null:
return clearSelection(_that);case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that);case ProductWatchFailed() when watchFailed != null:
return watchFailed(_that);case ImportDraftPhotos() when importPhotos != null:
return importPhotos(_that);case ChooseDraftPhoto() when primaryPhoto != null:
return primaryPhoto(_that);case RemoveDraftPhoto() when removePhoto != null:
return removePhoto(_that);case IndexChanged() when indexChanged != null:
return indexChanged(_that);case IndexFailed() when indexFailed != null:
return indexFailed(_that);case CatalogFilterChanged() when filterChanged != null:
return filterChanged(_that);case LoadCatalogOptions() when loadOptions != null:
return loadOptions(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoadProducts value)  load,required TResult Function( WatchProducts value)  watch,required TResult Function( GetProductByIdEvent value)  getById,required TResult Function( SearchProductsEvent value)  search,required TResult Function( WatchProductsByCategoryEvent value)  watchByCategory,required TResult Function( WatchProductsByBrandEvent value)  watchByBrand,required TResult Function( InsertProductEvent value)  insert,required TResult Function( CreateProductWithBaseUnitEvent value)  createWithBaseUnit,required TResult Function( UpdateProductEvent value)  update,required TResult Function( DeleteProductEvent value)  delete,required TResult Function( ClearProductFilters value)  clearFilters,required TResult Function( ClearProductSelection value)  clearSelection,required TResult Function( ProductsUpdated value)  productsUpdated,required TResult Function( ProductWatchFailed value)  watchFailed,required TResult Function( ImportDraftPhotos value)  importPhotos,required TResult Function( ChooseDraftPhoto value)  primaryPhoto,required TResult Function( RemoveDraftPhoto value)  removePhoto,required TResult Function( IndexChanged value)  indexChanged,required TResult Function( IndexFailed value)  indexFailed,required TResult Function( CatalogFilterChanged value)  filterChanged,required TResult Function( LoadCatalogOptions value)  loadOptions,}){
final _that = this;
switch (_that) {
case LoadProducts():
return load(_that);case WatchProducts():
return watch(_that);case GetProductByIdEvent():
return getById(_that);case SearchProductsEvent():
return search(_that);case WatchProductsByCategoryEvent():
return watchByCategory(_that);case WatchProductsByBrandEvent():
return watchByBrand(_that);case InsertProductEvent():
return insert(_that);case CreateProductWithBaseUnitEvent():
return createWithBaseUnit(_that);case UpdateProductEvent():
return update(_that);case DeleteProductEvent():
return delete(_that);case ClearProductFilters():
return clearFilters(_that);case ClearProductSelection():
return clearSelection(_that);case ProductsUpdated():
return productsUpdated(_that);case ProductWatchFailed():
return watchFailed(_that);case ImportDraftPhotos():
return importPhotos(_that);case ChooseDraftPhoto():
return primaryPhoto(_that);case RemoveDraftPhoto():
return removePhoto(_that);case IndexChanged():
return indexChanged(_that);case IndexFailed():
return indexFailed(_that);case CatalogFilterChanged():
return filterChanged(_that);case LoadCatalogOptions():
return loadOptions(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoadProducts value)?  load,TResult? Function( WatchProducts value)?  watch,TResult? Function( GetProductByIdEvent value)?  getById,TResult? Function( SearchProductsEvent value)?  search,TResult? Function( WatchProductsByCategoryEvent value)?  watchByCategory,TResult? Function( WatchProductsByBrandEvent value)?  watchByBrand,TResult? Function( InsertProductEvent value)?  insert,TResult? Function( CreateProductWithBaseUnitEvent value)?  createWithBaseUnit,TResult? Function( UpdateProductEvent value)?  update,TResult? Function( DeleteProductEvent value)?  delete,TResult? Function( ClearProductFilters value)?  clearFilters,TResult? Function( ClearProductSelection value)?  clearSelection,TResult? Function( ProductsUpdated value)?  productsUpdated,TResult? Function( ProductWatchFailed value)?  watchFailed,TResult? Function( ImportDraftPhotos value)?  importPhotos,TResult? Function( ChooseDraftPhoto value)?  primaryPhoto,TResult? Function( RemoveDraftPhoto value)?  removePhoto,TResult? Function( IndexChanged value)?  indexChanged,TResult? Function( IndexFailed value)?  indexFailed,TResult? Function( CatalogFilterChanged value)?  filterChanged,TResult? Function( LoadCatalogOptions value)?  loadOptions,}){
final _that = this;
switch (_that) {
case LoadProducts() when load != null:
return load(_that);case WatchProducts() when watch != null:
return watch(_that);case GetProductByIdEvent() when getById != null:
return getById(_that);case SearchProductsEvent() when search != null:
return search(_that);case WatchProductsByCategoryEvent() when watchByCategory != null:
return watchByCategory(_that);case WatchProductsByBrandEvent() when watchByBrand != null:
return watchByBrand(_that);case InsertProductEvent() when insert != null:
return insert(_that);case CreateProductWithBaseUnitEvent() when createWithBaseUnit != null:
return createWithBaseUnit(_that);case UpdateProductEvent() when update != null:
return update(_that);case DeleteProductEvent() when delete != null:
return delete(_that);case ClearProductFilters() when clearFilters != null:
return clearFilters(_that);case ClearProductSelection() when clearSelection != null:
return clearSelection(_that);case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that);case ProductWatchFailed() when watchFailed != null:
return watchFailed(_that);case ImportDraftPhotos() when importPhotos != null:
return importPhotos(_that);case ChooseDraftPhoto() when primaryPhoto != null:
return primaryPhoto(_that);case RemoveDraftPhoto() when removePhoto != null:
return removePhoto(_that);case IndexChanged() when indexChanged != null:
return indexChanged(_that);case IndexFailed() when indexFailed != null:
return indexFailed(_that);case CatalogFilterChanged() when filterChanged != null:
return filterChanged(_that);case LoadCatalogOptions() when loadOptions != null:
return loadOptions(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function()?  watch,TResult Function( int id)?  getById,TResult Function( String query)?  search,TResult Function( int categoryId)?  watchByCategory,TResult Function( int brandId)?  watchByBrand,TResult Function( Product product)?  insert,TResult Function( Product product,  CatalogChanges? changes,  String unitName)?  createWithBaseUnit,TResult Function( int id,  Product product,  CatalogChanges? changes)?  update,TResult Function( int id)?  delete,TResult Function()?  clearFilters,TResult Function()?  clearSelection,TResult Function( List<Product> products)?  productsUpdated,TResult Function( String message)?  watchFailed,TResult Function( List<String> paths)?  importPhotos,TResult Function( String path)?  primaryPhoto,TResult Function( String path)?  removePhoto,TResult Function( CatalogIndex index)?  indexChanged,TResult Function( String message)?  indexFailed,TResult Function( CatalogFilter filter)?  filterChanged,TResult Function( int? productId)?  loadOptions,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoadProducts() when load != null:
return load();case WatchProducts() when watch != null:
return watch();case GetProductByIdEvent() when getById != null:
return getById(_that.id);case SearchProductsEvent() when search != null:
return search(_that.query);case WatchProductsByCategoryEvent() when watchByCategory != null:
return watchByCategory(_that.categoryId);case WatchProductsByBrandEvent() when watchByBrand != null:
return watchByBrand(_that.brandId);case InsertProductEvent() when insert != null:
return insert(_that.product);case CreateProductWithBaseUnitEvent() when createWithBaseUnit != null:
return createWithBaseUnit(_that.product,_that.changes,_that.unitName);case UpdateProductEvent() when update != null:
return update(_that.id,_that.product,_that.changes);case DeleteProductEvent() when delete != null:
return delete(_that.id);case ClearProductFilters() when clearFilters != null:
return clearFilters();case ClearProductSelection() when clearSelection != null:
return clearSelection();case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that.products);case ProductWatchFailed() when watchFailed != null:
return watchFailed(_that.message);case ImportDraftPhotos() when importPhotos != null:
return importPhotos(_that.paths);case ChooseDraftPhoto() when primaryPhoto != null:
return primaryPhoto(_that.path);case RemoveDraftPhoto() when removePhoto != null:
return removePhoto(_that.path);case IndexChanged() when indexChanged != null:
return indexChanged(_that.index);case IndexFailed() when indexFailed != null:
return indexFailed(_that.message);case CatalogFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case LoadCatalogOptions() when loadOptions != null:
return loadOptions(_that.productId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function()  watch,required TResult Function( int id)  getById,required TResult Function( String query)  search,required TResult Function( int categoryId)  watchByCategory,required TResult Function( int brandId)  watchByBrand,required TResult Function( Product product)  insert,required TResult Function( Product product,  CatalogChanges? changes,  String unitName)  createWithBaseUnit,required TResult Function( int id,  Product product,  CatalogChanges? changes)  update,required TResult Function( int id)  delete,required TResult Function()  clearFilters,required TResult Function()  clearSelection,required TResult Function( List<Product> products)  productsUpdated,required TResult Function( String message)  watchFailed,required TResult Function( List<String> paths)  importPhotos,required TResult Function( String path)  primaryPhoto,required TResult Function( String path)  removePhoto,required TResult Function( CatalogIndex index)  indexChanged,required TResult Function( String message)  indexFailed,required TResult Function( CatalogFilter filter)  filterChanged,required TResult Function( int? productId)  loadOptions,}) {final _that = this;
switch (_that) {
case LoadProducts():
return load();case WatchProducts():
return watch();case GetProductByIdEvent():
return getById(_that.id);case SearchProductsEvent():
return search(_that.query);case WatchProductsByCategoryEvent():
return watchByCategory(_that.categoryId);case WatchProductsByBrandEvent():
return watchByBrand(_that.brandId);case InsertProductEvent():
return insert(_that.product);case CreateProductWithBaseUnitEvent():
return createWithBaseUnit(_that.product,_that.changes,_that.unitName);case UpdateProductEvent():
return update(_that.id,_that.product,_that.changes);case DeleteProductEvent():
return delete(_that.id);case ClearProductFilters():
return clearFilters();case ClearProductSelection():
return clearSelection();case ProductsUpdated():
return productsUpdated(_that.products);case ProductWatchFailed():
return watchFailed(_that.message);case ImportDraftPhotos():
return importPhotos(_that.paths);case ChooseDraftPhoto():
return primaryPhoto(_that.path);case RemoveDraftPhoto():
return removePhoto(_that.path);case IndexChanged():
return indexChanged(_that.index);case IndexFailed():
return indexFailed(_that.message);case CatalogFilterChanged():
return filterChanged(_that.filter);case LoadCatalogOptions():
return loadOptions(_that.productId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function()?  watch,TResult? Function( int id)?  getById,TResult? Function( String query)?  search,TResult? Function( int categoryId)?  watchByCategory,TResult? Function( int brandId)?  watchByBrand,TResult? Function( Product product)?  insert,TResult? Function( Product product,  CatalogChanges? changes,  String unitName)?  createWithBaseUnit,TResult? Function( int id,  Product product,  CatalogChanges? changes)?  update,TResult? Function( int id)?  delete,TResult? Function()?  clearFilters,TResult? Function()?  clearSelection,TResult? Function( List<Product> products)?  productsUpdated,TResult? Function( String message)?  watchFailed,TResult? Function( List<String> paths)?  importPhotos,TResult? Function( String path)?  primaryPhoto,TResult? Function( String path)?  removePhoto,TResult? Function( CatalogIndex index)?  indexChanged,TResult? Function( String message)?  indexFailed,TResult? Function( CatalogFilter filter)?  filterChanged,TResult? Function( int? productId)?  loadOptions,}) {final _that = this;
switch (_that) {
case LoadProducts() when load != null:
return load();case WatchProducts() when watch != null:
return watch();case GetProductByIdEvent() when getById != null:
return getById(_that.id);case SearchProductsEvent() when search != null:
return search(_that.query);case WatchProductsByCategoryEvent() when watchByCategory != null:
return watchByCategory(_that.categoryId);case WatchProductsByBrandEvent() when watchByBrand != null:
return watchByBrand(_that.brandId);case InsertProductEvent() when insert != null:
return insert(_that.product);case CreateProductWithBaseUnitEvent() when createWithBaseUnit != null:
return createWithBaseUnit(_that.product,_that.changes,_that.unitName);case UpdateProductEvent() when update != null:
return update(_that.id,_that.product,_that.changes);case DeleteProductEvent() when delete != null:
return delete(_that.id);case ClearProductFilters() when clearFilters != null:
return clearFilters();case ClearProductSelection() when clearSelection != null:
return clearSelection();case ProductsUpdated() when productsUpdated != null:
return productsUpdated(_that.products);case ProductWatchFailed() when watchFailed != null:
return watchFailed(_that.message);case ImportDraftPhotos() when importPhotos != null:
return importPhotos(_that.paths);case ChooseDraftPhoto() when primaryPhoto != null:
return primaryPhoto(_that.path);case RemoveDraftPhoto() when removePhoto != null:
return removePhoto(_that.path);case IndexChanged() when indexChanged != null:
return indexChanged(_that.index);case IndexFailed() when indexFailed != null:
return indexFailed(_that.message);case CatalogFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case LoadCatalogOptions() when loadOptions != null:
return loadOptions(_that.productId);case _:
  return null;

}
}

}

/// @nodoc


class LoadProducts implements ProductsEvent {
  const LoadProducts();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadProducts);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsEvent.load()';
}


}




/// @nodoc


class WatchProducts implements ProductsEvent {
  const WatchProducts();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchProducts);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsEvent.watch()';
}


}




/// @nodoc


class GetProductByIdEvent implements ProductsEvent {
  const GetProductByIdEvent({required this.id});
  

 final  int id;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GetProductByIdEventCopyWith<GetProductByIdEvent> get copyWith => _$GetProductByIdEventCopyWithImpl<GetProductByIdEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GetProductByIdEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ProductsEvent.getById(id: $id)';
}


}

/// @nodoc
abstract mixin class $GetProductByIdEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $GetProductByIdEventCopyWith(GetProductByIdEvent value, $Res Function(GetProductByIdEvent) _then) = _$GetProductByIdEventCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$GetProductByIdEventCopyWithImpl<$Res>
    implements $GetProductByIdEventCopyWith<$Res> {
  _$GetProductByIdEventCopyWithImpl(this._self, this._then);

  final GetProductByIdEvent _self;
  final $Res Function(GetProductByIdEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(GetProductByIdEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class SearchProductsEvent implements ProductsEvent {
  const SearchProductsEvent(this.query);
  

 final  String query;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchProductsEventCopyWith<SearchProductsEvent> get copyWith => _$SearchProductsEventCopyWithImpl<SearchProductsEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchProductsEvent&&(identical(other.query, query) || other.query == query));
}


@override
int get hashCode => Object.hash(runtimeType,query);

@override
String toString() {
  return 'ProductsEvent.search(query: $query)';
}


}

/// @nodoc
abstract mixin class $SearchProductsEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $SearchProductsEventCopyWith(SearchProductsEvent value, $Res Function(SearchProductsEvent) _then) = _$SearchProductsEventCopyWithImpl;
@useResult
$Res call({
 String query
});




}
/// @nodoc
class _$SearchProductsEventCopyWithImpl<$Res>
    implements $SearchProductsEventCopyWith<$Res> {
  _$SearchProductsEventCopyWithImpl(this._self, this._then);

  final SearchProductsEvent _self;
  final $Res Function(SearchProductsEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? query = null,}) {
  return _then(SearchProductsEvent(
null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class WatchProductsByCategoryEvent implements ProductsEvent {
  const WatchProductsByCategoryEvent({required this.categoryId});
  

 final  int categoryId;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchProductsByCategoryEventCopyWith<WatchProductsByCategoryEvent> get copyWith => _$WatchProductsByCategoryEventCopyWithImpl<WatchProductsByCategoryEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchProductsByCategoryEvent&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId));
}


@override
int get hashCode => Object.hash(runtimeType,categoryId);

@override
String toString() {
  return 'ProductsEvent.watchByCategory(categoryId: $categoryId)';
}


}

/// @nodoc
abstract mixin class $WatchProductsByCategoryEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $WatchProductsByCategoryEventCopyWith(WatchProductsByCategoryEvent value, $Res Function(WatchProductsByCategoryEvent) _then) = _$WatchProductsByCategoryEventCopyWithImpl;
@useResult
$Res call({
 int categoryId
});




}
/// @nodoc
class _$WatchProductsByCategoryEventCopyWithImpl<$Res>
    implements $WatchProductsByCategoryEventCopyWith<$Res> {
  _$WatchProductsByCategoryEventCopyWithImpl(this._self, this._then);

  final WatchProductsByCategoryEvent _self;
  final $Res Function(WatchProductsByCategoryEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? categoryId = null,}) {
  return _then(WatchProductsByCategoryEvent(
categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class WatchProductsByBrandEvent implements ProductsEvent {
  const WatchProductsByBrandEvent({required this.brandId});
  

 final  int brandId;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WatchProductsByBrandEventCopyWith<WatchProductsByBrandEvent> get copyWith => _$WatchProductsByBrandEventCopyWithImpl<WatchProductsByBrandEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WatchProductsByBrandEvent&&(identical(other.brandId, brandId) || other.brandId == brandId));
}


@override
int get hashCode => Object.hash(runtimeType,brandId);

@override
String toString() {
  return 'ProductsEvent.watchByBrand(brandId: $brandId)';
}


}

/// @nodoc
abstract mixin class $WatchProductsByBrandEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $WatchProductsByBrandEventCopyWith(WatchProductsByBrandEvent value, $Res Function(WatchProductsByBrandEvent) _then) = _$WatchProductsByBrandEventCopyWithImpl;
@useResult
$Res call({
 int brandId
});




}
/// @nodoc
class _$WatchProductsByBrandEventCopyWithImpl<$Res>
    implements $WatchProductsByBrandEventCopyWith<$Res> {
  _$WatchProductsByBrandEventCopyWithImpl(this._self, this._then);

  final WatchProductsByBrandEvent _self;
  final $Res Function(WatchProductsByBrandEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? brandId = null,}) {
  return _then(WatchProductsByBrandEvent(
brandId: null == brandId ? _self.brandId : brandId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class InsertProductEvent implements ProductsEvent {
  const InsertProductEvent(this.product);
  

 final  Product product;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsertProductEventCopyWith<InsertProductEvent> get copyWith => _$InsertProductEventCopyWithImpl<InsertProductEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsertProductEvent&&(identical(other.product, product) || other.product == product));
}


@override
int get hashCode => Object.hash(runtimeType,product);

@override
String toString() {
  return 'ProductsEvent.insert(product: $product)';
}


}

/// @nodoc
abstract mixin class $InsertProductEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $InsertProductEventCopyWith(InsertProductEvent value, $Res Function(InsertProductEvent) _then) = _$InsertProductEventCopyWithImpl;
@useResult
$Res call({
 Product product
});




}
/// @nodoc
class _$InsertProductEventCopyWithImpl<$Res>
    implements $InsertProductEventCopyWith<$Res> {
  _$InsertProductEventCopyWithImpl(this._self, this._then);

  final InsertProductEvent _self;
  final $Res Function(InsertProductEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,}) {
  return _then(InsertProductEvent(
null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,
  ));
}


}

/// @nodoc


class CreateProductWithBaseUnitEvent implements ProductsEvent {
  const CreateProductWithBaseUnitEvent({required this.product, this.changes, required this.unitName});
  

 final  Product product;
 final  CatalogChanges? changes;
 final  String unitName;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateProductWithBaseUnitEventCopyWith<CreateProductWithBaseUnitEvent> get copyWith => _$CreateProductWithBaseUnitEventCopyWithImpl<CreateProductWithBaseUnitEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateProductWithBaseUnitEvent&&(identical(other.product, product) || other.product == product)&&(identical(other.changes, changes) || other.changes == changes)&&(identical(other.unitName, unitName) || other.unitName == unitName));
}


@override
int get hashCode => Object.hash(runtimeType,product,changes,unitName);

@override
String toString() {
  return 'ProductsEvent.createWithBaseUnit(product: $product, changes: $changes, unitName: $unitName)';
}


}

/// @nodoc
abstract mixin class $CreateProductWithBaseUnitEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $CreateProductWithBaseUnitEventCopyWith(CreateProductWithBaseUnitEvent value, $Res Function(CreateProductWithBaseUnitEvent) _then) = _$CreateProductWithBaseUnitEventCopyWithImpl;
@useResult
$Res call({
 Product product, CatalogChanges? changes, String unitName
});




}
/// @nodoc
class _$CreateProductWithBaseUnitEventCopyWithImpl<$Res>
    implements $CreateProductWithBaseUnitEventCopyWith<$Res> {
  _$CreateProductWithBaseUnitEventCopyWithImpl(this._self, this._then);

  final CreateProductWithBaseUnitEvent _self;
  final $Res Function(CreateProductWithBaseUnitEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? product = null,Object? changes = freezed,Object? unitName = null,}) {
  return _then(CreateProductWithBaseUnitEvent(
product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,changes: freezed == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as CatalogChanges?,unitName: null == unitName ? _self.unitName : unitName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateProductEvent implements ProductsEvent {
  const UpdateProductEvent({required this.id, required this.product, this.changes});
  

 final  int id;
 final  Product product;
 final  CatalogChanges? changes;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateProductEventCopyWith<UpdateProductEvent> get copyWith => _$UpdateProductEventCopyWithImpl<UpdateProductEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProductEvent&&(identical(other.id, id) || other.id == id)&&(identical(other.product, product) || other.product == product)&&(identical(other.changes, changes) || other.changes == changes));
}


@override
int get hashCode => Object.hash(runtimeType,id,product,changes);

@override
String toString() {
  return 'ProductsEvent.update(id: $id, product: $product, changes: $changes)';
}


}

/// @nodoc
abstract mixin class $UpdateProductEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $UpdateProductEventCopyWith(UpdateProductEvent value, $Res Function(UpdateProductEvent) _then) = _$UpdateProductEventCopyWithImpl;
@useResult
$Res call({
 int id, Product product, CatalogChanges? changes
});




}
/// @nodoc
class _$UpdateProductEventCopyWithImpl<$Res>
    implements $UpdateProductEventCopyWith<$Res> {
  _$UpdateProductEventCopyWithImpl(this._self, this._then);

  final UpdateProductEvent _self;
  final $Res Function(UpdateProductEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? product = null,Object? changes = freezed,}) {
  return _then(UpdateProductEvent(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,product: null == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as Product,changes: freezed == changes ? _self.changes : changes // ignore: cast_nullable_to_non_nullable
as CatalogChanges?,
  ));
}


}

/// @nodoc


class DeleteProductEvent implements ProductsEvent {
  const DeleteProductEvent(this.id);
  

 final  int id;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteProductEventCopyWith<DeleteProductEvent> get copyWith => _$DeleteProductEventCopyWithImpl<DeleteProductEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteProductEvent&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode => Object.hash(runtimeType,id);

@override
String toString() {
  return 'ProductsEvent.delete(id: $id)';
}


}

/// @nodoc
abstract mixin class $DeleteProductEventCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $DeleteProductEventCopyWith(DeleteProductEvent value, $Res Function(DeleteProductEvent) _then) = _$DeleteProductEventCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class _$DeleteProductEventCopyWithImpl<$Res>
    implements $DeleteProductEventCopyWith<$Res> {
  _$DeleteProductEventCopyWithImpl(this._self, this._then);

  final DeleteProductEvent _self;
  final $Res Function(DeleteProductEvent) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(DeleteProductEvent(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ClearProductFilters implements ProductsEvent {
  const ClearProductFilters();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearProductFilters);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsEvent.clearFilters()';
}


}




/// @nodoc


class ClearProductSelection implements ProductsEvent {
  const ClearProductSelection();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ClearProductSelection);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsEvent.clearSelection()';
}


}




/// @nodoc


class ProductsUpdated implements ProductsEvent {
  const ProductsUpdated({required final  List<Product> products}): _products = products;
  

 final  List<Product> _products;
 List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsUpdatedCopyWith<ProductsUpdated> get copyWith => _$ProductsUpdatedCopyWithImpl<ProductsUpdated>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsUpdated&&const DeepCollectionEquality().equals(other._products, _products));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));

@override
String toString() {
  return 'ProductsEvent.productsUpdated(products: $products)';
}


}

/// @nodoc
abstract mixin class $ProductsUpdatedCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $ProductsUpdatedCopyWith(ProductsUpdated value, $Res Function(ProductsUpdated) _then) = _$ProductsUpdatedCopyWithImpl;
@useResult
$Res call({
 List<Product> products
});




}
/// @nodoc
class _$ProductsUpdatedCopyWithImpl<$Res>
    implements $ProductsUpdatedCopyWith<$Res> {
  _$ProductsUpdatedCopyWithImpl(this._self, this._then);

  final ProductsUpdated _self;
  final $Res Function(ProductsUpdated) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(ProductsUpdated(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,
  ));
}


}

/// @nodoc


class ProductWatchFailed implements ProductsEvent {
  const ProductWatchFailed({required this.message});
  

 final  String message;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductWatchFailedCopyWith<ProductWatchFailed> get copyWith => _$ProductWatchFailedCopyWithImpl<ProductWatchFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductWatchFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProductsEvent.watchFailed(message: $message)';
}


}

/// @nodoc
abstract mixin class $ProductWatchFailedCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $ProductWatchFailedCopyWith(ProductWatchFailed value, $Res Function(ProductWatchFailed) _then) = _$ProductWatchFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ProductWatchFailedCopyWithImpl<$Res>
    implements $ProductWatchFailedCopyWith<$Res> {
  _$ProductWatchFailedCopyWithImpl(this._self, this._then);

  final ProductWatchFailed _self;
  final $Res Function(ProductWatchFailed) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ProductWatchFailed(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ImportDraftPhotos implements ProductsEvent {
  const ImportDraftPhotos(final  List<String> paths): _paths = paths;
  

 final  List<String> _paths;
 List<String> get paths {
  if (_paths is EqualUnmodifiableListView) return _paths;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_paths);
}


/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImportDraftPhotosCopyWith<ImportDraftPhotos> get copyWith => _$ImportDraftPhotosCopyWithImpl<ImportDraftPhotos>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImportDraftPhotos&&const DeepCollectionEquality().equals(other._paths, _paths));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_paths));

@override
String toString() {
  return 'ProductsEvent.importPhotos(paths: $paths)';
}


}

/// @nodoc
abstract mixin class $ImportDraftPhotosCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $ImportDraftPhotosCopyWith(ImportDraftPhotos value, $Res Function(ImportDraftPhotos) _then) = _$ImportDraftPhotosCopyWithImpl;
@useResult
$Res call({
 List<String> paths
});




}
/// @nodoc
class _$ImportDraftPhotosCopyWithImpl<$Res>
    implements $ImportDraftPhotosCopyWith<$Res> {
  _$ImportDraftPhotosCopyWithImpl(this._self, this._then);

  final ImportDraftPhotos _self;
  final $Res Function(ImportDraftPhotos) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? paths = null,}) {
  return _then(ImportDraftPhotos(
null == paths ? _self._paths : paths // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc


class ChooseDraftPhoto implements ProductsEvent {
  const ChooseDraftPhoto(this.path);
  

 final  String path;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChooseDraftPhotoCopyWith<ChooseDraftPhoto> get copyWith => _$ChooseDraftPhotoCopyWithImpl<ChooseDraftPhoto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChooseDraftPhoto&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode => Object.hash(runtimeType,path);

@override
String toString() {
  return 'ProductsEvent.primaryPhoto(path: $path)';
}


}

/// @nodoc
abstract mixin class $ChooseDraftPhotoCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $ChooseDraftPhotoCopyWith(ChooseDraftPhoto value, $Res Function(ChooseDraftPhoto) _then) = _$ChooseDraftPhotoCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$ChooseDraftPhotoCopyWithImpl<$Res>
    implements $ChooseDraftPhotoCopyWith<$Res> {
  _$ChooseDraftPhotoCopyWithImpl(this._self, this._then);

  final ChooseDraftPhoto _self;
  final $Res Function(ChooseDraftPhoto) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(ChooseDraftPhoto(
null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class RemoveDraftPhoto implements ProductsEvent {
  const RemoveDraftPhoto(this.path);
  

 final  String path;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RemoveDraftPhotoCopyWith<RemoveDraftPhoto> get copyWith => _$RemoveDraftPhotoCopyWithImpl<RemoveDraftPhoto>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoveDraftPhoto&&(identical(other.path, path) || other.path == path));
}


@override
int get hashCode => Object.hash(runtimeType,path);

@override
String toString() {
  return 'ProductsEvent.removePhoto(path: $path)';
}


}

/// @nodoc
abstract mixin class $RemoveDraftPhotoCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $RemoveDraftPhotoCopyWith(RemoveDraftPhoto value, $Res Function(RemoveDraftPhoto) _then) = _$RemoveDraftPhotoCopyWithImpl;
@useResult
$Res call({
 String path
});




}
/// @nodoc
class _$RemoveDraftPhotoCopyWithImpl<$Res>
    implements $RemoveDraftPhotoCopyWith<$Res> {
  _$RemoveDraftPhotoCopyWithImpl(this._self, this._then);

  final RemoveDraftPhoto _self;
  final $Res Function(RemoveDraftPhoto) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? path = null,}) {
  return _then(RemoveDraftPhoto(
null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class IndexChanged implements ProductsEvent {
  const IndexChanged(this.index);
  

 final  CatalogIndex index;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IndexChangedCopyWith<IndexChanged> get copyWith => _$IndexChangedCopyWithImpl<IndexChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IndexChanged&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'ProductsEvent.indexChanged(index: $index)';
}


}

/// @nodoc
abstract mixin class $IndexChangedCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $IndexChangedCopyWith(IndexChanged value, $Res Function(IndexChanged) _then) = _$IndexChangedCopyWithImpl;
@useResult
$Res call({
 CatalogIndex index
});




}
/// @nodoc
class _$IndexChangedCopyWithImpl<$Res>
    implements $IndexChangedCopyWith<$Res> {
  _$IndexChangedCopyWithImpl(this._self, this._then);

  final IndexChanged _self;
  final $Res Function(IndexChanged) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(IndexChanged(
null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as CatalogIndex,
  ));
}


}

/// @nodoc


class IndexFailed implements ProductsEvent {
  const IndexFailed(this.message);
  

 final  String message;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IndexFailedCopyWith<IndexFailed> get copyWith => _$IndexFailedCopyWithImpl<IndexFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IndexFailed&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ProductsEvent.indexFailed(message: $message)';
}


}

/// @nodoc
abstract mixin class $IndexFailedCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $IndexFailedCopyWith(IndexFailed value, $Res Function(IndexFailed) _then) = _$IndexFailedCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$IndexFailedCopyWithImpl<$Res>
    implements $IndexFailedCopyWith<$Res> {
  _$IndexFailedCopyWithImpl(this._self, this._then);

  final IndexFailed _self;
  final $Res Function(IndexFailed) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(IndexFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CatalogFilterChanged implements ProductsEvent {
  const CatalogFilterChanged(this.filter);
  

 final  CatalogFilter filter;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogFilterChangedCopyWith<CatalogFilterChanged> get copyWith => _$CatalogFilterChangedCopyWithImpl<CatalogFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogFilterChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hash(runtimeType,filter);

@override
String toString() {
  return 'ProductsEvent.filterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $CatalogFilterChangedCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $CatalogFilterChangedCopyWith(CatalogFilterChanged value, $Res Function(CatalogFilterChanged) _then) = _$CatalogFilterChangedCopyWithImpl;
@useResult
$Res call({
 CatalogFilter filter
});


$CatalogFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$CatalogFilterChangedCopyWithImpl<$Res>
    implements $CatalogFilterChangedCopyWith<$Res> {
  _$CatalogFilterChangedCopyWithImpl(this._self, this._then);

  final CatalogFilterChanged _self;
  final $Res Function(CatalogFilterChanged) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(CatalogFilterChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CatalogFilter,
  ));
}

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFilterCopyWith<$Res> get filter {
  
  return $CatalogFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

/// @nodoc


class LoadCatalogOptions implements ProductsEvent {
  const LoadCatalogOptions(this.productId);
  

 final  int? productId;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoadCatalogOptionsCopyWith<LoadCatalogOptions> get copyWith => _$LoadCatalogOptionsCopyWithImpl<LoadCatalogOptions>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadCatalogOptions&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'ProductsEvent.loadOptions(productId: $productId)';
}


}

/// @nodoc
abstract mixin class $LoadCatalogOptionsCopyWith<$Res> implements $ProductsEventCopyWith<$Res> {
  factory $LoadCatalogOptionsCopyWith(LoadCatalogOptions value, $Res Function(LoadCatalogOptions) _then) = _$LoadCatalogOptionsCopyWithImpl;
@useResult
$Res call({
 int? productId
});




}
/// @nodoc
class _$LoadCatalogOptionsCopyWithImpl<$Res>
    implements $LoadCatalogOptionsCopyWith<$Res> {
  _$LoadCatalogOptionsCopyWithImpl(this._self, this._then);

  final LoadCatalogOptions _self;
  final $Res Function(LoadCatalogOptions) _then;

/// Create a copy of ProductsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = freezed,}) {
  return _then(LoadCatalogOptions(
freezed == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
