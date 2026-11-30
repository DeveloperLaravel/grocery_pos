// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_stocks_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ProductStocksEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ProductStocksEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent()';
  }
}

/// @nodoc
class $ProductStocksEventCopyWith<$Res> {
  $ProductStocksEventCopyWith(
      ProductStocksEvent _, $Res Function(ProductStocksEvent) __);
}

/// Adds pattern-matching-related methods to [ProductStocksEvent].
extension ProductStocksEventPatterns on ProductStocksEvent {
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
    TResult Function(LoadAllStocksEvent value)? loadAll,
    TResult Function(LoadActiveStocksEvent value)? loadActive,
    TResult Function(GetStockByIdEvent value)? getById,
    TResult Function(GetProductStockEvent value)? getProductStock,
    TResult Function(LoadStocksByStoreEvent value)? loadByStore,
    TResult Function(LoadStocksByProductEvent value)? loadByProduct,
    TResult Function(LoadLowStocksEvent value)? loadLowStocks,
    TResult Function(LoadOutOfStockEvent value)? loadOutOfStock,
    TResult Function(InsertStockEvent value)? insert,
    TResult Function(UpdateStockEvent value)? update,
    TResult Function(ActivateStockEvent value)? activate,
    TResult Function(DeactivateStockEvent value)? deactivate,
    TResult Function(WatchAllStocksEvent value)? watchAll,
    TResult Function(WatchActiveStocksEvent value)? watchActive,
    TResult Function(WatchStocksByStoreEvent value)? watchByStore,
    TResult Function(WatchProductStockEvent value)? watchProductStock,
    TResult Function(WatchLowStocksEvent value)? watchLowStocks,
    TResult Function(WatchOutOfStockEvent value)? watchOutOfStock,
    TResult Function(StopWatchingStocksEvent value)? stopWatching,
    TResult Function(WatchListUpdatedEvent value)? watchListUpdated,
    TResult Function(WatchProductUpdatedEvent value)? watchProductUpdated,
    TResult Function(WatchFailedEvent value)? watchFailed,
    TResult Function(WatchDoneEvent value)? watchDone,
    TResult Function(LoadStockStatisticsEvent value)? loadStatistics,
    TResult Function(RefreshStocksEvent value)? refresh,
    TResult Function(SelectStockEvent value)? selectStock,
    TResult Function(ClearStockSelectionEvent value)? clearSelection,
    TResult Function(ClearStockErrorEvent value)? clearError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStocksEvent() when loadAll != null:
        return loadAll(_that);
      case LoadActiveStocksEvent() when loadActive != null:
        return loadActive(_that);
      case GetStockByIdEvent() when getById != null:
        return getById(_that);
      case GetProductStockEvent() when getProductStock != null:
        return getProductStock(_that);
      case LoadStocksByStoreEvent() when loadByStore != null:
        return loadByStore(_that);
      case LoadStocksByProductEvent() when loadByProduct != null:
        return loadByProduct(_that);
      case LoadLowStocksEvent() when loadLowStocks != null:
        return loadLowStocks(_that);
      case LoadOutOfStockEvent() when loadOutOfStock != null:
        return loadOutOfStock(_that);
      case InsertStockEvent() when insert != null:
        return insert(_that);
      case UpdateStockEvent() when update != null:
        return update(_that);
      case ActivateStockEvent() when activate != null:
        return activate(_that);
      case DeactivateStockEvent() when deactivate != null:
        return deactivate(_that);
      case WatchAllStocksEvent() when watchAll != null:
        return watchAll(_that);
      case WatchActiveStocksEvent() when watchActive != null:
        return watchActive(_that);
      case WatchStocksByStoreEvent() when watchByStore != null:
        return watchByStore(_that);
      case WatchProductStockEvent() when watchProductStock != null:
        return watchProductStock(_that);
      case WatchLowStocksEvent() when watchLowStocks != null:
        return watchLowStocks(_that);
      case WatchOutOfStockEvent() when watchOutOfStock != null:
        return watchOutOfStock(_that);
      case StopWatchingStocksEvent() when stopWatching != null:
        return stopWatching(_that);
      case WatchListUpdatedEvent() when watchListUpdated != null:
        return watchListUpdated(_that);
      case WatchProductUpdatedEvent() when watchProductUpdated != null:
        return watchProductUpdated(_that);
      case WatchFailedEvent() when watchFailed != null:
        return watchFailed(_that);
      case WatchDoneEvent() when watchDone != null:
        return watchDone(_that);
      case LoadStockStatisticsEvent() when loadStatistics != null:
        return loadStatistics(_that);
      case RefreshStocksEvent() when refresh != null:
        return refresh(_that);
      case SelectStockEvent() when selectStock != null:
        return selectStock(_that);
      case ClearStockSelectionEvent() when clearSelection != null:
        return clearSelection(_that);
      case ClearStockErrorEvent() when clearError != null:
        return clearError(_that);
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
    required TResult Function(LoadAllStocksEvent value) loadAll,
    required TResult Function(LoadActiveStocksEvent value) loadActive,
    required TResult Function(GetStockByIdEvent value) getById,
    required TResult Function(GetProductStockEvent value) getProductStock,
    required TResult Function(LoadStocksByStoreEvent value) loadByStore,
    required TResult Function(LoadStocksByProductEvent value) loadByProduct,
    required TResult Function(LoadLowStocksEvent value) loadLowStocks,
    required TResult Function(LoadOutOfStockEvent value) loadOutOfStock,
    required TResult Function(InsertStockEvent value) insert,
    required TResult Function(UpdateStockEvent value) update,
    required TResult Function(ActivateStockEvent value) activate,
    required TResult Function(DeactivateStockEvent value) deactivate,
    required TResult Function(WatchAllStocksEvent value) watchAll,
    required TResult Function(WatchActiveStocksEvent value) watchActive,
    required TResult Function(WatchStocksByStoreEvent value) watchByStore,
    required TResult Function(WatchProductStockEvent value) watchProductStock,
    required TResult Function(WatchLowStocksEvent value) watchLowStocks,
    required TResult Function(WatchOutOfStockEvent value) watchOutOfStock,
    required TResult Function(StopWatchingStocksEvent value) stopWatching,
    required TResult Function(WatchListUpdatedEvent value) watchListUpdated,
    required TResult Function(WatchProductUpdatedEvent value)
        watchProductUpdated,
    required TResult Function(WatchFailedEvent value) watchFailed,
    required TResult Function(WatchDoneEvent value) watchDone,
    required TResult Function(LoadStockStatisticsEvent value) loadStatistics,
    required TResult Function(RefreshStocksEvent value) refresh,
    required TResult Function(SelectStockEvent value) selectStock,
    required TResult Function(ClearStockSelectionEvent value) clearSelection,
    required TResult Function(ClearStockErrorEvent value) clearError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStocksEvent():
        return loadAll(_that);
      case LoadActiveStocksEvent():
        return loadActive(_that);
      case GetStockByIdEvent():
        return getById(_that);
      case GetProductStockEvent():
        return getProductStock(_that);
      case LoadStocksByStoreEvent():
        return loadByStore(_that);
      case LoadStocksByProductEvent():
        return loadByProduct(_that);
      case LoadLowStocksEvent():
        return loadLowStocks(_that);
      case LoadOutOfStockEvent():
        return loadOutOfStock(_that);
      case InsertStockEvent():
        return insert(_that);
      case UpdateStockEvent():
        return update(_that);
      case ActivateStockEvent():
        return activate(_that);
      case DeactivateStockEvent():
        return deactivate(_that);
      case WatchAllStocksEvent():
        return watchAll(_that);
      case WatchActiveStocksEvent():
        return watchActive(_that);
      case WatchStocksByStoreEvent():
        return watchByStore(_that);
      case WatchProductStockEvent():
        return watchProductStock(_that);
      case WatchLowStocksEvent():
        return watchLowStocks(_that);
      case WatchOutOfStockEvent():
        return watchOutOfStock(_that);
      case StopWatchingStocksEvent():
        return stopWatching(_that);
      case WatchListUpdatedEvent():
        return watchListUpdated(_that);
      case WatchProductUpdatedEvent():
        return watchProductUpdated(_that);
      case WatchFailedEvent():
        return watchFailed(_that);
      case WatchDoneEvent():
        return watchDone(_that);
      case LoadStockStatisticsEvent():
        return loadStatistics(_that);
      case RefreshStocksEvent():
        return refresh(_that);
      case SelectStockEvent():
        return selectStock(_that);
      case ClearStockSelectionEvent():
        return clearSelection(_that);
      case ClearStockErrorEvent():
        return clearError(_that);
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
    TResult? Function(LoadAllStocksEvent value)? loadAll,
    TResult? Function(LoadActiveStocksEvent value)? loadActive,
    TResult? Function(GetStockByIdEvent value)? getById,
    TResult? Function(GetProductStockEvent value)? getProductStock,
    TResult? Function(LoadStocksByStoreEvent value)? loadByStore,
    TResult? Function(LoadStocksByProductEvent value)? loadByProduct,
    TResult? Function(LoadLowStocksEvent value)? loadLowStocks,
    TResult? Function(LoadOutOfStockEvent value)? loadOutOfStock,
    TResult? Function(InsertStockEvent value)? insert,
    TResult? Function(UpdateStockEvent value)? update,
    TResult? Function(ActivateStockEvent value)? activate,
    TResult? Function(DeactivateStockEvent value)? deactivate,
    TResult? Function(WatchAllStocksEvent value)? watchAll,
    TResult? Function(WatchActiveStocksEvent value)? watchActive,
    TResult? Function(WatchStocksByStoreEvent value)? watchByStore,
    TResult? Function(WatchProductStockEvent value)? watchProductStock,
    TResult? Function(WatchLowStocksEvent value)? watchLowStocks,
    TResult? Function(WatchOutOfStockEvent value)? watchOutOfStock,
    TResult? Function(StopWatchingStocksEvent value)? stopWatching,
    TResult? Function(WatchListUpdatedEvent value)? watchListUpdated,
    TResult? Function(WatchProductUpdatedEvent value)? watchProductUpdated,
    TResult? Function(WatchFailedEvent value)? watchFailed,
    TResult? Function(WatchDoneEvent value)? watchDone,
    TResult? Function(LoadStockStatisticsEvent value)? loadStatistics,
    TResult? Function(RefreshStocksEvent value)? refresh,
    TResult? Function(SelectStockEvent value)? selectStock,
    TResult? Function(ClearStockSelectionEvent value)? clearSelection,
    TResult? Function(ClearStockErrorEvent value)? clearError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStocksEvent() when loadAll != null:
        return loadAll(_that);
      case LoadActiveStocksEvent() when loadActive != null:
        return loadActive(_that);
      case GetStockByIdEvent() when getById != null:
        return getById(_that);
      case GetProductStockEvent() when getProductStock != null:
        return getProductStock(_that);
      case LoadStocksByStoreEvent() when loadByStore != null:
        return loadByStore(_that);
      case LoadStocksByProductEvent() when loadByProduct != null:
        return loadByProduct(_that);
      case LoadLowStocksEvent() when loadLowStocks != null:
        return loadLowStocks(_that);
      case LoadOutOfStockEvent() when loadOutOfStock != null:
        return loadOutOfStock(_that);
      case InsertStockEvent() when insert != null:
        return insert(_that);
      case UpdateStockEvent() when update != null:
        return update(_that);
      case ActivateStockEvent() when activate != null:
        return activate(_that);
      case DeactivateStockEvent() when deactivate != null:
        return deactivate(_that);
      case WatchAllStocksEvent() when watchAll != null:
        return watchAll(_that);
      case WatchActiveStocksEvent() when watchActive != null:
        return watchActive(_that);
      case WatchStocksByStoreEvent() when watchByStore != null:
        return watchByStore(_that);
      case WatchProductStockEvent() when watchProductStock != null:
        return watchProductStock(_that);
      case WatchLowStocksEvent() when watchLowStocks != null:
        return watchLowStocks(_that);
      case WatchOutOfStockEvent() when watchOutOfStock != null:
        return watchOutOfStock(_that);
      case StopWatchingStocksEvent() when stopWatching != null:
        return stopWatching(_that);
      case WatchListUpdatedEvent() when watchListUpdated != null:
        return watchListUpdated(_that);
      case WatchProductUpdatedEvent() when watchProductUpdated != null:
        return watchProductUpdated(_that);
      case WatchFailedEvent() when watchFailed != null:
        return watchFailed(_that);
      case WatchDoneEvent() when watchDone != null:
        return watchDone(_that);
      case LoadStockStatisticsEvent() when loadStatistics != null:
        return loadStatistics(_that);
      case RefreshStocksEvent() when refresh != null:
        return refresh(_that);
      case SelectStockEvent() when selectStock != null:
        return selectStock(_that);
      case ClearStockSelectionEvent() when clearSelection != null:
        return clearSelection(_that);
      case ClearStockErrorEvent() when clearError != null:
        return clearError(_that);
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
    TResult Function()? loadAll,
    TResult Function()? loadActive,
    TResult Function(int id)? getById,
    TResult Function(int storeId, int productId)? getProductStock,
    TResult Function(int storeId, bool activeOnly)? loadByStore,
    TResult Function(int productId, bool activeOnly)? loadByProduct,
    TResult Function(int? storeId)? loadLowStocks,
    TResult Function(int? storeId)? loadOutOfStock,
    TResult Function(ProductStock stock)? insert,
    TResult Function(ProductStock stock)? update,
    TResult Function(int id)? activate,
    TResult Function(int id)? deactivate,
    TResult Function()? watchAll,
    TResult Function()? watchActive,
    TResult Function(int storeId)? watchByStore,
    TResult Function(int storeId, int productId)? watchProductStock,
    TResult Function(int? storeId)? watchLowStocks,
    TResult Function(int? storeId)? watchOutOfStock,
    TResult Function()? stopWatching,
    TResult Function(int subscriptionId, ProductStocksWatchList target,
            List<ProductStock> stocks)?
        watchListUpdated,
    TResult Function(int subscriptionId, ProductStock? stock)?
        watchProductUpdated,
    TResult Function(int subscriptionId, String message)? watchFailed,
    TResult Function(int subscriptionId)? watchDone,
    TResult Function(int storeId)? loadStatistics,
    TResult Function()? refresh,
    TResult Function(ProductStock stock)? selectStock,
    TResult Function()? clearSelection,
    TResult Function()? clearError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStocksEvent() when loadAll != null:
        return loadAll();
      case LoadActiveStocksEvent() when loadActive != null:
        return loadActive();
      case GetStockByIdEvent() when getById != null:
        return getById(_that.id);
      case GetProductStockEvent() when getProductStock != null:
        return getProductStock(_that.storeId, _that.productId);
      case LoadStocksByStoreEvent() when loadByStore != null:
        return loadByStore(_that.storeId, _that.activeOnly);
      case LoadStocksByProductEvent() when loadByProduct != null:
        return loadByProduct(_that.productId, _that.activeOnly);
      case LoadLowStocksEvent() when loadLowStocks != null:
        return loadLowStocks(_that.storeId);
      case LoadOutOfStockEvent() when loadOutOfStock != null:
        return loadOutOfStock(_that.storeId);
      case InsertStockEvent() when insert != null:
        return insert(_that.stock);
      case UpdateStockEvent() when update != null:
        return update(_that.stock);
      case ActivateStockEvent() when activate != null:
        return activate(_that.id);
      case DeactivateStockEvent() when deactivate != null:
        return deactivate(_that.id);
      case WatchAllStocksEvent() when watchAll != null:
        return watchAll();
      case WatchActiveStocksEvent() when watchActive != null:
        return watchActive();
      case WatchStocksByStoreEvent() when watchByStore != null:
        return watchByStore(_that.storeId);
      case WatchProductStockEvent() when watchProductStock != null:
        return watchProductStock(_that.storeId, _that.productId);
      case WatchLowStocksEvent() when watchLowStocks != null:
        return watchLowStocks(_that.storeId);
      case WatchOutOfStockEvent() when watchOutOfStock != null:
        return watchOutOfStock(_that.storeId);
      case StopWatchingStocksEvent() when stopWatching != null:
        return stopWatching();
      case WatchListUpdatedEvent() when watchListUpdated != null:
        return watchListUpdated(
            _that.subscriptionId, _that.target, _that.stocks);
      case WatchProductUpdatedEvent() when watchProductUpdated != null:
        return watchProductUpdated(_that.subscriptionId, _that.stock);
      case WatchFailedEvent() when watchFailed != null:
        return watchFailed(_that.subscriptionId, _that.message);
      case WatchDoneEvent() when watchDone != null:
        return watchDone(_that.subscriptionId);
      case LoadStockStatisticsEvent() when loadStatistics != null:
        return loadStatistics(_that.storeId);
      case RefreshStocksEvent() when refresh != null:
        return refresh();
      case SelectStockEvent() when selectStock != null:
        return selectStock(_that.stock);
      case ClearStockSelectionEvent() when clearSelection != null:
        return clearSelection();
      case ClearStockErrorEvent() when clearError != null:
        return clearError();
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
    required TResult Function() loadAll,
    required TResult Function() loadActive,
    required TResult Function(int id) getById,
    required TResult Function(int storeId, int productId) getProductStock,
    required TResult Function(int storeId, bool activeOnly) loadByStore,
    required TResult Function(int productId, bool activeOnly) loadByProduct,
    required TResult Function(int? storeId) loadLowStocks,
    required TResult Function(int? storeId) loadOutOfStock,
    required TResult Function(ProductStock stock) insert,
    required TResult Function(ProductStock stock) update,
    required TResult Function(int id) activate,
    required TResult Function(int id) deactivate,
    required TResult Function() watchAll,
    required TResult Function() watchActive,
    required TResult Function(int storeId) watchByStore,
    required TResult Function(int storeId, int productId) watchProductStock,
    required TResult Function(int? storeId) watchLowStocks,
    required TResult Function(int? storeId) watchOutOfStock,
    required TResult Function() stopWatching,
    required TResult Function(int subscriptionId, ProductStocksWatchList target,
            List<ProductStock> stocks)
        watchListUpdated,
    required TResult Function(int subscriptionId, ProductStock? stock)
        watchProductUpdated,
    required TResult Function(int subscriptionId, String message) watchFailed,
    required TResult Function(int subscriptionId) watchDone,
    required TResult Function(int storeId) loadStatistics,
    required TResult Function() refresh,
    required TResult Function(ProductStock stock) selectStock,
    required TResult Function() clearSelection,
    required TResult Function() clearError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStocksEvent():
        return loadAll();
      case LoadActiveStocksEvent():
        return loadActive();
      case GetStockByIdEvent():
        return getById(_that.id);
      case GetProductStockEvent():
        return getProductStock(_that.storeId, _that.productId);
      case LoadStocksByStoreEvent():
        return loadByStore(_that.storeId, _that.activeOnly);
      case LoadStocksByProductEvent():
        return loadByProduct(_that.productId, _that.activeOnly);
      case LoadLowStocksEvent():
        return loadLowStocks(_that.storeId);
      case LoadOutOfStockEvent():
        return loadOutOfStock(_that.storeId);
      case InsertStockEvent():
        return insert(_that.stock);
      case UpdateStockEvent():
        return update(_that.stock);
      case ActivateStockEvent():
        return activate(_that.id);
      case DeactivateStockEvent():
        return deactivate(_that.id);
      case WatchAllStocksEvent():
        return watchAll();
      case WatchActiveStocksEvent():
        return watchActive();
      case WatchStocksByStoreEvent():
        return watchByStore(_that.storeId);
      case WatchProductStockEvent():
        return watchProductStock(_that.storeId, _that.productId);
      case WatchLowStocksEvent():
        return watchLowStocks(_that.storeId);
      case WatchOutOfStockEvent():
        return watchOutOfStock(_that.storeId);
      case StopWatchingStocksEvent():
        return stopWatching();
      case WatchListUpdatedEvent():
        return watchListUpdated(
            _that.subscriptionId, _that.target, _that.stocks);
      case WatchProductUpdatedEvent():
        return watchProductUpdated(_that.subscriptionId, _that.stock);
      case WatchFailedEvent():
        return watchFailed(_that.subscriptionId, _that.message);
      case WatchDoneEvent():
        return watchDone(_that.subscriptionId);
      case LoadStockStatisticsEvent():
        return loadStatistics(_that.storeId);
      case RefreshStocksEvent():
        return refresh();
      case SelectStockEvent():
        return selectStock(_that.stock);
      case ClearStockSelectionEvent():
        return clearSelection();
      case ClearStockErrorEvent():
        return clearError();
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
    TResult? Function()? loadAll,
    TResult? Function()? loadActive,
    TResult? Function(int id)? getById,
    TResult? Function(int storeId, int productId)? getProductStock,
    TResult? Function(int storeId, bool activeOnly)? loadByStore,
    TResult? Function(int productId, bool activeOnly)? loadByProduct,
    TResult? Function(int? storeId)? loadLowStocks,
    TResult? Function(int? storeId)? loadOutOfStock,
    TResult? Function(ProductStock stock)? insert,
    TResult? Function(ProductStock stock)? update,
    TResult? Function(int id)? activate,
    TResult? Function(int id)? deactivate,
    TResult? Function()? watchAll,
    TResult? Function()? watchActive,
    TResult? Function(int storeId)? watchByStore,
    TResult? Function(int storeId, int productId)? watchProductStock,
    TResult? Function(int? storeId)? watchLowStocks,
    TResult? Function(int? storeId)? watchOutOfStock,
    TResult? Function()? stopWatching,
    TResult? Function(int subscriptionId, ProductStocksWatchList target,
            List<ProductStock> stocks)?
        watchListUpdated,
    TResult? Function(int subscriptionId, ProductStock? stock)?
        watchProductUpdated,
    TResult? Function(int subscriptionId, String message)? watchFailed,
    TResult? Function(int subscriptionId)? watchDone,
    TResult? Function(int storeId)? loadStatistics,
    TResult? Function()? refresh,
    TResult? Function(ProductStock stock)? selectStock,
    TResult? Function()? clearSelection,
    TResult? Function()? clearError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllStocksEvent() when loadAll != null:
        return loadAll();
      case LoadActiveStocksEvent() when loadActive != null:
        return loadActive();
      case GetStockByIdEvent() when getById != null:
        return getById(_that.id);
      case GetProductStockEvent() when getProductStock != null:
        return getProductStock(_that.storeId, _that.productId);
      case LoadStocksByStoreEvent() when loadByStore != null:
        return loadByStore(_that.storeId, _that.activeOnly);
      case LoadStocksByProductEvent() when loadByProduct != null:
        return loadByProduct(_that.productId, _that.activeOnly);
      case LoadLowStocksEvent() when loadLowStocks != null:
        return loadLowStocks(_that.storeId);
      case LoadOutOfStockEvent() when loadOutOfStock != null:
        return loadOutOfStock(_that.storeId);
      case InsertStockEvent() when insert != null:
        return insert(_that.stock);
      case UpdateStockEvent() when update != null:
        return update(_that.stock);
      case ActivateStockEvent() when activate != null:
        return activate(_that.id);
      case DeactivateStockEvent() when deactivate != null:
        return deactivate(_that.id);
      case WatchAllStocksEvent() when watchAll != null:
        return watchAll();
      case WatchActiveStocksEvent() when watchActive != null:
        return watchActive();
      case WatchStocksByStoreEvent() when watchByStore != null:
        return watchByStore(_that.storeId);
      case WatchProductStockEvent() when watchProductStock != null:
        return watchProductStock(_that.storeId, _that.productId);
      case WatchLowStocksEvent() when watchLowStocks != null:
        return watchLowStocks(_that.storeId);
      case WatchOutOfStockEvent() when watchOutOfStock != null:
        return watchOutOfStock(_that.storeId);
      case StopWatchingStocksEvent() when stopWatching != null:
        return stopWatching();
      case WatchListUpdatedEvent() when watchListUpdated != null:
        return watchListUpdated(
            _that.subscriptionId, _that.target, _that.stocks);
      case WatchProductUpdatedEvent() when watchProductUpdated != null:
        return watchProductUpdated(_that.subscriptionId, _that.stock);
      case WatchFailedEvent() when watchFailed != null:
        return watchFailed(_that.subscriptionId, _that.message);
      case WatchDoneEvent() when watchDone != null:
        return watchDone(_that.subscriptionId);
      case LoadStockStatisticsEvent() when loadStatistics != null:
        return loadStatistics(_that.storeId);
      case RefreshStocksEvent() when refresh != null:
        return refresh();
      case SelectStockEvent() when selectStock != null:
        return selectStock(_that.stock);
      case ClearStockSelectionEvent() when clearSelection != null:
        return clearSelection();
      case ClearStockErrorEvent() when clearError != null:
        return clearError();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllStocksEvent implements ProductStocksEvent {
  const LoadAllStocksEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllStocksEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.loadAll()';
  }
}

/// @nodoc

class LoadActiveStocksEvent implements ProductStocksEvent {
  const LoadActiveStocksEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadActiveStocksEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.loadActive()';
  }
}

/// @nodoc

class GetStockByIdEvent implements ProductStocksEvent {
  const GetStockByIdEvent({required this.id});

  final int id;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetStockByIdEventCopyWith<GetStockByIdEvent> get copyWith =>
      _$GetStockByIdEventCopyWithImpl<GetStockByIdEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetStockByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ProductStocksEvent.getById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $GetStockByIdEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $GetStockByIdEventCopyWith(
          GetStockByIdEvent value, $Res Function(GetStockByIdEvent) _then) =
      _$GetStockByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$GetStockByIdEventCopyWithImpl<$Res>
    implements $GetStockByIdEventCopyWith<$Res> {
  _$GetStockByIdEventCopyWithImpl(this._self, this._then);

  final GetStockByIdEvent _self;
  final $Res Function(GetStockByIdEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(GetStockByIdEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class GetProductStockEvent implements ProductStocksEvent {
  const GetProductStockEvent({required this.storeId, required this.productId});

  final int storeId;
  final int productId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetProductStockEventCopyWith<GetProductStockEvent> get copyWith =>
      _$GetProductStockEventCopyWithImpl<GetProductStockEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetProductStockEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, productId);

  @override
  String toString() {
    return 'ProductStocksEvent.getProductStock(storeId: $storeId, productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $GetProductStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $GetProductStockEventCopyWith(GetProductStockEvent value,
          $Res Function(GetProductStockEvent) _then) =
      _$GetProductStockEventCopyWithImpl;
  @useResult
  $Res call({int storeId, int productId});
}

/// @nodoc
class _$GetProductStockEventCopyWithImpl<$Res>
    implements $GetProductStockEventCopyWith<$Res> {
  _$GetProductStockEventCopyWithImpl(this._self, this._then);

  final GetProductStockEvent _self;
  final $Res Function(GetProductStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? productId = null,
  }) {
    return _then(GetProductStockEvent(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadStocksByStoreEvent implements ProductStocksEvent {
  const LoadStocksByStoreEvent(
      {required this.storeId, this.activeOnly = false});

  final int storeId;
  @JsonKey()
  final bool activeOnly;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadStocksByStoreEventCopyWith<LoadStocksByStoreEvent> get copyWith =>
      _$LoadStocksByStoreEventCopyWithImpl<LoadStocksByStoreEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadStocksByStoreEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, activeOnly);

  @override
  String toString() {
    return 'ProductStocksEvent.loadByStore(storeId: $storeId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class $LoadStocksByStoreEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $LoadStocksByStoreEventCopyWith(LoadStocksByStoreEvent value,
          $Res Function(LoadStocksByStoreEvent) _then) =
      _$LoadStocksByStoreEventCopyWithImpl;
  @useResult
  $Res call({int storeId, bool activeOnly});
}

/// @nodoc
class _$LoadStocksByStoreEventCopyWithImpl<$Res>
    implements $LoadStocksByStoreEventCopyWith<$Res> {
  _$LoadStocksByStoreEventCopyWithImpl(this._self, this._then);

  final LoadStocksByStoreEvent _self;
  final $Res Function(LoadStocksByStoreEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? activeOnly = null,
  }) {
    return _then(LoadStocksByStoreEvent(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class LoadStocksByProductEvent implements ProductStocksEvent {
  const LoadStocksByProductEvent(
      {required this.productId, this.activeOnly = false});

  final int productId;
  @JsonKey()
  final bool activeOnly;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadStocksByProductEventCopyWith<LoadStocksByProductEvent> get copyWith =>
      _$LoadStocksByProductEventCopyWithImpl<LoadStocksByProductEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadStocksByProductEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.activeOnly, activeOnly) ||
                other.activeOnly == activeOnly));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, activeOnly);

  @override
  String toString() {
    return 'ProductStocksEvent.loadByProduct(productId: $productId, activeOnly: $activeOnly)';
  }
}

/// @nodoc
abstract mixin class $LoadStocksByProductEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $LoadStocksByProductEventCopyWith(LoadStocksByProductEvent value,
          $Res Function(LoadStocksByProductEvent) _then) =
      _$LoadStocksByProductEventCopyWithImpl;
  @useResult
  $Res call({int productId, bool activeOnly});
}

/// @nodoc
class _$LoadStocksByProductEventCopyWithImpl<$Res>
    implements $LoadStocksByProductEventCopyWith<$Res> {
  _$LoadStocksByProductEventCopyWithImpl(this._self, this._then);

  final LoadStocksByProductEvent _self;
  final $Res Function(LoadStocksByProductEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? activeOnly = null,
  }) {
    return _then(LoadStocksByProductEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      activeOnly: null == activeOnly
          ? _self.activeOnly
          : activeOnly // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class LoadLowStocksEvent implements ProductStocksEvent {
  const LoadLowStocksEvent({this.storeId});

  final int? storeId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadLowStocksEventCopyWith<LoadLowStocksEvent> get copyWith =>
      _$LoadLowStocksEventCopyWithImpl<LoadLowStocksEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadLowStocksEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'ProductStocksEvent.loadLowStocks(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $LoadLowStocksEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $LoadLowStocksEventCopyWith(
          LoadLowStocksEvent value, $Res Function(LoadLowStocksEvent) _then) =
      _$LoadLowStocksEventCopyWithImpl;
  @useResult
  $Res call({int? storeId});
}

/// @nodoc
class _$LoadLowStocksEventCopyWithImpl<$Res>
    implements $LoadLowStocksEventCopyWith<$Res> {
  _$LoadLowStocksEventCopyWithImpl(this._self, this._then);

  final LoadLowStocksEvent _self;
  final $Res Function(LoadLowStocksEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
  }) {
    return _then(LoadLowStocksEvent(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class LoadOutOfStockEvent implements ProductStocksEvent {
  const LoadOutOfStockEvent({this.storeId});

  final int? storeId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadOutOfStockEventCopyWith<LoadOutOfStockEvent> get copyWith =>
      _$LoadOutOfStockEventCopyWithImpl<LoadOutOfStockEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadOutOfStockEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'ProductStocksEvent.loadOutOfStock(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $LoadOutOfStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $LoadOutOfStockEventCopyWith(
          LoadOutOfStockEvent value, $Res Function(LoadOutOfStockEvent) _then) =
      _$LoadOutOfStockEventCopyWithImpl;
  @useResult
  $Res call({int? storeId});
}

/// @nodoc
class _$LoadOutOfStockEventCopyWithImpl<$Res>
    implements $LoadOutOfStockEventCopyWith<$Res> {
  _$LoadOutOfStockEventCopyWithImpl(this._self, this._then);

  final LoadOutOfStockEvent _self;
  final $Res Function(LoadOutOfStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
  }) {
    return _then(LoadOutOfStockEvent(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class InsertStockEvent implements ProductStocksEvent {
  const InsertStockEvent({required this.stock});

  final ProductStock stock;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InsertStockEventCopyWith<InsertStockEvent> get copyWith =>
      _$InsertStockEventCopyWithImpl<InsertStockEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InsertStockEvent &&
            (identical(other.stock, stock) || other.stock == stock));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stock);

  @override
  String toString() {
    return 'ProductStocksEvent.insert(stock: $stock)';
  }
}

/// @nodoc
abstract mixin class $InsertStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $InsertStockEventCopyWith(
          InsertStockEvent value, $Res Function(InsertStockEvent) _then) =
      _$InsertStockEventCopyWithImpl;
  @useResult
  $Res call({ProductStock stock});
}

/// @nodoc
class _$InsertStockEventCopyWithImpl<$Res>
    implements $InsertStockEventCopyWith<$Res> {
  _$InsertStockEventCopyWithImpl(this._self, this._then);

  final InsertStockEvent _self;
  final $Res Function(InsertStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? stock = null,
  }) {
    return _then(InsertStockEvent(
      stock: null == stock
          ? _self.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as ProductStock,
    ));
  }
}

/// @nodoc

class UpdateStockEvent implements ProductStocksEvent {
  const UpdateStockEvent({required this.stock});

  final ProductStock stock;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateStockEventCopyWith<UpdateStockEvent> get copyWith =>
      _$UpdateStockEventCopyWithImpl<UpdateStockEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateStockEvent &&
            (identical(other.stock, stock) || other.stock == stock));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stock);

  @override
  String toString() {
    return 'ProductStocksEvent.update(stock: $stock)';
  }
}

/// @nodoc
abstract mixin class $UpdateStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $UpdateStockEventCopyWith(
          UpdateStockEvent value, $Res Function(UpdateStockEvent) _then) =
      _$UpdateStockEventCopyWithImpl;
  @useResult
  $Res call({ProductStock stock});
}

/// @nodoc
class _$UpdateStockEventCopyWithImpl<$Res>
    implements $UpdateStockEventCopyWith<$Res> {
  _$UpdateStockEventCopyWithImpl(this._self, this._then);

  final UpdateStockEvent _self;
  final $Res Function(UpdateStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? stock = null,
  }) {
    return _then(UpdateStockEvent(
      stock: null == stock
          ? _self.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as ProductStock,
    ));
  }
}

/// @nodoc

class ActivateStockEvent implements ProductStocksEvent {
  const ActivateStockEvent({required this.id});

  final int id;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ActivateStockEventCopyWith<ActivateStockEvent> get copyWith =>
      _$ActivateStockEventCopyWithImpl<ActivateStockEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ActivateStockEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ProductStocksEvent.activate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $ActivateStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $ActivateStockEventCopyWith(
          ActivateStockEvent value, $Res Function(ActivateStockEvent) _then) =
      _$ActivateStockEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$ActivateStockEventCopyWithImpl<$Res>
    implements $ActivateStockEventCopyWith<$Res> {
  _$ActivateStockEventCopyWithImpl(this._self, this._then);

  final ActivateStockEvent _self;
  final $Res Function(ActivateStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(ActivateStockEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeactivateStockEvent implements ProductStocksEvent {
  const DeactivateStockEvent({required this.id});

  final int id;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeactivateStockEventCopyWith<DeactivateStockEvent> get copyWith =>
      _$DeactivateStockEventCopyWithImpl<DeactivateStockEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeactivateStockEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ProductStocksEvent.deactivate(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeactivateStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $DeactivateStockEventCopyWith(DeactivateStockEvent value,
          $Res Function(DeactivateStockEvent) _then) =
      _$DeactivateStockEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeactivateStockEventCopyWithImpl<$Res>
    implements $DeactivateStockEventCopyWith<$Res> {
  _$DeactivateStockEventCopyWithImpl(this._self, this._then);

  final DeactivateStockEvent _self;
  final $Res Function(DeactivateStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeactivateStockEvent(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchAllStocksEvent implements ProductStocksEvent {
  const WatchAllStocksEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllStocksEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.watchAll()';
  }
}

/// @nodoc

class WatchActiveStocksEvent implements ProductStocksEvent {
  const WatchActiveStocksEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchActiveStocksEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.watchActive()';
  }
}

/// @nodoc

class WatchStocksByStoreEvent implements ProductStocksEvent {
  const WatchStocksByStoreEvent({required this.storeId});

  final int storeId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchStocksByStoreEventCopyWith<WatchStocksByStoreEvent> get copyWith =>
      _$WatchStocksByStoreEventCopyWithImpl<WatchStocksByStoreEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchStocksByStoreEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'ProductStocksEvent.watchByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $WatchStocksByStoreEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchStocksByStoreEventCopyWith(WatchStocksByStoreEvent value,
          $Res Function(WatchStocksByStoreEvent) _then) =
      _$WatchStocksByStoreEventCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$WatchStocksByStoreEventCopyWithImpl<$Res>
    implements $WatchStocksByStoreEventCopyWith<$Res> {
  _$WatchStocksByStoreEventCopyWithImpl(this._self, this._then);

  final WatchStocksByStoreEvent _self;
  final $Res Function(WatchStocksByStoreEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(WatchStocksByStoreEvent(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchProductStockEvent implements ProductStocksEvent {
  const WatchProductStockEvent(
      {required this.storeId, required this.productId});

  final int storeId;
  final int productId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchProductStockEventCopyWith<WatchProductStockEvent> get copyWith =>
      _$WatchProductStockEventCopyWithImpl<WatchProductStockEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchProductStockEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, productId);

  @override
  String toString() {
    return 'ProductStocksEvent.watchProductStock(storeId: $storeId, productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $WatchProductStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchProductStockEventCopyWith(WatchProductStockEvent value,
          $Res Function(WatchProductStockEvent) _then) =
      _$WatchProductStockEventCopyWithImpl;
  @useResult
  $Res call({int storeId, int productId});
}

/// @nodoc
class _$WatchProductStockEventCopyWithImpl<$Res>
    implements $WatchProductStockEventCopyWith<$Res> {
  _$WatchProductStockEventCopyWithImpl(this._self, this._then);

  final WatchProductStockEvent _self;
  final $Res Function(WatchProductStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? productId = null,
  }) {
    return _then(WatchProductStockEvent(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchLowStocksEvent implements ProductStocksEvent {
  const WatchLowStocksEvent({this.storeId});

  final int? storeId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchLowStocksEventCopyWith<WatchLowStocksEvent> get copyWith =>
      _$WatchLowStocksEventCopyWithImpl<WatchLowStocksEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchLowStocksEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'ProductStocksEvent.watchLowStocks(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $WatchLowStocksEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchLowStocksEventCopyWith(
          WatchLowStocksEvent value, $Res Function(WatchLowStocksEvent) _then) =
      _$WatchLowStocksEventCopyWithImpl;
  @useResult
  $Res call({int? storeId});
}

/// @nodoc
class _$WatchLowStocksEventCopyWithImpl<$Res>
    implements $WatchLowStocksEventCopyWith<$Res> {
  _$WatchLowStocksEventCopyWithImpl(this._self, this._then);

  final WatchLowStocksEvent _self;
  final $Res Function(WatchLowStocksEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
  }) {
    return _then(WatchLowStocksEvent(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class WatchOutOfStockEvent implements ProductStocksEvent {
  const WatchOutOfStockEvent({this.storeId});

  final int? storeId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchOutOfStockEventCopyWith<WatchOutOfStockEvent> get copyWith =>
      _$WatchOutOfStockEventCopyWithImpl<WatchOutOfStockEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchOutOfStockEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'ProductStocksEvent.watchOutOfStock(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $WatchOutOfStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchOutOfStockEventCopyWith(WatchOutOfStockEvent value,
          $Res Function(WatchOutOfStockEvent) _then) =
      _$WatchOutOfStockEventCopyWithImpl;
  @useResult
  $Res call({int? storeId});
}

/// @nodoc
class _$WatchOutOfStockEventCopyWithImpl<$Res>
    implements $WatchOutOfStockEventCopyWith<$Res> {
  _$WatchOutOfStockEventCopyWithImpl(this._self, this._then);

  final WatchOutOfStockEvent _self;
  final $Res Function(WatchOutOfStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = freezed,
  }) {
    return _then(WatchOutOfStockEvent(
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class StopWatchingStocksEvent implements ProductStocksEvent {
  const StopWatchingStocksEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopWatchingStocksEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.stopWatching()';
  }
}

/// @nodoc

class WatchListUpdatedEvent implements ProductStocksEvent {
  const WatchListUpdatedEvent(
      {required this.subscriptionId,
      required this.target,
      required final List<ProductStock> stocks})
      : _stocks = stocks;

  final int subscriptionId;
  final ProductStocksWatchList target;
  final List<ProductStock> _stocks;
  List<ProductStock> get stocks {
    if (_stocks is EqualUnmodifiableListView) return _stocks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stocks);
  }

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchListUpdatedEventCopyWith<WatchListUpdatedEvent> get copyWith =>
      _$WatchListUpdatedEventCopyWithImpl<WatchListUpdatedEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchListUpdatedEvent &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.target, target) || other.target == target) &&
            const DeepCollectionEquality().equals(other._stocks, _stocks));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId, target,
      const DeepCollectionEquality().hash(_stocks));

  @override
  String toString() {
    return 'ProductStocksEvent.watchListUpdated(subscriptionId: $subscriptionId, target: $target, stocks: $stocks)';
  }
}

/// @nodoc
abstract mixin class $WatchListUpdatedEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchListUpdatedEventCopyWith(WatchListUpdatedEvent value,
          $Res Function(WatchListUpdatedEvent) _then) =
      _$WatchListUpdatedEventCopyWithImpl;
  @useResult
  $Res call(
      {int subscriptionId,
      ProductStocksWatchList target,
      List<ProductStock> stocks});
}

/// @nodoc
class _$WatchListUpdatedEventCopyWithImpl<$Res>
    implements $WatchListUpdatedEventCopyWith<$Res> {
  _$WatchListUpdatedEventCopyWithImpl(this._self, this._then);

  final WatchListUpdatedEvent _self;
  final $Res Function(WatchListUpdatedEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
    Object? target = null,
    Object? stocks = null,
  }) {
    return _then(WatchListUpdatedEvent(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
      target: null == target
          ? _self.target
          : target // ignore: cast_nullable_to_non_nullable
              as ProductStocksWatchList,
      stocks: null == stocks
          ? _self._stocks
          : stocks // ignore: cast_nullable_to_non_nullable
              as List<ProductStock>,
    ));
  }
}

/// @nodoc

class WatchProductUpdatedEvent implements ProductStocksEvent {
  const WatchProductUpdatedEvent(
      {required this.subscriptionId, required this.stock});

  final int subscriptionId;
  final ProductStock? stock;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchProductUpdatedEventCopyWith<WatchProductUpdatedEvent> get copyWith =>
      _$WatchProductUpdatedEventCopyWithImpl<WatchProductUpdatedEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchProductUpdatedEvent &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.stock, stock) || other.stock == stock));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId, stock);

  @override
  String toString() {
    return 'ProductStocksEvent.watchProductUpdated(subscriptionId: $subscriptionId, stock: $stock)';
  }
}

/// @nodoc
abstract mixin class $WatchProductUpdatedEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchProductUpdatedEventCopyWith(WatchProductUpdatedEvent value,
          $Res Function(WatchProductUpdatedEvent) _then) =
      _$WatchProductUpdatedEventCopyWithImpl;
  @useResult
  $Res call({int subscriptionId, ProductStock? stock});
}

/// @nodoc
class _$WatchProductUpdatedEventCopyWithImpl<$Res>
    implements $WatchProductUpdatedEventCopyWith<$Res> {
  _$WatchProductUpdatedEventCopyWithImpl(this._self, this._then);

  final WatchProductUpdatedEvent _self;
  final $Res Function(WatchProductUpdatedEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
    Object? stock = freezed,
  }) {
    return _then(WatchProductUpdatedEvent(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
      stock: freezed == stock
          ? _self.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as ProductStock?,
    ));
  }
}

/// @nodoc

class WatchFailedEvent implements ProductStocksEvent {
  const WatchFailedEvent({required this.subscriptionId, required this.message});

  final int subscriptionId;
  final String message;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchFailedEventCopyWith<WatchFailedEvent> get copyWith =>
      _$WatchFailedEventCopyWithImpl<WatchFailedEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchFailedEvent &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId, message);

  @override
  String toString() {
    return 'ProductStocksEvent.watchFailed(subscriptionId: $subscriptionId, message: $message)';
  }
}

/// @nodoc
abstract mixin class $WatchFailedEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchFailedEventCopyWith(
          WatchFailedEvent value, $Res Function(WatchFailedEvent) _then) =
      _$WatchFailedEventCopyWithImpl;
  @useResult
  $Res call({int subscriptionId, String message});
}

/// @nodoc
class _$WatchFailedEventCopyWithImpl<$Res>
    implements $WatchFailedEventCopyWith<$Res> {
  _$WatchFailedEventCopyWithImpl(this._self, this._then);

  final WatchFailedEvent _self;
  final $Res Function(WatchFailedEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
    Object? message = null,
  }) {
    return _then(WatchFailedEvent(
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

class WatchDoneEvent implements ProductStocksEvent {
  const WatchDoneEvent({required this.subscriptionId});

  final int subscriptionId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchDoneEventCopyWith<WatchDoneEvent> get copyWith =>
      _$WatchDoneEventCopyWithImpl<WatchDoneEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchDoneEvent &&
            (identical(other.subscriptionId, subscriptionId) ||
                other.subscriptionId == subscriptionId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, subscriptionId);

  @override
  String toString() {
    return 'ProductStocksEvent.watchDone(subscriptionId: $subscriptionId)';
  }
}

/// @nodoc
abstract mixin class $WatchDoneEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $WatchDoneEventCopyWith(
          WatchDoneEvent value, $Res Function(WatchDoneEvent) _then) =
      _$WatchDoneEventCopyWithImpl;
  @useResult
  $Res call({int subscriptionId});
}

/// @nodoc
class _$WatchDoneEventCopyWithImpl<$Res>
    implements $WatchDoneEventCopyWith<$Res> {
  _$WatchDoneEventCopyWithImpl(this._self, this._then);

  final WatchDoneEvent _self;
  final $Res Function(WatchDoneEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? subscriptionId = null,
  }) {
    return _then(WatchDoneEvent(
      subscriptionId: null == subscriptionId
          ? _self.subscriptionId
          : subscriptionId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadStockStatisticsEvent implements ProductStocksEvent {
  const LoadStockStatisticsEvent({required this.storeId});

  final int storeId;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadStockStatisticsEventCopyWith<LoadStockStatisticsEvent> get copyWith =>
      _$LoadStockStatisticsEventCopyWithImpl<LoadStockStatisticsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadStockStatisticsEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'ProductStocksEvent.loadStatistics(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $LoadStockStatisticsEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $LoadStockStatisticsEventCopyWith(LoadStockStatisticsEvent value,
          $Res Function(LoadStockStatisticsEvent) _then) =
      _$LoadStockStatisticsEventCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$LoadStockStatisticsEventCopyWithImpl<$Res>
    implements $LoadStockStatisticsEventCopyWith<$Res> {
  _$LoadStockStatisticsEventCopyWithImpl(this._self, this._then);

  final LoadStockStatisticsEvent _self;
  final $Res Function(LoadStockStatisticsEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(LoadStockStatisticsEvent(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class RefreshStocksEvent implements ProductStocksEvent {
  const RefreshStocksEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is RefreshStocksEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.refresh()';
  }
}

/// @nodoc

class SelectStockEvent implements ProductStocksEvent {
  const SelectStockEvent({required this.stock});

  final ProductStock stock;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SelectStockEventCopyWith<SelectStockEvent> get copyWith =>
      _$SelectStockEventCopyWithImpl<SelectStockEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SelectStockEvent &&
            (identical(other.stock, stock) || other.stock == stock));
  }

  @override
  int get hashCode => Object.hash(runtimeType, stock);

  @override
  String toString() {
    return 'ProductStocksEvent.selectStock(stock: $stock)';
  }
}

/// @nodoc
abstract mixin class $SelectStockEventCopyWith<$Res>
    implements $ProductStocksEventCopyWith<$Res> {
  factory $SelectStockEventCopyWith(
          SelectStockEvent value, $Res Function(SelectStockEvent) _then) =
      _$SelectStockEventCopyWithImpl;
  @useResult
  $Res call({ProductStock stock});
}

/// @nodoc
class _$SelectStockEventCopyWithImpl<$Res>
    implements $SelectStockEventCopyWith<$Res> {
  _$SelectStockEventCopyWithImpl(this._self, this._then);

  final SelectStockEvent _self;
  final $Res Function(SelectStockEvent) _then;

  /// Create a copy of ProductStocksEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? stock = null,
  }) {
    return _then(SelectStockEvent(
      stock: null == stock
          ? _self.stock
          : stock // ignore: cast_nullable_to_non_nullable
              as ProductStock,
    ));
  }
}

/// @nodoc

class ClearStockSelectionEvent implements ProductStocksEvent {
  const ClearStockSelectionEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearStockSelectionEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.clearSelection()';
  }
}

/// @nodoc

class ClearStockErrorEvent implements ProductStocksEvent {
  const ClearStockErrorEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearStockErrorEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ProductStocksEvent.clearError()';
  }
}

// dart format on
