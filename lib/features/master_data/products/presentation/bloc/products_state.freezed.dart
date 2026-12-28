// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductsState {

 ProductsStatus get status; List<Product> get products; Product? get selectedProduct; String get searchQuery; int? get selectedCategoryId; int? get selectedBrandId; bool get isLoading; bool get isWatching; bool get isSubmitting; int? get lastInsertedId; String? get errorMessage; String? get successMessage; List<String> get draftPhotos; bool get importing; CatalogIndex? get index; String? get indexError; ProductOptions? get options; String? get optionsError; int get optionsRevision; CatalogFilter get filter;
/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsStateCopyWith<ProductsState> get copyWith => _$ProductsStateCopyWithImpl<ProductsState>(this as ProductsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.products, products)&&(identical(other.selectedProduct, selectedProduct) || other.selectedProduct == selectedProduct)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.selectedCategoryId, selectedCategoryId) || other.selectedCategoryId == selectedCategoryId)&&(identical(other.selectedBrandId, selectedBrandId) || other.selectedBrandId == selectedBrandId)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isWatching, isWatching) || other.isWatching == isWatching)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.lastInsertedId, lastInsertedId) || other.lastInsertedId == lastInsertedId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&const DeepCollectionEquality().equals(other.draftPhotos, draftPhotos)&&(identical(other.importing, importing) || other.importing == importing)&&(identical(other.index, index) || other.index == index)&&(identical(other.indexError, indexError) || other.indexError == indexError)&&(identical(other.options, options) || other.options == options)&&(identical(other.optionsError, optionsError) || other.optionsError == optionsError)&&(identical(other.optionsRevision, optionsRevision) || other.optionsRevision == optionsRevision)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hashAll([runtimeType,status,const DeepCollectionEquality().hash(products),selectedProduct,searchQuery,selectedCategoryId,selectedBrandId,isLoading,isWatching,isSubmitting,lastInsertedId,errorMessage,successMessage,const DeepCollectionEquality().hash(draftPhotos),importing,index,indexError,options,optionsError,optionsRevision,filter]);

@override
String toString() {
  return 'ProductsState(status: $status, products: $products, selectedProduct: $selectedProduct, searchQuery: $searchQuery, selectedCategoryId: $selectedCategoryId, selectedBrandId: $selectedBrandId, isLoading: $isLoading, isWatching: $isWatching, isSubmitting: $isSubmitting, lastInsertedId: $lastInsertedId, errorMessage: $errorMessage, successMessage: $successMessage, draftPhotos: $draftPhotos, importing: $importing, index: $index, indexError: $indexError, options: $options, optionsError: $optionsError, optionsRevision: $optionsRevision, filter: $filter)';
}


}

/// @nodoc
abstract mixin class $ProductsStateCopyWith<$Res>  {
  factory $ProductsStateCopyWith(ProductsState value, $Res Function(ProductsState) _then) = _$ProductsStateCopyWithImpl;
@useResult
$Res call({
 ProductsStatus status, List<Product> products, Product? selectedProduct, String searchQuery, int? selectedCategoryId, int? selectedBrandId, bool isLoading, bool isWatching, bool isSubmitting, int? lastInsertedId, String? errorMessage, String? successMessage, List<String> draftPhotos, bool importing, CatalogIndex? index, String? indexError, ProductOptions? options, String? optionsError, int optionsRevision, CatalogFilter filter
});


$CatalogFilterCopyWith<$Res> get filter;

}
/// @nodoc
class _$ProductsStateCopyWithImpl<$Res>
    implements $ProductsStateCopyWith<$Res> {
  _$ProductsStateCopyWithImpl(this._self, this._then);

  final ProductsState _self;
  final $Res Function(ProductsState) _then;

/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? products = null,Object? selectedProduct = freezed,Object? searchQuery = null,Object? selectedCategoryId = freezed,Object? selectedBrandId = freezed,Object? isLoading = null,Object? isWatching = null,Object? isSubmitting = null,Object? lastInsertedId = freezed,Object? errorMessage = freezed,Object? successMessage = freezed,Object? draftPhotos = null,Object? importing = null,Object? index = freezed,Object? indexError = freezed,Object? options = freezed,Object? optionsError = freezed,Object? optionsRevision = null,Object? filter = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductsStatus,products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,selectedProduct: freezed == selectedProduct ? _self.selectedProduct : selectedProduct // ignore: cast_nullable_to_non_nullable
as Product?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedCategoryId: freezed == selectedCategoryId ? _self.selectedCategoryId : selectedCategoryId // ignore: cast_nullable_to_non_nullable
as int?,selectedBrandId: freezed == selectedBrandId ? _self.selectedBrandId : selectedBrandId // ignore: cast_nullable_to_non_nullable
as int?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isWatching: null == isWatching ? _self.isWatching : isWatching // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,lastInsertedId: freezed == lastInsertedId ? _self.lastInsertedId : lastInsertedId // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,draftPhotos: null == draftPhotos ? _self.draftPhotos : draftPhotos // ignore: cast_nullable_to_non_nullable
as List<String>,importing: null == importing ? _self.importing : importing // ignore: cast_nullable_to_non_nullable
as bool,index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as CatalogIndex?,indexError: freezed == indexError ? _self.indexError : indexError // ignore: cast_nullable_to_non_nullable
as String?,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as ProductOptions?,optionsError: freezed == optionsError ? _self.optionsError : optionsError // ignore: cast_nullable_to_non_nullable
as String?,optionsRevision: null == optionsRevision ? _self.optionsRevision : optionsRevision // ignore: cast_nullable_to_non_nullable
as int,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CatalogFilter,
  ));
}
/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFilterCopyWith<$Res> get filter {
  
  return $CatalogFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductsState].
extension ProductsStatePatterns on ProductsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductsState value)  $default,){
final _that = this;
switch (_that) {
case _ProductsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductsState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ProductsStatus status,  List<Product> products,  Product? selectedProduct,  String searchQuery,  int? selectedCategoryId,  int? selectedBrandId,  bool isLoading,  bool isWatching,  bool isSubmitting,  int? lastInsertedId,  String? errorMessage,  String? successMessage,  List<String> draftPhotos,  bool importing,  CatalogIndex? index,  String? indexError,  ProductOptions? options,  String? optionsError,  int optionsRevision,  CatalogFilter filter)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
return $default(_that.status,_that.products,_that.selectedProduct,_that.searchQuery,_that.selectedCategoryId,_that.selectedBrandId,_that.isLoading,_that.isWatching,_that.isSubmitting,_that.lastInsertedId,_that.errorMessage,_that.successMessage,_that.draftPhotos,_that.importing,_that.index,_that.indexError,_that.options,_that.optionsError,_that.optionsRevision,_that.filter);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ProductsStatus status,  List<Product> products,  Product? selectedProduct,  String searchQuery,  int? selectedCategoryId,  int? selectedBrandId,  bool isLoading,  bool isWatching,  bool isSubmitting,  int? lastInsertedId,  String? errorMessage,  String? successMessage,  List<String> draftPhotos,  bool importing,  CatalogIndex? index,  String? indexError,  ProductOptions? options,  String? optionsError,  int optionsRevision,  CatalogFilter filter)  $default,) {final _that = this;
switch (_that) {
case _ProductsState():
return $default(_that.status,_that.products,_that.selectedProduct,_that.searchQuery,_that.selectedCategoryId,_that.selectedBrandId,_that.isLoading,_that.isWatching,_that.isSubmitting,_that.lastInsertedId,_that.errorMessage,_that.successMessage,_that.draftPhotos,_that.importing,_that.index,_that.indexError,_that.options,_that.optionsError,_that.optionsRevision,_that.filter);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ProductsStatus status,  List<Product> products,  Product? selectedProduct,  String searchQuery,  int? selectedCategoryId,  int? selectedBrandId,  bool isLoading,  bool isWatching,  bool isSubmitting,  int? lastInsertedId,  String? errorMessage,  String? successMessage,  List<String> draftPhotos,  bool importing,  CatalogIndex? index,  String? indexError,  ProductOptions? options,  String? optionsError,  int optionsRevision,  CatalogFilter filter)?  $default,) {final _that = this;
switch (_that) {
case _ProductsState() when $default != null:
return $default(_that.status,_that.products,_that.selectedProduct,_that.searchQuery,_that.selectedCategoryId,_that.selectedBrandId,_that.isLoading,_that.isWatching,_that.isSubmitting,_that.lastInsertedId,_that.errorMessage,_that.successMessage,_that.draftPhotos,_that.importing,_that.index,_that.indexError,_that.options,_that.optionsError,_that.optionsRevision,_that.filter);case _:
  return null;

}
}

}

/// @nodoc


class _ProductsState extends ProductsState {
  const _ProductsState({this.status = ProductsStatus.initial, final  List<Product> products = const <Product>[], this.selectedProduct, this.searchQuery = '', this.selectedCategoryId, this.selectedBrandId, this.isLoading = false, this.isWatching = false, this.isSubmitting = false, this.lastInsertedId, this.errorMessage, this.successMessage, final  List<String> draftPhotos = const <String>[], this.importing = false, this.index, this.indexError, this.options, this.optionsError, this.optionsRevision = 0, this.filter = const CatalogFilter()}): _products = products,_draftPhotos = draftPhotos,super._();
  

@override@JsonKey() final  ProductsStatus status;
 final  List<Product> _products;
@override@JsonKey() List<Product> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override final  Product? selectedProduct;
@override@JsonKey() final  String searchQuery;
@override final  int? selectedCategoryId;
@override final  int? selectedBrandId;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isWatching;
@override@JsonKey() final  bool isSubmitting;
@override final  int? lastInsertedId;
@override final  String? errorMessage;
@override final  String? successMessage;
 final  List<String> _draftPhotos;
@override@JsonKey() List<String> get draftPhotos {
  if (_draftPhotos is EqualUnmodifiableListView) return _draftPhotos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_draftPhotos);
}

@override@JsonKey() final  bool importing;
@override final  CatalogIndex? index;
@override final  String? indexError;
@override final  ProductOptions? options;
@override final  String? optionsError;
@override@JsonKey() final  int optionsRevision;
@override@JsonKey() final  CatalogFilter filter;

/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductsStateCopyWith<_ProductsState> get copyWith => __$ProductsStateCopyWithImpl<_ProductsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductsState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.selectedProduct, selectedProduct) || other.selectedProduct == selectedProduct)&&(identical(other.searchQuery, searchQuery) || other.searchQuery == searchQuery)&&(identical(other.selectedCategoryId, selectedCategoryId) || other.selectedCategoryId == selectedCategoryId)&&(identical(other.selectedBrandId, selectedBrandId) || other.selectedBrandId == selectedBrandId)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isWatching, isWatching) || other.isWatching == isWatching)&&(identical(other.isSubmitting, isSubmitting) || other.isSubmitting == isSubmitting)&&(identical(other.lastInsertedId, lastInsertedId) || other.lastInsertedId == lastInsertedId)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&const DeepCollectionEquality().equals(other._draftPhotos, _draftPhotos)&&(identical(other.importing, importing) || other.importing == importing)&&(identical(other.index, index) || other.index == index)&&(identical(other.indexError, indexError) || other.indexError == indexError)&&(identical(other.options, options) || other.options == options)&&(identical(other.optionsError, optionsError) || other.optionsError == optionsError)&&(identical(other.optionsRevision, optionsRevision) || other.optionsRevision == optionsRevision)&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode => Object.hashAll([runtimeType,status,const DeepCollectionEquality().hash(_products),selectedProduct,searchQuery,selectedCategoryId,selectedBrandId,isLoading,isWatching,isSubmitting,lastInsertedId,errorMessage,successMessage,const DeepCollectionEquality().hash(_draftPhotos),importing,index,indexError,options,optionsError,optionsRevision,filter]);

@override
String toString() {
  return 'ProductsState(status: $status, products: $products, selectedProduct: $selectedProduct, searchQuery: $searchQuery, selectedCategoryId: $selectedCategoryId, selectedBrandId: $selectedBrandId, isLoading: $isLoading, isWatching: $isWatching, isSubmitting: $isSubmitting, lastInsertedId: $lastInsertedId, errorMessage: $errorMessage, successMessage: $successMessage, draftPhotos: $draftPhotos, importing: $importing, index: $index, indexError: $indexError, options: $options, optionsError: $optionsError, optionsRevision: $optionsRevision, filter: $filter)';
}


}

/// @nodoc
abstract mixin class _$ProductsStateCopyWith<$Res> implements $ProductsStateCopyWith<$Res> {
  factory _$ProductsStateCopyWith(_ProductsState value, $Res Function(_ProductsState) _then) = __$ProductsStateCopyWithImpl;
@override @useResult
$Res call({
 ProductsStatus status, List<Product> products, Product? selectedProduct, String searchQuery, int? selectedCategoryId, int? selectedBrandId, bool isLoading, bool isWatching, bool isSubmitting, int? lastInsertedId, String? errorMessage, String? successMessage, List<String> draftPhotos, bool importing, CatalogIndex? index, String? indexError, ProductOptions? options, String? optionsError, int optionsRevision, CatalogFilter filter
});


@override $CatalogFilterCopyWith<$Res> get filter;

}
/// @nodoc
class __$ProductsStateCopyWithImpl<$Res>
    implements _$ProductsStateCopyWith<$Res> {
  __$ProductsStateCopyWithImpl(this._self, this._then);

  final _ProductsState _self;
  final $Res Function(_ProductsState) _then;

/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? products = null,Object? selectedProduct = freezed,Object? searchQuery = null,Object? selectedCategoryId = freezed,Object? selectedBrandId = freezed,Object? isLoading = null,Object? isWatching = null,Object? isSubmitting = null,Object? lastInsertedId = freezed,Object? errorMessage = freezed,Object? successMessage = freezed,Object? draftPhotos = null,Object? importing = null,Object? index = freezed,Object? indexError = freezed,Object? options = freezed,Object? optionsError = freezed,Object? optionsRevision = null,Object? filter = null,}) {
  return _then(_ProductsState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProductsStatus,products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<Product>,selectedProduct: freezed == selectedProduct ? _self.selectedProduct : selectedProduct // ignore: cast_nullable_to_non_nullable
as Product?,searchQuery: null == searchQuery ? _self.searchQuery : searchQuery // ignore: cast_nullable_to_non_nullable
as String,selectedCategoryId: freezed == selectedCategoryId ? _self.selectedCategoryId : selectedCategoryId // ignore: cast_nullable_to_non_nullable
as int?,selectedBrandId: freezed == selectedBrandId ? _self.selectedBrandId : selectedBrandId // ignore: cast_nullable_to_non_nullable
as int?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isWatching: null == isWatching ? _self.isWatching : isWatching // ignore: cast_nullable_to_non_nullable
as bool,isSubmitting: null == isSubmitting ? _self.isSubmitting : isSubmitting // ignore: cast_nullable_to_non_nullable
as bool,lastInsertedId: freezed == lastInsertedId ? _self.lastInsertedId : lastInsertedId // ignore: cast_nullable_to_non_nullable
as int?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,draftPhotos: null == draftPhotos ? _self._draftPhotos : draftPhotos // ignore: cast_nullable_to_non_nullable
as List<String>,importing: null == importing ? _self.importing : importing // ignore: cast_nullable_to_non_nullable
as bool,index: freezed == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as CatalogIndex?,indexError: freezed == indexError ? _self.indexError : indexError // ignore: cast_nullable_to_non_nullable
as String?,options: freezed == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as ProductOptions?,optionsError: freezed == optionsError ? _self.optionsError : optionsError // ignore: cast_nullable_to_non_nullable
as String?,optionsRevision: null == optionsRevision ? _self.optionsRevision : optionsRevision // ignore: cast_nullable_to_non_nullable
as int,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as CatalogFilter,
  ));
}

/// Create a copy of ProductsState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CatalogFilterCopyWith<$Res> get filter {
  
  return $CatalogFilterCopyWith<$Res>(_self.filter, (value) {
    return _then(_self.copyWith(filter: value));
  });
}
}

// dart format on
