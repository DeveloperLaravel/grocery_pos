// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'supplier_products_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SupplierProductsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SupplierProductsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SupplierProductsEvent()';
  }
}

/// @nodoc
class $SupplierProductsEventCopyWith<$Res> {
  $SupplierProductsEventCopyWith(
      SupplierProductsEvent _, $Res Function(SupplierProductsEvent) __);
}

/// Adds pattern-matching-related methods to [SupplierProductsEvent].
extension SupplierProductsEventPatterns on SupplierProductsEvent {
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

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_LoadBySupplier value)? loadBySupplier,
    TResult Function(_LoadByProduct value)? loadByProduct,
    TResult Function(_LoadPreferredSuppliers value)? loadPreferredSuppliers,
    TResult Function(_LoadActiveProducts value)? loadActiveProducts,
    TResult Function(_GetById value)? getById,
    TResult Function(_SearchByCode value)? searchByCode,
    TResult Function(_WatchBySupplier value)? watchBySupplier,
    TResult Function(_StopWatching value)? stopWatching,
    TResult Function(_StreamUpdated value)? streamUpdated,
    TResult Function(_StreamFailed value)? streamFailed,
    TResult Function(_Insert value)? insert,
    TResult Function(_Update value)? update,
    TResult Function(_Delete value)? delete,
    TResult Function(_Archive value)? archive,
    TResult Function(_UpdatePurchaseHistory value)? updatePurchaseHistory,
    TResult Function(_ClearMessages value)? clearMessages,
    TResult Function(_ClearSelection value)? clearSelection,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoadBySupplier() when loadBySupplier != null:
        return loadBySupplier(_that);
      case _LoadByProduct() when loadByProduct != null:
        return loadByProduct(_that);
      case _LoadPreferredSuppliers() when loadPreferredSuppliers != null:
        return loadPreferredSuppliers(_that);
      case _LoadActiveProducts() when loadActiveProducts != null:
        return loadActiveProducts(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _SearchByCode() when searchByCode != null:
        return searchByCode(_that);
      case _WatchBySupplier() when watchBySupplier != null:
        return watchBySupplier(_that);
      case _StopWatching() when stopWatching != null:
        return stopWatching(_that);
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that);
      case _Insert() when insert != null:
        return insert(_that);
      case _Update() when update != null:
        return update(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _Archive() when archive != null:
        return archive(_that);
      case _UpdatePurchaseHistory() when updatePurchaseHistory != null:
        return updatePurchaseHistory(_that);
      case _ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case _ClearSelection() when clearSelection != null:
        return clearSelection(_that);
      case _:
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

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_LoadBySupplier value) loadBySupplier,
    required TResult Function(_LoadByProduct value) loadByProduct,
    required TResult Function(_LoadPreferredSuppliers value)
        loadPreferredSuppliers,
    required TResult Function(_LoadActiveProducts value) loadActiveProducts,
    required TResult Function(_GetById value) getById,
    required TResult Function(_SearchByCode value) searchByCode,
    required TResult Function(_WatchBySupplier value) watchBySupplier,
    required TResult Function(_StopWatching value) stopWatching,
    required TResult Function(_StreamUpdated value) streamUpdated,
    required TResult Function(_StreamFailed value) streamFailed,
    required TResult Function(_Insert value) insert,
    required TResult Function(_Update value) update,
    required TResult Function(_Delete value) delete,
    required TResult Function(_Archive value) archive,
    required TResult Function(_UpdatePurchaseHistory value)
        updatePurchaseHistory,
    required TResult Function(_ClearMessages value) clearMessages,
    required TResult Function(_ClearSelection value) clearSelection,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadBySupplier():
        return loadBySupplier(_that);
      case _LoadByProduct():
        return loadByProduct(_that);
      case _LoadPreferredSuppliers():
        return loadPreferredSuppliers(_that);
      case _LoadActiveProducts():
        return loadActiveProducts(_that);
      case _GetById():
        return getById(_that);
      case _SearchByCode():
        return searchByCode(_that);
      case _WatchBySupplier():
        return watchBySupplier(_that);
      case _StopWatching():
        return stopWatching(_that);
      case _StreamUpdated():
        return streamUpdated(_that);
      case _StreamFailed():
        return streamFailed(_that);
      case _Insert():
        return insert(_that);
      case _Update():
        return update(_that);
      case _Delete():
        return delete(_that);
      case _Archive():
        return archive(_that);
      case _UpdatePurchaseHistory():
        return updatePurchaseHistory(_that);
      case _ClearMessages():
        return clearMessages(_that);
      case _ClearSelection():
        return clearSelection(_that);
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

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_LoadBySupplier value)? loadBySupplier,
    TResult? Function(_LoadByProduct value)? loadByProduct,
    TResult? Function(_LoadPreferredSuppliers value)? loadPreferredSuppliers,
    TResult? Function(_LoadActiveProducts value)? loadActiveProducts,
    TResult? Function(_GetById value)? getById,
    TResult? Function(_SearchByCode value)? searchByCode,
    TResult? Function(_WatchBySupplier value)? watchBySupplier,
    TResult? Function(_StopWatching value)? stopWatching,
    TResult? Function(_StreamUpdated value)? streamUpdated,
    TResult? Function(_StreamFailed value)? streamFailed,
    TResult? Function(_Insert value)? insert,
    TResult? Function(_Update value)? update,
    TResult? Function(_Delete value)? delete,
    TResult? Function(_Archive value)? archive,
    TResult? Function(_UpdatePurchaseHistory value)? updatePurchaseHistory,
    TResult? Function(_ClearMessages value)? clearMessages,
    TResult? Function(_ClearSelection value)? clearSelection,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadBySupplier() when loadBySupplier != null:
        return loadBySupplier(_that);
      case _LoadByProduct() when loadByProduct != null:
        return loadByProduct(_that);
      case _LoadPreferredSuppliers() when loadPreferredSuppliers != null:
        return loadPreferredSuppliers(_that);
      case _LoadActiveProducts() when loadActiveProducts != null:
        return loadActiveProducts(_that);
      case _GetById() when getById != null:
        return getById(_that);
      case _SearchByCode() when searchByCode != null:
        return searchByCode(_that);
      case _WatchBySupplier() when watchBySupplier != null:
        return watchBySupplier(_that);
      case _StopWatching() when stopWatching != null:
        return stopWatching(_that);
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that);
      case _Insert() when insert != null:
        return insert(_that);
      case _Update() when update != null:
        return update(_that);
      case _Delete() when delete != null:
        return delete(_that);
      case _Archive() when archive != null:
        return archive(_that);
      case _UpdatePurchaseHistory() when updatePurchaseHistory != null:
        return updatePurchaseHistory(_that);
      case _ClearMessages() when clearMessages != null:
        return clearMessages(_that);
      case _ClearSelection() when clearSelection != null:
        return clearSelection(_that);
      case _:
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

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(int supplierId)? loadBySupplier,
    TResult Function(int productId)? loadByProduct,
    TResult Function(int productId)? loadPreferredSuppliers,
    TResult Function()? loadActiveProducts,
    TResult Function(int id)? getById,
    TResult Function(String code)? searchByCode,
    TResult Function(int supplierId)? watchBySupplier,
    TResult Function()? stopWatching,
    TResult Function(int subscriptionId, List<SupplierProduct> products)?
        streamUpdated,
    TResult Function(int subscriptionId, String message)? streamFailed,
    TResult Function(SupplierProduct product)? insert,
    TResult Function(SupplierProduct product)? update,
    TResult Function(int id)? delete,
    TResult Function(int id)? archive,
    TResult Function(int id, double price, DateTime purchasedAt)?
        updatePurchaseHistory,
    TResult Function()? clearMessages,
    TResult Function()? clearSelection,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _LoadBySupplier() when loadBySupplier != null:
        return loadBySupplier(_that.supplierId);
      case _LoadByProduct() when loadByProduct != null:
        return loadByProduct(_that.productId);
      case _LoadPreferredSuppliers() when loadPreferredSuppliers != null:
        return loadPreferredSuppliers(_that.productId);
      case _LoadActiveProducts() when loadActiveProducts != null:
        return loadActiveProducts();
      case _GetById() when getById != null:
        return getById(_that.id);
      case _SearchByCode() when searchByCode != null:
        return searchByCode(_that.code);
      case _WatchBySupplier() when watchBySupplier != null:
        return watchBySupplier(_that.supplierId);
      case _StopWatching() when stopWatching != null:
        return stopWatching();
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.subscriptionId, _that.products);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that.subscriptionId, _that.message);
      case _Insert() when insert != null:
        return insert(_that.product);
      case _Update() when update != null:
        return update(_that.product);
      case _Delete() when delete != null:
        return delete(_that.id);
      case _Archive() when archive != null:
        return archive(_that.id);
      case _UpdatePurchaseHistory() when updatePurchaseHistory != null:
        return updatePurchaseHistory(_that.id, _that.price, _that.purchasedAt);
      case _ClearMessages() when clearMessages != null:
        return clearMessages();
      case _ClearSelection() when clearSelection != null:
        return clearSelection();
      case _:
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

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(int supplierId) loadBySupplier,
    required TResult Function(int productId) loadByProduct,
    required TResult Function(int productId) loadPreferredSuppliers,
    required TResult Function() loadActiveProducts,
    required TResult Function(int id) getById,
    required TResult Function(String code) searchByCode,
    required TResult Function(int supplierId) watchBySupplier,
    required TResult Function() stopWatching,
    required TResult Function(
            int subscriptionId, List<SupplierProduct> products)
        streamUpdated,
    required TResult Function(int subscriptionId, String message) streamFailed,
    required TResult Function(SupplierProduct product) insert,
    required TResult Function(SupplierProduct product) update,
    required TResult Function(int id) delete,
    required TResult Function(int id) archive,
    required TResult Function(int id, double price, DateTime purchasedAt)
        updatePurchaseHistory,
    required TResult Function() clearMessages,
    required TResult Function() clearSelection,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadBySupplier():
        return loadBySupplier(_that.supplierId);
      case _LoadByProduct():
        return loadByProduct(_that.productId);
      case _LoadPreferredSuppliers():
        return loadPreferredSuppliers(_that.productId);
      case _LoadActiveProducts():
        return loadActiveProducts();
      case _GetById():
        return getById(_that.id);
      case _SearchByCode():
        return searchByCode(_that.code);
      case _WatchBySupplier():
        return watchBySupplier(_that.supplierId);
      case _StopWatching():
        return stopWatching();
      case _StreamUpdated():
        return streamUpdated(_that.subscriptionId, _that.products);
      case _StreamFailed():
        return streamFailed(_that.subscriptionId, _that.message);
      case _Insert():
        return insert(_that.product);
      case _Update():
        return update(_that.product);
      case _Delete():
        return delete(_that.id);
      case _Archive():
        return archive(_that.id);
      case _UpdatePurchaseHistory():
        return updatePurchaseHistory(_that.id, _that.price, _that.purchasedAt);
      case _ClearMessages():
        return clearMessages();
      case _ClearSelection():
        return clearSelection();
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

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(int supplierId)? loadBySupplier,
    TResult? Function(int productId)? loadByProduct,
    TResult? Function(int productId)? loadPreferredSuppliers,
    TResult? Function()? loadActiveProducts,
    TResult? Function(int id)? getById,
    TResult? Function(String code)? searchByCode,
    TResult? Function(int supplierId)? watchBySupplier,
    TResult? Function()? stopWatching,
    TResult? Function(int subscriptionId, List<SupplierProduct> products)?
        streamUpdated,
    TResult? Function(int subscriptionId, String message)? streamFailed,
    TResult? Function(SupplierProduct product)? insert,
    TResult? Function(SupplierProduct product)? update,
    TResult? Function(int id)? delete,
    TResult? Function(int id)? archive,
    TResult? Function(int id, double price, DateTime purchasedAt)?
        updatePurchaseHistory,
    TResult? Function()? clearMessages,
    TResult? Function()? clearSelection,
  }) {
    final _that = this;
    switch (_that) {
      case _LoadBySupplier() when loadBySupplier != null:
        return loadBySupplier(_that.supplierId);
      case _LoadByProduct() when loadByProduct != null:
        return loadByProduct(_that.productId);
      case _LoadPreferredSuppliers() when loadPreferredSuppliers != null:
        return loadPreferredSuppliers(_that.productId);
      case _LoadActiveProducts() when loadActiveProducts != null:
        return loadActiveProducts();
      case _GetById() when getById != null:
        return getById(_that.id);
      case _SearchByCode() when searchByCode != null:
        return searchByCode(_that.code);
      case _WatchBySupplier() when watchBySupplier != null:
        return watchBySupplier(_that.supplierId);
      case _StopWatching() when stopWatching != null:
        return stopWatching();
      case _StreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.subscriptionId, _that.products);
      case _StreamFailed() when streamFailed != null:
        return streamFailed(_that.subscriptionId, _that.message);
      case _Insert() when insert != null:
        return insert(_that.product);
      case _Update() when update != null:
        return update(_that.product);
      case _Delete() when delete != null:
        return delete(_that.id);
      case _Archive() when archive != null:
        return archive(_that.id);
      case _UpdatePurchaseHistory() when updatePurchaseHistory != null:
        return updatePurchaseHistory(_that.id, _that.price, _that.purchasedAt);
      case _ClearMessages() when clearMessages != null:
        return clearMessages();
      case _ClearSelection() when clearSelection != null:
        return clearSelection();
      case _:
        return null;
    }
  }
}

/// @nodoc

class _LoadBySupplier implements SupplierProductsEvent {
  const _LoadBySupplier({required this.supplierId});

  final int supplierId;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoadBySupplierCopyWith<_LoadBySupplier> get copyWith =>
      __$LoadBySupplierCopyWithImpl<_LoadBySupplier>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoadBySupplier &&
            (identical(other.supplierId, supplierId) ||
                other.supplierId == supplierId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, supplierId);

  @override
  String toString() {
    return 'SupplierProductsEvent.loadBySupplier(supplierId: $supplierId)';
  }
}

/// @nodoc
abstract mixin class _$LoadBySupplierCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$LoadBySupplierCopyWith(
          _LoadBySupplier value, $Res Function(_LoadBySupplier) _then) =
      __$LoadBySupplierCopyWithImpl;
  @useResult
  $Res call({int supplierId});
}

/// @nodoc
class __$LoadBySupplierCopyWithImpl<$Res>
    implements _$LoadBySupplierCopyWith<$Res> {
  __$LoadBySupplierCopyWithImpl(this._self, this._then);

  final _LoadBySupplier _self;
  final $Res Function(_LoadBySupplier) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? supplierId = null,
  }) {
    return _then(_LoadBySupplier(
      supplierId: null == supplierId
          ? _self.supplierId
          : supplierId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _LoadByProduct implements SupplierProductsEvent {
  const _LoadByProduct({required this.productId});

  final int productId;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoadByProductCopyWith<_LoadByProduct> get copyWith =>
      __$LoadByProductCopyWithImpl<_LoadByProduct>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoadByProduct &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'SupplierProductsEvent.loadByProduct(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class _$LoadByProductCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$LoadByProductCopyWith(
          _LoadByProduct value, $Res Function(_LoadByProduct) _then) =
      __$LoadByProductCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class __$LoadByProductCopyWithImpl<$Res>
    implements _$LoadByProductCopyWith<$Res> {
  __$LoadByProductCopyWithImpl(this._self, this._then);

  final _LoadByProduct _self;
  final $Res Function(_LoadByProduct) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(_LoadByProduct(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _LoadPreferredSuppliers implements SupplierProductsEvent {
  const _LoadPreferredSuppliers({required this.productId});

  final int productId;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LoadPreferredSuppliersCopyWith<_LoadPreferredSuppliers> get copyWith =>
      __$LoadPreferredSuppliersCopyWithImpl<_LoadPreferredSuppliers>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LoadPreferredSuppliers &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'SupplierProductsEvent.loadPreferredSuppliers(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class _$LoadPreferredSuppliersCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$LoadPreferredSuppliersCopyWith(_LoadPreferredSuppliers value,
          $Res Function(_LoadPreferredSuppliers) _then) =
      __$LoadPreferredSuppliersCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class __$LoadPreferredSuppliersCopyWithImpl<$Res>
    implements _$LoadPreferredSuppliersCopyWith<$Res> {
  __$LoadPreferredSuppliersCopyWithImpl(this._self, this._then);

  final _LoadPreferredSuppliers _self;
  final $Res Function(_LoadPreferredSuppliers) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(_LoadPreferredSuppliers(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _LoadActiveProducts implements SupplierProductsEvent {
  const _LoadActiveProducts();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _LoadActiveProducts);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SupplierProductsEvent.loadActiveProducts()';
  }
}

/// @nodoc

class _GetById implements SupplierProductsEvent {
  const _GetById({required this.id});

  final int id;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$GetByIdCopyWith<_GetById> get copyWith =>
      __$GetByIdCopyWithImpl<_GetById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _GetById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'SupplierProductsEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$GetByIdCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$GetByIdCopyWith(_GetById value, $Res Function(_GetById) _then) =
      __$GetByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$GetByIdCopyWithImpl<$Res> implements _$GetByIdCopyWith<$Res> {
  __$GetByIdCopyWithImpl(this._self, this._then);

  final _GetById _self;
  final $Res Function(_GetById) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_GetById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _SearchByCode implements SupplierProductsEvent {
  const _SearchByCode({required this.code});

  final String code;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SearchByCodeCopyWith<_SearchByCode> get copyWith =>
      __$SearchByCodeCopyWithImpl<_SearchByCode>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SearchByCode &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'SupplierProductsEvent.searchByCode(code: $code)';
  }
}

/// @nodoc
abstract mixin class _$SearchByCodeCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$SearchByCodeCopyWith(
          _SearchByCode value, $Res Function(_SearchByCode) _then) =
      __$SearchByCodeCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class __$SearchByCodeCopyWithImpl<$Res>
    implements _$SearchByCodeCopyWith<$Res> {
  __$SearchByCodeCopyWithImpl(this._self, this._then);

  final _SearchByCode _self;
  final $Res Function(_SearchByCode) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = null,
  }) {
    return _then(_SearchByCode(
      code: null == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _WatchBySupplier implements SupplierProductsEvent {
  const _WatchBySupplier({required this.supplierId});

  final int supplierId;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$WatchBySupplierCopyWith<_WatchBySupplier> get copyWith =>
      __$WatchBySupplierCopyWithImpl<_WatchBySupplier>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _WatchBySupplier &&
            (identical(other.supplierId, supplierId) ||
                other.supplierId == supplierId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, supplierId);

  @override
  String toString() {
    return 'SupplierProductsEvent.watchBySupplier(supplierId: $supplierId)';
  }
}

/// @nodoc
abstract mixin class _$WatchBySupplierCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$WatchBySupplierCopyWith(
          _WatchBySupplier value, $Res Function(_WatchBySupplier) _then) =
      __$WatchBySupplierCopyWithImpl;
  @useResult
  $Res call({int supplierId});
}

/// @nodoc
class __$WatchBySupplierCopyWithImpl<$Res>
    implements _$WatchBySupplierCopyWith<$Res> {
  __$WatchBySupplierCopyWithImpl(this._self, this._then);

  final _WatchBySupplier _self;
  final $Res Function(_WatchBySupplier) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? supplierId = null,
  }) {
    return _then(_WatchBySupplier(
      supplierId: null == supplierId
          ? _self.supplierId
          : supplierId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _StopWatching implements SupplierProductsEvent {
  const _StopWatching();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _StopWatching);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SupplierProductsEvent.stopWatching()';
  }
}

/// @nodoc

class _StreamUpdated implements SupplierProductsEvent {
  const _StreamUpdated(
      {required this.subscriptionId,
      required final List<SupplierProduct> products})
      : _products = products;

  final int subscriptionId;
  final List<SupplierProduct> _products;
  List<SupplierProduct> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StreamUpdatedCopyWith<_StreamUpdated> get copyWith =>
      __$StreamUpdatedCopyWithImpl<_StreamUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StreamUpdated &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            const DeepCollectionEquality().equals(other._products, _products));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId,
      const DeepCollectionEquality().hash(_products));

  @override
  String toString() {
    return 'SupplierProductsEvent.streamUpdated(subscriptionId: $subscriptionId, products: $products)';
  }
}

/// @nodoc
abstract mixin class _$StreamUpdatedCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$StreamUpdatedCopyWith(
          _StreamUpdated value, $Res Function(_StreamUpdated) _then) =
      __$StreamUpdatedCopyWithImpl;
  @useResult
  $Res call({int subscriptionId, List<SupplierProduct> products});
}

/// @nodoc
class __$StreamUpdatedCopyWithImpl<$Res>
    implements _$StreamUpdatedCopyWith<$Res> {
  __$StreamUpdatedCopyWithImpl(this._self, this._then);

  final _StreamUpdated _self;
  final $Res Function(_StreamUpdated) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
    Object? products = null,
  }) {
    return _then(_StreamUpdated(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
      products: null == products
          ? _self._products
          : products // ignore: cast_nullable_to_non_nullable
              as List<SupplierProduct>,
    ));
  }
}

/// @nodoc

class _StreamFailed implements SupplierProductsEvent {
  const _StreamFailed({required this.subscriptionId, required this.message});

  final int subscriptionId;
  final String message;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$StreamFailedCopyWith<_StreamFailed> get copyWith =>
      __$StreamFailedCopyWithImpl<_StreamFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _StreamFailed &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId, message);

  @override
  String toString() {
    return 'SupplierProductsEvent.streamFailed(subscriptionId: $subscriptionId, message: $message)';
  }
}

/// @nodoc
abstract mixin class _$StreamFailedCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$StreamFailedCopyWith(
          _StreamFailed value, $Res Function(_StreamFailed) _then) =
      __$StreamFailedCopyWithImpl;
  @useResult
  $Res call({int subscriptionId, String message});
}

/// @nodoc
class __$StreamFailedCopyWithImpl<$Res>
    implements _$StreamFailedCopyWith<$Res> {
  __$StreamFailedCopyWithImpl(this._self, this._then);

  final _StreamFailed _self;
  final $Res Function(_StreamFailed) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
    Object? message = null,
  }) {
    return _then(_StreamFailed(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _Insert implements SupplierProductsEvent {
  const _Insert({required this.product});

  final SupplierProduct product;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InsertCopyWith<_Insert> get copyWith =>
      __$InsertCopyWithImpl<_Insert>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Insert &&
            (identical(other.product, product) || other.product == product));
  }

  @override
  int get hashCode => Object.hash(runtimeType, product);

  @override
  String toString() {
    return 'SupplierProductsEvent.insert(product: $product)';
  }
}

/// @nodoc
abstract mixin class _$InsertCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$InsertCopyWith(_Insert value, $Res Function(_Insert) _then) =
      __$InsertCopyWithImpl;
  @useResult
  $Res call({SupplierProduct product});

  $SupplierProductCopyWith<$Res> get product;
}

/// @nodoc
class __$InsertCopyWithImpl<$Res> implements _$InsertCopyWith<$Res> {
  __$InsertCopyWithImpl(this._self, this._then);

  final _Insert _self;
  final $Res Function(_Insert) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? product = null,
  }) {
    return _then(_Insert(
      product: null == product
          ? _self.product
          : product // ignore: cast_nullable_to_non_nullable
              as SupplierProduct,
    ));
  }

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplierProductCopyWith<$Res> get product {
    return $SupplierProductCopyWith<$Res>(_self.product, (value) {
      return _then(_self.copyWith(product: value));
    });
  }
}

/// @nodoc

class _Update implements SupplierProductsEvent {
  const _Update({required this.product});

  final SupplierProduct product;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdateCopyWith<_Update> get copyWith =>
      __$UpdateCopyWithImpl<_Update>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Update &&
            (identical(other.product, product) || other.product == product));
  }

  @override
  int get hashCode => Object.hash(runtimeType, product);

  @override
  String toString() {
    return 'SupplierProductsEvent.update(product: $product)';
  }
}

/// @nodoc
abstract mixin class _$UpdateCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$UpdateCopyWith(_Update value, $Res Function(_Update) _then) =
      __$UpdateCopyWithImpl;
  @useResult
  $Res call({SupplierProduct product});

  $SupplierProductCopyWith<$Res> get product;
}

/// @nodoc
class __$UpdateCopyWithImpl<$Res> implements _$UpdateCopyWith<$Res> {
  __$UpdateCopyWithImpl(this._self, this._then);

  final _Update _self;
  final $Res Function(_Update) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? product = null,
  }) {
    return _then(_Update(
      product: null == product
          ? _self.product
          : product // ignore: cast_nullable_to_non_nullable
              as SupplierProduct,
    ));
  }

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SupplierProductCopyWith<$Res> get product {
    return $SupplierProductCopyWith<$Res>(_self.product, (value) {
      return _then(_self.copyWith(product: value));
    });
  }
}

/// @nodoc

class _Delete implements SupplierProductsEvent {
  const _Delete({required this.id});

  final int id;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$DeleteCopyWith<_Delete> get copyWith =>
      __$DeleteCopyWithImpl<_Delete>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Delete &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'SupplierProductsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$DeleteCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$DeleteCopyWith(_Delete value, $Res Function(_Delete) _then) =
      __$DeleteCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$DeleteCopyWithImpl<$Res> implements _$DeleteCopyWith<$Res> {
  __$DeleteCopyWithImpl(this._self, this._then);

  final _Delete _self;
  final $Res Function(_Delete) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_Delete(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _Archive implements SupplierProductsEvent {
  const _Archive({required this.id});

  final int id;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ArchiveCopyWith<_Archive> get copyWith =>
      __$ArchiveCopyWithImpl<_Archive>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Archive &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'SupplierProductsEvent.archive(id: $id)';
  }
}

/// @nodoc
abstract mixin class _$ArchiveCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$ArchiveCopyWith(_Archive value, $Res Function(_Archive) _then) =
      __$ArchiveCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class __$ArchiveCopyWithImpl<$Res> implements _$ArchiveCopyWith<$Res> {
  __$ArchiveCopyWithImpl(this._self, this._then);

  final _Archive _self;
  final $Res Function(_Archive) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(_Archive(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class _UpdatePurchaseHistory implements SupplierProductsEvent {
  const _UpdatePurchaseHistory(
      {required this.id, required this.price, required this.purchasedAt});

  final int id;
  final double price;
  final DateTime purchasedAt;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$UpdatePurchaseHistoryCopyWith<_UpdatePurchaseHistory> get copyWith =>
      __$UpdatePurchaseHistoryCopyWithImpl<_UpdatePurchaseHistory>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _UpdatePurchaseHistory &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.purchasedAt, purchasedAt) ||
                other.purchasedAt == purchasedAt));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, price, purchasedAt);

  @override
  String toString() {
    return 'SupplierProductsEvent.updatePurchaseHistory(id: $id, price: $price, purchasedAt: $purchasedAt)';
  }
}

/// @nodoc
abstract mixin class _$UpdatePurchaseHistoryCopyWith<$Res>
    implements $SupplierProductsEventCopyWith<$Res> {
  factory _$UpdatePurchaseHistoryCopyWith(_UpdatePurchaseHistory value,
          $Res Function(_UpdatePurchaseHistory) _then) =
      __$UpdatePurchaseHistoryCopyWithImpl;
  @useResult
  $Res call({int id, double price, DateTime purchasedAt});
}

/// @nodoc
class __$UpdatePurchaseHistoryCopyWithImpl<$Res>
    implements _$UpdatePurchaseHistoryCopyWith<$Res> {
  __$UpdatePurchaseHistoryCopyWithImpl(this._self, this._then);

  final _UpdatePurchaseHistory _self;
  final $Res Function(_UpdatePurchaseHistory) _then;

  /// Create a copy of SupplierProductsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? price = null,
    Object? purchasedAt = null,
  }) {
    return _then(_UpdatePurchaseHistory(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      price: null == price
          ? _self.price
          : price // ignore: cast_nullable_to_non_nullable
              as double,
      purchasedAt: null == purchasedAt
          ? _self.purchasedAt
          : purchasedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class _ClearMessages implements SupplierProductsEvent {
  const _ClearMessages();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ClearMessages);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SupplierProductsEvent.clearMessages()';
  }
}

/// @nodoc

class _ClearSelection implements SupplierProductsEvent {
  const _ClearSelection();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _ClearSelection);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SupplierProductsEvent.clearSelection()';
  }
}

// dart format on
