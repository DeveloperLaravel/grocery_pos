// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_movements_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockMovementsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StockMovementsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockMovementsEvent()';
  }
}

/// @nodoc
class $StockMovementsEventCopyWith<$Res> {
  $StockMovementsEventCopyWith(
      StockMovementsEvent _, $Res Function(StockMovementsEvent) __);
}

/// Adds pattern-matching-related methods to [StockMovementsEvent].
extension StockMovementsEventPatterns on StockMovementsEvent {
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
    TResult Function(LoadAllMovementsEvent value)? loadAll,
    TResult Function(LoadMovementByIdEvent value)? loadById,
    TResult Function(LoadMovementByNumberEvent value)? loadByNumber,
    TResult Function(LoadMovementsByProductEvent value)? loadByProduct,
    TResult Function(LoadMovementsByStoreEvent value)? loadByStore,
    TResult Function(LoadMovementsByTypeEvent value)? loadByType,
    TResult Function(LoadMovementsByReferenceEvent value)? loadByReference,
    TResult Function(LoadMovementsByDateRangeEvent value)? loadByDateRange,
    TResult Function(WatchAllMovementsEvent value)? watchAll,
    TResult Function(WatchMovementsByProductEvent value)? watchByProduct,
    TResult Function(WatchMovementsByStoreEvent value)? watchByStore,
    TResult Function(StopWatchingMovementsEvent value)? stopWatching,
    TResult Function(RecordStockMovementEvent value)? recordMovement,
    TResult Function(TransferStockEvent value)? transferStock,
    TResult Function(LoadMovementStatisticsEvent value)? loadStatistics,
    TResult Function(LoadMovementCountByStoreEvent value)? loadCountByStore,
    TResult Function(LoadMovementCountByProductEvent value)? loadCountByProduct,
    TResult Function(LoadMovementCountByTypeEvent value)? loadCountByType,
    TResult Function(LoadCurrentStockEvent value)? loadCurrentStock,
    TResult Function(LoadAvailableStockEvent value)? loadAvailableStock,
    TResult Function(LoadAverageCostEvent value)? loadAverageCost,
    TResult Function(ClearMovementSelectionEvent value)? clearSelection,
    TResult Function(ClearMovementErrorEvent value)? clearError,
    TResult Function(ResetStockMovementsEvent value)? reset,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllMovementsEvent() when loadAll != null:
        return loadAll(_that);
      case LoadMovementByIdEvent() when loadById != null:
        return loadById(_that);
      case LoadMovementByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadMovementsByProductEvent() when loadByProduct != null:
        return loadByProduct(_that);
      case LoadMovementsByStoreEvent() when loadByStore != null:
        return loadByStore(_that);
      case LoadMovementsByTypeEvent() when loadByType != null:
        return loadByType(_that);
      case LoadMovementsByReferenceEvent() when loadByReference != null:
        return loadByReference(_that);
      case LoadMovementsByDateRangeEvent() when loadByDateRange != null:
        return loadByDateRange(_that);
      case WatchAllMovementsEvent() when watchAll != null:
        return watchAll(_that);
      case WatchMovementsByProductEvent() when watchByProduct != null:
        return watchByProduct(_that);
      case WatchMovementsByStoreEvent() when watchByStore != null:
        return watchByStore(_that);
      case StopWatchingMovementsEvent() when stopWatching != null:
        return stopWatching(_that);
      case RecordStockMovementEvent() when recordMovement != null:
        return recordMovement(_that);
      case TransferStockEvent() when transferStock != null:
        return transferStock(_that);
      case LoadMovementStatisticsEvent() when loadStatistics != null:
        return loadStatistics(_that);
      case LoadMovementCountByStoreEvent() when loadCountByStore != null:
        return loadCountByStore(_that);
      case LoadMovementCountByProductEvent() when loadCountByProduct != null:
        return loadCountByProduct(_that);
      case LoadMovementCountByTypeEvent() when loadCountByType != null:
        return loadCountByType(_that);
      case LoadCurrentStockEvent() when loadCurrentStock != null:
        return loadCurrentStock(_that);
      case LoadAvailableStockEvent() when loadAvailableStock != null:
        return loadAvailableStock(_that);
      case LoadAverageCostEvent() when loadAverageCost != null:
        return loadAverageCost(_that);
      case ClearMovementSelectionEvent() when clearSelection != null:
        return clearSelection(_that);
      case ClearMovementErrorEvent() when clearError != null:
        return clearError(_that);
      case ResetStockMovementsEvent() when reset != null:
        return reset(_that);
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
    required TResult Function(LoadAllMovementsEvent value) loadAll,
    required TResult Function(LoadMovementByIdEvent value) loadById,
    required TResult Function(LoadMovementByNumberEvent value) loadByNumber,
    required TResult Function(LoadMovementsByProductEvent value) loadByProduct,
    required TResult Function(LoadMovementsByStoreEvent value) loadByStore,
    required TResult Function(LoadMovementsByTypeEvent value) loadByType,
    required TResult Function(LoadMovementsByReferenceEvent value)
        loadByReference,
    required TResult Function(LoadMovementsByDateRangeEvent value)
        loadByDateRange,
    required TResult Function(WatchAllMovementsEvent value) watchAll,
    required TResult Function(WatchMovementsByProductEvent value)
        watchByProduct,
    required TResult Function(WatchMovementsByStoreEvent value) watchByStore,
    required TResult Function(StopWatchingMovementsEvent value) stopWatching,
    required TResult Function(RecordStockMovementEvent value) recordMovement,
    required TResult Function(TransferStockEvent value) transferStock,
    required TResult Function(LoadMovementStatisticsEvent value) loadStatistics,
    required TResult Function(LoadMovementCountByStoreEvent value)
        loadCountByStore,
    required TResult Function(LoadMovementCountByProductEvent value)
        loadCountByProduct,
    required TResult Function(LoadMovementCountByTypeEvent value)
        loadCountByType,
    required TResult Function(LoadCurrentStockEvent value) loadCurrentStock,
    required TResult Function(LoadAvailableStockEvent value) loadAvailableStock,
    required TResult Function(LoadAverageCostEvent value) loadAverageCost,
    required TResult Function(ClearMovementSelectionEvent value) clearSelection,
    required TResult Function(ClearMovementErrorEvent value) clearError,
    required TResult Function(ResetStockMovementsEvent value) reset,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllMovementsEvent():
        return loadAll(_that);
      case LoadMovementByIdEvent():
        return loadById(_that);
      case LoadMovementByNumberEvent():
        return loadByNumber(_that);
      case LoadMovementsByProductEvent():
        return loadByProduct(_that);
      case LoadMovementsByStoreEvent():
        return loadByStore(_that);
      case LoadMovementsByTypeEvent():
        return loadByType(_that);
      case LoadMovementsByReferenceEvent():
        return loadByReference(_that);
      case LoadMovementsByDateRangeEvent():
        return loadByDateRange(_that);
      case WatchAllMovementsEvent():
        return watchAll(_that);
      case WatchMovementsByProductEvent():
        return watchByProduct(_that);
      case WatchMovementsByStoreEvent():
        return watchByStore(_that);
      case StopWatchingMovementsEvent():
        return stopWatching(_that);
      case RecordStockMovementEvent():
        return recordMovement(_that);
      case TransferStockEvent():
        return transferStock(_that);
      case LoadMovementStatisticsEvent():
        return loadStatistics(_that);
      case LoadMovementCountByStoreEvent():
        return loadCountByStore(_that);
      case LoadMovementCountByProductEvent():
        return loadCountByProduct(_that);
      case LoadMovementCountByTypeEvent():
        return loadCountByType(_that);
      case LoadCurrentStockEvent():
        return loadCurrentStock(_that);
      case LoadAvailableStockEvent():
        return loadAvailableStock(_that);
      case LoadAverageCostEvent():
        return loadAverageCost(_that);
      case ClearMovementSelectionEvent():
        return clearSelection(_that);
      case ClearMovementErrorEvent():
        return clearError(_that);
      case ResetStockMovementsEvent():
        return reset(_that);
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
    TResult? Function(LoadAllMovementsEvent value)? loadAll,
    TResult? Function(LoadMovementByIdEvent value)? loadById,
    TResult? Function(LoadMovementByNumberEvent value)? loadByNumber,
    TResult? Function(LoadMovementsByProductEvent value)? loadByProduct,
    TResult? Function(LoadMovementsByStoreEvent value)? loadByStore,
    TResult? Function(LoadMovementsByTypeEvent value)? loadByType,
    TResult? Function(LoadMovementsByReferenceEvent value)? loadByReference,
    TResult? Function(LoadMovementsByDateRangeEvent value)? loadByDateRange,
    TResult? Function(WatchAllMovementsEvent value)? watchAll,
    TResult? Function(WatchMovementsByProductEvent value)? watchByProduct,
    TResult? Function(WatchMovementsByStoreEvent value)? watchByStore,
    TResult? Function(StopWatchingMovementsEvent value)? stopWatching,
    TResult? Function(RecordStockMovementEvent value)? recordMovement,
    TResult? Function(TransferStockEvent value)? transferStock,
    TResult? Function(LoadMovementStatisticsEvent value)? loadStatistics,
    TResult? Function(LoadMovementCountByStoreEvent value)? loadCountByStore,
    TResult? Function(LoadMovementCountByProductEvent value)?
        loadCountByProduct,
    TResult? Function(LoadMovementCountByTypeEvent value)? loadCountByType,
    TResult? Function(LoadCurrentStockEvent value)? loadCurrentStock,
    TResult? Function(LoadAvailableStockEvent value)? loadAvailableStock,
    TResult? Function(LoadAverageCostEvent value)? loadAverageCost,
    TResult? Function(ClearMovementSelectionEvent value)? clearSelection,
    TResult? Function(ClearMovementErrorEvent value)? clearError,
    TResult? Function(ResetStockMovementsEvent value)? reset,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllMovementsEvent() when loadAll != null:
        return loadAll(_that);
      case LoadMovementByIdEvent() when loadById != null:
        return loadById(_that);
      case LoadMovementByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadMovementsByProductEvent() when loadByProduct != null:
        return loadByProduct(_that);
      case LoadMovementsByStoreEvent() when loadByStore != null:
        return loadByStore(_that);
      case LoadMovementsByTypeEvent() when loadByType != null:
        return loadByType(_that);
      case LoadMovementsByReferenceEvent() when loadByReference != null:
        return loadByReference(_that);
      case LoadMovementsByDateRangeEvent() when loadByDateRange != null:
        return loadByDateRange(_that);
      case WatchAllMovementsEvent() when watchAll != null:
        return watchAll(_that);
      case WatchMovementsByProductEvent() when watchByProduct != null:
        return watchByProduct(_that);
      case WatchMovementsByStoreEvent() when watchByStore != null:
        return watchByStore(_that);
      case StopWatchingMovementsEvent() when stopWatching != null:
        return stopWatching(_that);
      case RecordStockMovementEvent() when recordMovement != null:
        return recordMovement(_that);
      case TransferStockEvent() when transferStock != null:
        return transferStock(_that);
      case LoadMovementStatisticsEvent() when loadStatistics != null:
        return loadStatistics(_that);
      case LoadMovementCountByStoreEvent() when loadCountByStore != null:
        return loadCountByStore(_that);
      case LoadMovementCountByProductEvent() when loadCountByProduct != null:
        return loadCountByProduct(_that);
      case LoadMovementCountByTypeEvent() when loadCountByType != null:
        return loadCountByType(_that);
      case LoadCurrentStockEvent() when loadCurrentStock != null:
        return loadCurrentStock(_that);
      case LoadAvailableStockEvent() when loadAvailableStock != null:
        return loadAvailableStock(_that);
      case LoadAverageCostEvent() when loadAverageCost != null:
        return loadAverageCost(_that);
      case ClearMovementSelectionEvent() when clearSelection != null:
        return clearSelection(_that);
      case ClearMovementErrorEvent() when clearError != null:
        return clearError(_that);
      case ResetStockMovementsEvent() when reset != null:
        return reset(_that);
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
    TResult Function(int? limit, int? offset)? loadAll,
    TResult Function(int id)? loadById,
    TResult Function(String number)? loadByNumber,
    TResult Function(int productId, int? limit, int? offset)? loadByProduct,
    TResult Function(int storeId, int? limit, int? offset)? loadByStore,
    TResult Function(String type)? loadByType,
    TResult Function(String referenceType, int referenceId)? loadByReference,
    TResult Function(
            DateTime startDate, DateTime endDate, int? storeId, int? productId)?
        loadByDateRange,
    TResult Function()? watchAll,
    TResult Function(int productId)? watchByProduct,
    TResult Function(int storeId)? watchByStore,
    TResult Function()? stopWatching,
    TResult Function(
            int storeId,
            int productId,
            int? productUnitId,
            String movementNumber,
            String movementType,
            String? referenceType,
            int? referenceId,
            double enteredQuantity,
            double? conversionFactor,
            String? unitName,
            double? unitCost,
            String? note,
            int? createdBy,
            DateTime? movementDate,
            bool? adjustmentIsIncoming)?
        recordMovement,
    TResult Function(
            int fromStoreId,
            int toStoreId,
            int productId,
            int? productUnitId,
            double enteredQuantity,
            double? conversionFactor,
            String? unitName,
            String movementNumber,
            double? unitCost,
            int? createdBy,
            String? note,
            DateTime? movementDate)?
        transferStock,
    TResult Function()? loadStatistics,
    TResult Function(int storeId)? loadCountByStore,
    TResult Function(int productId)? loadCountByProduct,
    TResult Function(String type)? loadCountByType,
    TResult Function(int storeId, int productId)? loadCurrentStock,
    TResult Function(int storeId, int productId)? loadAvailableStock,
    TResult Function(int storeId, int productId)? loadAverageCost,
    TResult Function()? clearSelection,
    TResult Function()? clearError,
    TResult Function()? reset,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllMovementsEvent() when loadAll != null:
        return loadAll(_that.limit, _that.offset);
      case LoadMovementByIdEvent() when loadById != null:
        return loadById(_that.id);
      case LoadMovementByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that.number);
      case LoadMovementsByProductEvent() when loadByProduct != null:
        return loadByProduct(_that.productId, _that.limit, _that.offset);
      case LoadMovementsByStoreEvent() when loadByStore != null:
        return loadByStore(_that.storeId, _that.limit, _that.offset);
      case LoadMovementsByTypeEvent() when loadByType != null:
        return loadByType(_that.type);
      case LoadMovementsByReferenceEvent() when loadByReference != null:
        return loadByReference(_that.referenceType, _that.referenceId);
      case LoadMovementsByDateRangeEvent() when loadByDateRange != null:
        return loadByDateRange(
            _that.startDate, _that.endDate, _that.storeId, _that.productId);
      case WatchAllMovementsEvent() when watchAll != null:
        return watchAll();
      case WatchMovementsByProductEvent() when watchByProduct != null:
        return watchByProduct(_that.productId);
      case WatchMovementsByStoreEvent() when watchByStore != null:
        return watchByStore(_that.storeId);
      case StopWatchingMovementsEvent() when stopWatching != null:
        return stopWatching();
      case RecordStockMovementEvent() when recordMovement != null:
        return recordMovement(
            _that.storeId,
            _that.productId,
            _that.productUnitId,
            _that.movementNumber,
            _that.movementType,
            _that.referenceType,
            _that.referenceId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitName,
            _that.unitCost,
            _that.note,
            _that.createdBy,
            _that.movementDate,
            _that.adjustmentIsIncoming);
      case TransferStockEvent() when transferStock != null:
        return transferStock(
            _that.fromStoreId,
            _that.toStoreId,
            _that.productId,
            _that.productUnitId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitName,
            _that.movementNumber,
            _that.unitCost,
            _that.createdBy,
            _that.note,
            _that.movementDate);
      case LoadMovementStatisticsEvent() when loadStatistics != null:
        return loadStatistics();
      case LoadMovementCountByStoreEvent() when loadCountByStore != null:
        return loadCountByStore(_that.storeId);
      case LoadMovementCountByProductEvent() when loadCountByProduct != null:
        return loadCountByProduct(_that.productId);
      case LoadMovementCountByTypeEvent() when loadCountByType != null:
        return loadCountByType(_that.type);
      case LoadCurrentStockEvent() when loadCurrentStock != null:
        return loadCurrentStock(_that.storeId, _that.productId);
      case LoadAvailableStockEvent() when loadAvailableStock != null:
        return loadAvailableStock(_that.storeId, _that.productId);
      case LoadAverageCostEvent() when loadAverageCost != null:
        return loadAverageCost(_that.storeId, _that.productId);
      case ClearMovementSelectionEvent() when clearSelection != null:
        return clearSelection();
      case ClearMovementErrorEvent() when clearError != null:
        return clearError();
      case ResetStockMovementsEvent() when reset != null:
        return reset();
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
    required TResult Function(int? limit, int? offset) loadAll,
    required TResult Function(int id) loadById,
    required TResult Function(String number) loadByNumber,
    required TResult Function(int productId, int? limit, int? offset)
        loadByProduct,
    required TResult Function(int storeId, int? limit, int? offset) loadByStore,
    required TResult Function(String type) loadByType,
    required TResult Function(String referenceType, int referenceId)
        loadByReference,
    required TResult Function(
            DateTime startDate, DateTime endDate, int? storeId, int? productId)
        loadByDateRange,
    required TResult Function() watchAll,
    required TResult Function(int productId) watchByProduct,
    required TResult Function(int storeId) watchByStore,
    required TResult Function() stopWatching,
    required TResult Function(
            int storeId,
            int productId,
            int? productUnitId,
            String movementNumber,
            String movementType,
            String? referenceType,
            int? referenceId,
            double enteredQuantity,
            double? conversionFactor,
            String? unitName,
            double? unitCost,
            String? note,
            int? createdBy,
            DateTime? movementDate,
            bool? adjustmentIsIncoming)
        recordMovement,
    required TResult Function(
            int fromStoreId,
            int toStoreId,
            int productId,
            int? productUnitId,
            double enteredQuantity,
            double? conversionFactor,
            String? unitName,
            String movementNumber,
            double? unitCost,
            int? createdBy,
            String? note,
            DateTime? movementDate)
        transferStock,
    required TResult Function() loadStatistics,
    required TResult Function(int storeId) loadCountByStore,
    required TResult Function(int productId) loadCountByProduct,
    required TResult Function(String type) loadCountByType,
    required TResult Function(int storeId, int productId) loadCurrentStock,
    required TResult Function(int storeId, int productId) loadAvailableStock,
    required TResult Function(int storeId, int productId) loadAverageCost,
    required TResult Function() clearSelection,
    required TResult Function() clearError,
    required TResult Function() reset,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllMovementsEvent():
        return loadAll(_that.limit, _that.offset);
      case LoadMovementByIdEvent():
        return loadById(_that.id);
      case LoadMovementByNumberEvent():
        return loadByNumber(_that.number);
      case LoadMovementsByProductEvent():
        return loadByProduct(_that.productId, _that.limit, _that.offset);
      case LoadMovementsByStoreEvent():
        return loadByStore(_that.storeId, _that.limit, _that.offset);
      case LoadMovementsByTypeEvent():
        return loadByType(_that.type);
      case LoadMovementsByReferenceEvent():
        return loadByReference(_that.referenceType, _that.referenceId);
      case LoadMovementsByDateRangeEvent():
        return loadByDateRange(
            _that.startDate, _that.endDate, _that.storeId, _that.productId);
      case WatchAllMovementsEvent():
        return watchAll();
      case WatchMovementsByProductEvent():
        return watchByProduct(_that.productId);
      case WatchMovementsByStoreEvent():
        return watchByStore(_that.storeId);
      case StopWatchingMovementsEvent():
        return stopWatching();
      case RecordStockMovementEvent():
        return recordMovement(
            _that.storeId,
            _that.productId,
            _that.productUnitId,
            _that.movementNumber,
            _that.movementType,
            _that.referenceType,
            _that.referenceId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitName,
            _that.unitCost,
            _that.note,
            _that.createdBy,
            _that.movementDate,
            _that.adjustmentIsIncoming);
      case TransferStockEvent():
        return transferStock(
            _that.fromStoreId,
            _that.toStoreId,
            _that.productId,
            _that.productUnitId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitName,
            _that.movementNumber,
            _that.unitCost,
            _that.createdBy,
            _that.note,
            _that.movementDate);
      case LoadMovementStatisticsEvent():
        return loadStatistics();
      case LoadMovementCountByStoreEvent():
        return loadCountByStore(_that.storeId);
      case LoadMovementCountByProductEvent():
        return loadCountByProduct(_that.productId);
      case LoadMovementCountByTypeEvent():
        return loadCountByType(_that.type);
      case LoadCurrentStockEvent():
        return loadCurrentStock(_that.storeId, _that.productId);
      case LoadAvailableStockEvent():
        return loadAvailableStock(_that.storeId, _that.productId);
      case LoadAverageCostEvent():
        return loadAverageCost(_that.storeId, _that.productId);
      case ClearMovementSelectionEvent():
        return clearSelection();
      case ClearMovementErrorEvent():
        return clearError();
      case ResetStockMovementsEvent():
        return reset();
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
    TResult? Function(int? limit, int? offset)? loadAll,
    TResult? Function(int id)? loadById,
    TResult? Function(String number)? loadByNumber,
    TResult? Function(int productId, int? limit, int? offset)? loadByProduct,
    TResult? Function(int storeId, int? limit, int? offset)? loadByStore,
    TResult? Function(String type)? loadByType,
    TResult? Function(String referenceType, int referenceId)? loadByReference,
    TResult? Function(
            DateTime startDate, DateTime endDate, int? storeId, int? productId)?
        loadByDateRange,
    TResult? Function()? watchAll,
    TResult? Function(int productId)? watchByProduct,
    TResult? Function(int storeId)? watchByStore,
    TResult? Function()? stopWatching,
    TResult? Function(
            int storeId,
            int productId,
            int? productUnitId,
            String movementNumber,
            String movementType,
            String? referenceType,
            int? referenceId,
            double enteredQuantity,
            double? conversionFactor,
            String? unitName,
            double? unitCost,
            String? note,
            int? createdBy,
            DateTime? movementDate,
            bool? adjustmentIsIncoming)?
        recordMovement,
    TResult? Function(
            int fromStoreId,
            int toStoreId,
            int productId,
            int? productUnitId,
            double enteredQuantity,
            double? conversionFactor,
            String? unitName,
            String movementNumber,
            double? unitCost,
            int? createdBy,
            String? note,
            DateTime? movementDate)?
        transferStock,
    TResult? Function()? loadStatistics,
    TResult? Function(int storeId)? loadCountByStore,
    TResult? Function(int productId)? loadCountByProduct,
    TResult? Function(String type)? loadCountByType,
    TResult? Function(int storeId, int productId)? loadCurrentStock,
    TResult? Function(int storeId, int productId)? loadAvailableStock,
    TResult? Function(int storeId, int productId)? loadAverageCost,
    TResult? Function()? clearSelection,
    TResult? Function()? clearError,
    TResult? Function()? reset,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllMovementsEvent() when loadAll != null:
        return loadAll(_that.limit, _that.offset);
      case LoadMovementByIdEvent() when loadById != null:
        return loadById(_that.id);
      case LoadMovementByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that.number);
      case LoadMovementsByProductEvent() when loadByProduct != null:
        return loadByProduct(_that.productId, _that.limit, _that.offset);
      case LoadMovementsByStoreEvent() when loadByStore != null:
        return loadByStore(_that.storeId, _that.limit, _that.offset);
      case LoadMovementsByTypeEvent() when loadByType != null:
        return loadByType(_that.type);
      case LoadMovementsByReferenceEvent() when loadByReference != null:
        return loadByReference(_that.referenceType, _that.referenceId);
      case LoadMovementsByDateRangeEvent() when loadByDateRange != null:
        return loadByDateRange(
            _that.startDate, _that.endDate, _that.storeId, _that.productId);
      case WatchAllMovementsEvent() when watchAll != null:
        return watchAll();
      case WatchMovementsByProductEvent() when watchByProduct != null:
        return watchByProduct(_that.productId);
      case WatchMovementsByStoreEvent() when watchByStore != null:
        return watchByStore(_that.storeId);
      case StopWatchingMovementsEvent() when stopWatching != null:
        return stopWatching();
      case RecordStockMovementEvent() when recordMovement != null:
        return recordMovement(
            _that.storeId,
            _that.productId,
            _that.productUnitId,
            _that.movementNumber,
            _that.movementType,
            _that.referenceType,
            _that.referenceId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitName,
            _that.unitCost,
            _that.note,
            _that.createdBy,
            _that.movementDate,
            _that.adjustmentIsIncoming);
      case TransferStockEvent() when transferStock != null:
        return transferStock(
            _that.fromStoreId,
            _that.toStoreId,
            _that.productId,
            _that.productUnitId,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitName,
            _that.movementNumber,
            _that.unitCost,
            _that.createdBy,
            _that.note,
            _that.movementDate);
      case LoadMovementStatisticsEvent() when loadStatistics != null:
        return loadStatistics();
      case LoadMovementCountByStoreEvent() when loadCountByStore != null:
        return loadCountByStore(_that.storeId);
      case LoadMovementCountByProductEvent() when loadCountByProduct != null:
        return loadCountByProduct(_that.productId);
      case LoadMovementCountByTypeEvent() when loadCountByType != null:
        return loadCountByType(_that.type);
      case LoadCurrentStockEvent() when loadCurrentStock != null:
        return loadCurrentStock(_that.storeId, _that.productId);
      case LoadAvailableStockEvent() when loadAvailableStock != null:
        return loadAvailableStock(_that.storeId, _that.productId);
      case LoadAverageCostEvent() when loadAverageCost != null:
        return loadAverageCost(_that.storeId, _that.productId);
      case ClearMovementSelectionEvent() when clearSelection != null:
        return clearSelection();
      case ClearMovementErrorEvent() when clearError != null:
        return clearError();
      case ResetStockMovementsEvent() when reset != null:
        return reset();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllMovementsEvent implements StockMovementsEvent {
  const LoadAllMovementsEvent({this.limit, this.offset});

  final int? limit;
  final int? offset;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadAllMovementsEventCopyWith<LoadAllMovementsEvent> get copyWith =>
      _$LoadAllMovementsEventCopyWithImpl<LoadAllMovementsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadAllMovementsEvent &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit, offset);

  @override
  String toString() {
    return 'StockMovementsEvent.loadAll(limit: $limit, offset: $offset)';
  }
}

/// @nodoc
abstract mixin class $LoadAllMovementsEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadAllMovementsEventCopyWith(LoadAllMovementsEvent value,
          $Res Function(LoadAllMovementsEvent) _then) =
      _$LoadAllMovementsEventCopyWithImpl;
  @useResult
  $Res call({int? limit, int? offset});
}

/// @nodoc
class _$LoadAllMovementsEventCopyWithImpl<$Res>
    implements $LoadAllMovementsEventCopyWith<$Res> {
  _$LoadAllMovementsEventCopyWithImpl(this._self, this._then);

  final LoadAllMovementsEvent _self;
  final $Res Function(LoadAllMovementsEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? limit = freezed,
    Object? offset = freezed,
  }) {
    return _then(LoadAllMovementsEvent(
      limit: freezed == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      offset: freezed == offset
          ? _self.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class LoadMovementByIdEvent implements StockMovementsEvent {
  const LoadMovementByIdEvent(this.id);

  final int id;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementByIdEventCopyWith<LoadMovementByIdEvent> get copyWith =>
      _$LoadMovementByIdEventCopyWithImpl<LoadMovementByIdEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockMovementsEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementByIdEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementByIdEventCopyWith(LoadMovementByIdEvent value,
          $Res Function(LoadMovementByIdEvent) _then) =
      _$LoadMovementByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadMovementByIdEventCopyWithImpl<$Res>
    implements $LoadMovementByIdEventCopyWith<$Res> {
  _$LoadMovementByIdEventCopyWithImpl(this._self, this._then);

  final LoadMovementByIdEvent _self;
  final $Res Function(LoadMovementByIdEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadMovementByIdEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadMovementByNumberEvent implements StockMovementsEvent {
  const LoadMovementByNumberEvent(this.number);

  final String number;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementByNumberEventCopyWith<LoadMovementByNumberEvent> get copyWith =>
      _$LoadMovementByNumberEventCopyWithImpl<LoadMovementByNumberEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementByNumberEvent &&
            (identical(other.number, number) || other.number == number));
  }

  @override
  int get hashCode => Object.hash(runtimeType, number);

  @override
  String toString() {
    return 'StockMovementsEvent.loadByNumber(number: $number)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementByNumberEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementByNumberEventCopyWith(LoadMovementByNumberEvent value,
          $Res Function(LoadMovementByNumberEvent) _then) =
      _$LoadMovementByNumberEventCopyWithImpl;
  @useResult
  $Res call({String number});
}

/// @nodoc
class _$LoadMovementByNumberEventCopyWithImpl<$Res>
    implements $LoadMovementByNumberEventCopyWith<$Res> {
  _$LoadMovementByNumberEventCopyWithImpl(this._self, this._then);

  final LoadMovementByNumberEvent _self;
  final $Res Function(LoadMovementByNumberEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? number = null,
  }) {
    return _then(LoadMovementByNumberEvent(
      null == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadMovementsByProductEvent implements StockMovementsEvent {
  const LoadMovementsByProductEvent(
      {required this.productId, this.limit, this.offset});

  final int productId;
  final int? limit;
  final int? offset;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementsByProductEventCopyWith<LoadMovementsByProductEvent>
      get copyWith => _$LoadMovementsByProductEventCopyWithImpl<
          LoadMovementsByProductEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementsByProductEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId, limit, offset);

  @override
  String toString() {
    return 'StockMovementsEvent.loadByProduct(productId: $productId, limit: $limit, offset: $offset)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementsByProductEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementsByProductEventCopyWith(
          LoadMovementsByProductEvent value,
          $Res Function(LoadMovementsByProductEvent) _then) =
      _$LoadMovementsByProductEventCopyWithImpl;
  @useResult
  $Res call({int productId, int? limit, int? offset});
}

/// @nodoc
class _$LoadMovementsByProductEventCopyWithImpl<$Res>
    implements $LoadMovementsByProductEventCopyWith<$Res> {
  _$LoadMovementsByProductEventCopyWithImpl(this._self, this._then);

  final LoadMovementsByProductEvent _self;
  final $Res Function(LoadMovementsByProductEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
    Object? limit = freezed,
    Object? offset = freezed,
  }) {
    return _then(LoadMovementsByProductEvent(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      limit: freezed == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      offset: freezed == offset
          ? _self.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class LoadMovementsByStoreEvent implements StockMovementsEvent {
  const LoadMovementsByStoreEvent(
      {required this.storeId, this.limit, this.offset});

  final int storeId;
  final int? limit;
  final int? offset;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementsByStoreEventCopyWith<LoadMovementsByStoreEvent> get copyWith =>
      _$LoadMovementsByStoreEventCopyWithImpl<LoadMovementsByStoreEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementsByStoreEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, limit, offset);

  @override
  String toString() {
    return 'StockMovementsEvent.loadByStore(storeId: $storeId, limit: $limit, offset: $offset)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementsByStoreEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementsByStoreEventCopyWith(LoadMovementsByStoreEvent value,
          $Res Function(LoadMovementsByStoreEvent) _then) =
      _$LoadMovementsByStoreEventCopyWithImpl;
  @useResult
  $Res call({int storeId, int? limit, int? offset});
}

/// @nodoc
class _$LoadMovementsByStoreEventCopyWithImpl<$Res>
    implements $LoadMovementsByStoreEventCopyWith<$Res> {
  _$LoadMovementsByStoreEventCopyWithImpl(this._self, this._then);

  final LoadMovementsByStoreEvent _self;
  final $Res Function(LoadMovementsByStoreEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? limit = freezed,
    Object? offset = freezed,
  }) {
    return _then(LoadMovementsByStoreEvent(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      limit: freezed == limit
          ? _self.limit
          : limit // ignore: cast_nullable_to_non_nullable
              as int?,
      offset: freezed == offset
          ? _self.offset
          : offset // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class LoadMovementsByTypeEvent implements StockMovementsEvent {
  const LoadMovementsByTypeEvent(this.type);

  final String type;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementsByTypeEventCopyWith<LoadMovementsByTypeEvent> get copyWith =>
      _$LoadMovementsByTypeEventCopyWithImpl<LoadMovementsByTypeEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementsByTypeEvent &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @override
  String toString() {
    return 'StockMovementsEvent.loadByType(type: $type)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementsByTypeEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementsByTypeEventCopyWith(LoadMovementsByTypeEvent value,
          $Res Function(LoadMovementsByTypeEvent) _then) =
      _$LoadMovementsByTypeEventCopyWithImpl;
  @useResult
  $Res call({String type});
}

/// @nodoc
class _$LoadMovementsByTypeEventCopyWithImpl<$Res>
    implements $LoadMovementsByTypeEventCopyWith<$Res> {
  _$LoadMovementsByTypeEventCopyWithImpl(this._self, this._then);

  final LoadMovementsByTypeEvent _self;
  final $Res Function(LoadMovementsByTypeEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
  }) {
    return _then(LoadMovementsByTypeEvent(
      null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadMovementsByReferenceEvent implements StockMovementsEvent {
  const LoadMovementsByReferenceEvent(
      {required this.referenceType, required this.referenceId});

  final String referenceType;
  final int referenceId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementsByReferenceEventCopyWith<LoadMovementsByReferenceEvent>
      get copyWith => _$LoadMovementsByReferenceEventCopyWithImpl<
          LoadMovementsByReferenceEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementsByReferenceEvent &&
            (identical(other.referenceType, referenceType) ||
                other.referenceType == referenceType) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, referenceType, referenceId);

  @override
  String toString() {
    return 'StockMovementsEvent.loadByReference(referenceType: $referenceType, referenceId: $referenceId)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementsByReferenceEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementsByReferenceEventCopyWith(
          LoadMovementsByReferenceEvent value,
          $Res Function(LoadMovementsByReferenceEvent) _then) =
      _$LoadMovementsByReferenceEventCopyWithImpl;
  @useResult
  $Res call({String referenceType, int referenceId});
}

/// @nodoc
class _$LoadMovementsByReferenceEventCopyWithImpl<$Res>
    implements $LoadMovementsByReferenceEventCopyWith<$Res> {
  _$LoadMovementsByReferenceEventCopyWithImpl(this._self, this._then);

  final LoadMovementsByReferenceEvent _self;
  final $Res Function(LoadMovementsByReferenceEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? referenceType = null,
    Object? referenceId = null,
  }) {
    return _then(LoadMovementsByReferenceEvent(
      referenceType: null == referenceType
          ? _self.referenceType
          : referenceType // ignore: cast_nullable_to_non_nullable
              as String,
      referenceId: null == referenceId
          ? _self.referenceId
          : referenceId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadMovementsByDateRangeEvent implements StockMovementsEvent {
  const LoadMovementsByDateRangeEvent(
      {required this.startDate,
      required this.endDate,
      this.storeId,
      this.productId});

  final DateTime startDate;
  final DateTime endDate;
  final int? storeId;
  final int? productId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementsByDateRangeEventCopyWith<LoadMovementsByDateRangeEvent>
      get copyWith => _$LoadMovementsByDateRangeEventCopyWithImpl<
          LoadMovementsByDateRangeEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementsByDateRangeEvent &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, startDate, endDate, storeId, productId);

  @override
  String toString() {
    return 'StockMovementsEvent.loadByDateRange(startDate: $startDate, endDate: $endDate, storeId: $storeId, productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementsByDateRangeEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementsByDateRangeEventCopyWith(
          LoadMovementsByDateRangeEvent value,
          $Res Function(LoadMovementsByDateRangeEvent) _then) =
      _$LoadMovementsByDateRangeEventCopyWithImpl;
  @useResult
  $Res call(
      {DateTime startDate, DateTime endDate, int? storeId, int? productId});
}

/// @nodoc
class _$LoadMovementsByDateRangeEventCopyWithImpl<$Res>
    implements $LoadMovementsByDateRangeEventCopyWith<$Res> {
  _$LoadMovementsByDateRangeEventCopyWithImpl(this._self, this._then);

  final LoadMovementsByDateRangeEvent _self;
  final $Res Function(LoadMovementsByDateRangeEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
    Object? storeId = freezed,
    Object? productId = freezed,
  }) {
    return _then(LoadMovementsByDateRangeEvent(
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      storeId: freezed == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int?,
      productId: freezed == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class WatchAllMovementsEvent implements StockMovementsEvent {
  const WatchAllMovementsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllMovementsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockMovementsEvent.watchAll()';
  }
}

/// @nodoc

class WatchMovementsByProductEvent implements StockMovementsEvent {
  const WatchMovementsByProductEvent(this.productId);

  final int productId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchMovementsByProductEventCopyWith<WatchMovementsByProductEvent>
      get copyWith => _$WatchMovementsByProductEventCopyWithImpl<
          WatchMovementsByProductEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchMovementsByProductEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'StockMovementsEvent.watchByProduct(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $WatchMovementsByProductEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $WatchMovementsByProductEventCopyWith(
          WatchMovementsByProductEvent value,
          $Res Function(WatchMovementsByProductEvent) _then) =
      _$WatchMovementsByProductEventCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$WatchMovementsByProductEventCopyWithImpl<$Res>
    implements $WatchMovementsByProductEventCopyWith<$Res> {
  _$WatchMovementsByProductEventCopyWithImpl(this._self, this._then);

  final WatchMovementsByProductEvent _self;
  final $Res Function(WatchMovementsByProductEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(WatchMovementsByProductEvent(
      null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchMovementsByStoreEvent implements StockMovementsEvent {
  const WatchMovementsByStoreEvent(this.storeId);

  final int storeId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchMovementsByStoreEventCopyWith<WatchMovementsByStoreEvent>
      get copyWith =>
          _$WatchMovementsByStoreEventCopyWithImpl<WatchMovementsByStoreEvent>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchMovementsByStoreEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'StockMovementsEvent.watchByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $WatchMovementsByStoreEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $WatchMovementsByStoreEventCopyWith(WatchMovementsByStoreEvent value,
          $Res Function(WatchMovementsByStoreEvent) _then) =
      _$WatchMovementsByStoreEventCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$WatchMovementsByStoreEventCopyWithImpl<$Res>
    implements $WatchMovementsByStoreEventCopyWith<$Res> {
  _$WatchMovementsByStoreEventCopyWithImpl(this._self, this._then);

  final WatchMovementsByStoreEvent _self;
  final $Res Function(WatchMovementsByStoreEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(WatchMovementsByStoreEvent(
      null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingMovementsEvent implements StockMovementsEvent {
  const StopWatchingMovementsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StopWatchingMovementsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockMovementsEvent.stopWatching()';
  }
}

/// @nodoc

class RecordStockMovementEvent implements StockMovementsEvent {
  const RecordStockMovementEvent(
      {required this.storeId,
      required this.productId,
      this.productUnitId,
      required this.movementNumber,
      required this.movementType,
      this.referenceType,
      this.referenceId,
      required this.enteredQuantity,
      this.conversionFactor,
      this.unitName,
      this.unitCost,
      this.note,
      this.createdBy,
      this.movementDate,
      this.adjustmentIsIncoming});

  final int storeId;
  final int productId;
  final int? productUnitId;
  final String movementNumber;
  final String movementType;
  final String? referenceType;
  final int? referenceId;
  final double enteredQuantity;
  final double? conversionFactor;
  final String? unitName;
  final double? unitCost;
  final String? note;
  final int? createdBy;
  final DateTime? movementDate;
  final bool? adjustmentIsIncoming;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RecordStockMovementEventCopyWith<RecordStockMovementEvent> get copyWith =>
      _$RecordStockMovementEventCopyWithImpl<RecordStockMovementEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RecordStockMovementEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.movementNumber, movementNumber) ||
                other.movementNumber == movementNumber) &&
            (identical(other.movementType, movementType) ||
                other.movementType == movementType) &&
            (identical(other.referenceType, referenceType) ||
                other.referenceType == referenceType) &&
            (identical(other.referenceId, referenceId) ||
                other.referenceId == referenceId) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.movementDate, movementDate) ||
                other.movementDate == movementDate) &&
            (identical(other.adjustmentIsIncoming, adjustmentIsIncoming) ||
                other.adjustmentIsIncoming == adjustmentIsIncoming));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      storeId,
      productId,
      productUnitId,
      movementNumber,
      movementType,
      referenceType,
      referenceId,
      enteredQuantity,
      conversionFactor,
      unitName,
      unitCost,
      note,
      createdBy,
      movementDate,
      adjustmentIsIncoming);

  @override
  String toString() {
    return 'StockMovementsEvent.recordMovement(storeId: $storeId, productId: $productId, productUnitId: $productUnitId, movementNumber: $movementNumber, movementType: $movementType, referenceType: $referenceType, referenceId: $referenceId, enteredQuantity: $enteredQuantity, conversionFactor: $conversionFactor, unitName: $unitName, unitCost: $unitCost, note: $note, createdBy: $createdBy, movementDate: $movementDate, adjustmentIsIncoming: $adjustmentIsIncoming)';
  }
}

/// @nodoc
abstract mixin class $RecordStockMovementEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $RecordStockMovementEventCopyWith(RecordStockMovementEvent value,
          $Res Function(RecordStockMovementEvent) _then) =
      _$RecordStockMovementEventCopyWithImpl;
  @useResult
  $Res call(
      {int storeId,
      int productId,
      int? productUnitId,
      String movementNumber,
      String movementType,
      String? referenceType,
      int? referenceId,
      double enteredQuantity,
      double? conversionFactor,
      String? unitName,
      double? unitCost,
      String? note,
      int? createdBy,
      DateTime? movementDate,
      bool? adjustmentIsIncoming});
}

/// @nodoc
class _$RecordStockMovementEventCopyWithImpl<$Res>
    implements $RecordStockMovementEventCopyWith<$Res> {
  _$RecordStockMovementEventCopyWithImpl(this._self, this._then);

  final RecordStockMovementEvent _self;
  final $Res Function(RecordStockMovementEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? movementNumber = null,
    Object? movementType = null,
    Object? referenceType = freezed,
    Object? referenceId = freezed,
    Object? enteredQuantity = null,
    Object? conversionFactor = freezed,
    Object? unitName = freezed,
    Object? unitCost = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
    Object? movementDate = freezed,
    Object? adjustmentIsIncoming = freezed,
  }) {
    return _then(RecordStockMovementEvent(
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      movementNumber: null == movementNumber
          ? _self.movementNumber
          : movementNumber // ignore: cast_nullable_to_non_nullable
              as String,
      movementType: null == movementType
          ? _self.movementType
          : movementType // ignore: cast_nullable_to_non_nullable
              as String,
      referenceType: freezed == referenceType
          ? _self.referenceType
          : referenceType // ignore: cast_nullable_to_non_nullable
              as String?,
      referenceId: freezed == referenceId
          ? _self.referenceId
          : referenceId // ignore: cast_nullable_to_non_nullable
              as int?,
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: freezed == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double?,
      unitName: freezed == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String?,
      unitCost: freezed == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      movementDate: freezed == movementDate
          ? _self.movementDate
          : movementDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      adjustmentIsIncoming: freezed == adjustmentIsIncoming
          ? _self.adjustmentIsIncoming
          : adjustmentIsIncoming // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc

class TransferStockEvent implements StockMovementsEvent {
  const TransferStockEvent(
      {required this.fromStoreId,
      required this.toStoreId,
      required this.productId,
      this.productUnitId,
      required this.enteredQuantity,
      this.conversionFactor,
      this.unitName,
      required this.movementNumber,
      this.unitCost,
      this.createdBy,
      this.note,
      this.movementDate});

  final int fromStoreId;
  final int toStoreId;
  final int productId;
  final int? productUnitId;
  final double enteredQuantity;
  final double? conversionFactor;
  final String? unitName;
  final String movementNumber;
  final double? unitCost;
  final int? createdBy;
  final String? note;
  final DateTime? movementDate;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransferStockEventCopyWith<TransferStockEvent> get copyWith =>
      _$TransferStockEventCopyWithImpl<TransferStockEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransferStockEvent &&
            (identical(other.fromStoreId, fromStoreId) ||
                other.fromStoreId == fromStoreId) &&
            (identical(other.toStoreId, toStoreId) ||
                other.toStoreId == toStoreId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.movementNumber, movementNumber) ||
                other.movementNumber == movementNumber) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.movementDate, movementDate) ||
                other.movementDate == movementDate));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      fromStoreId,
      toStoreId,
      productId,
      productUnitId,
      enteredQuantity,
      conversionFactor,
      unitName,
      movementNumber,
      unitCost,
      createdBy,
      note,
      movementDate);

  @override
  String toString() {
    return 'StockMovementsEvent.transferStock(fromStoreId: $fromStoreId, toStoreId: $toStoreId, productId: $productId, productUnitId: $productUnitId, enteredQuantity: $enteredQuantity, conversionFactor: $conversionFactor, unitName: $unitName, movementNumber: $movementNumber, unitCost: $unitCost, createdBy: $createdBy, note: $note, movementDate: $movementDate)';
  }
}

/// @nodoc
abstract mixin class $TransferStockEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $TransferStockEventCopyWith(
          TransferStockEvent value, $Res Function(TransferStockEvent) _then) =
      _$TransferStockEventCopyWithImpl;
  @useResult
  $Res call(
      {int fromStoreId,
      int toStoreId,
      int productId,
      int? productUnitId,
      double enteredQuantity,
      double? conversionFactor,
      String? unitName,
      String movementNumber,
      double? unitCost,
      int? createdBy,
      String? note,
      DateTime? movementDate});
}

/// @nodoc
class _$TransferStockEventCopyWithImpl<$Res>
    implements $TransferStockEventCopyWith<$Res> {
  _$TransferStockEventCopyWithImpl(this._self, this._then);

  final TransferStockEvent _self;
  final $Res Function(TransferStockEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? fromStoreId = null,
    Object? toStoreId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? enteredQuantity = null,
    Object? conversionFactor = freezed,
    Object? unitName = freezed,
    Object? movementNumber = null,
    Object? unitCost = freezed,
    Object? createdBy = freezed,
    Object? note = freezed,
    Object? movementDate = freezed,
  }) {
    return _then(TransferStockEvent(
      fromStoreId: null == fromStoreId
          ? _self.fromStoreId
          : fromStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      toStoreId: null == toStoreId
          ? _self.toStoreId
          : toStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: freezed == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double?,
      unitName: freezed == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String?,
      movementNumber: null == movementNumber
          ? _self.movementNumber
          : movementNumber // ignore: cast_nullable_to_non_nullable
              as String,
      unitCost: freezed == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      movementDate: freezed == movementDate
          ? _self.movementDate
          : movementDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class LoadMovementStatisticsEvent implements StockMovementsEvent {
  const LoadMovementStatisticsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementStatisticsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockMovementsEvent.loadStatistics()';
  }
}

/// @nodoc

class LoadMovementCountByStoreEvent implements StockMovementsEvent {
  const LoadMovementCountByStoreEvent(this.storeId);

  final int storeId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementCountByStoreEventCopyWith<LoadMovementCountByStoreEvent>
      get copyWith => _$LoadMovementCountByStoreEventCopyWithImpl<
          LoadMovementCountByStoreEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementCountByStoreEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'StockMovementsEvent.loadCountByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementCountByStoreEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementCountByStoreEventCopyWith(
          LoadMovementCountByStoreEvent value,
          $Res Function(LoadMovementCountByStoreEvent) _then) =
      _$LoadMovementCountByStoreEventCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$LoadMovementCountByStoreEventCopyWithImpl<$Res>
    implements $LoadMovementCountByStoreEventCopyWith<$Res> {
  _$LoadMovementCountByStoreEventCopyWithImpl(this._self, this._then);

  final LoadMovementCountByStoreEvent _self;
  final $Res Function(LoadMovementCountByStoreEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(LoadMovementCountByStoreEvent(
      null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadMovementCountByProductEvent implements StockMovementsEvent {
  const LoadMovementCountByProductEvent(this.productId);

  final int productId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementCountByProductEventCopyWith<LoadMovementCountByProductEvent>
      get copyWith => _$LoadMovementCountByProductEventCopyWithImpl<
          LoadMovementCountByProductEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementCountByProductEvent &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'StockMovementsEvent.loadCountByProduct(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementCountByProductEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementCountByProductEventCopyWith(
          LoadMovementCountByProductEvent value,
          $Res Function(LoadMovementCountByProductEvent) _then) =
      _$LoadMovementCountByProductEventCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$LoadMovementCountByProductEventCopyWithImpl<$Res>
    implements $LoadMovementCountByProductEventCopyWith<$Res> {
  _$LoadMovementCountByProductEventCopyWithImpl(this._self, this._then);

  final LoadMovementCountByProductEvent _self;
  final $Res Function(LoadMovementCountByProductEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(LoadMovementCountByProductEvent(
      null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadMovementCountByTypeEvent implements StockMovementsEvent {
  const LoadMovementCountByTypeEvent(this.type);

  final String type;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadMovementCountByTypeEventCopyWith<LoadMovementCountByTypeEvent>
      get copyWith => _$LoadMovementCountByTypeEventCopyWithImpl<
          LoadMovementCountByTypeEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadMovementCountByTypeEvent &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @override
  String toString() {
    return 'StockMovementsEvent.loadCountByType(type: $type)';
  }
}

/// @nodoc
abstract mixin class $LoadMovementCountByTypeEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadMovementCountByTypeEventCopyWith(
          LoadMovementCountByTypeEvent value,
          $Res Function(LoadMovementCountByTypeEvent) _then) =
      _$LoadMovementCountByTypeEventCopyWithImpl;
  @useResult
  $Res call({String type});
}

/// @nodoc
class _$LoadMovementCountByTypeEventCopyWithImpl<$Res>
    implements $LoadMovementCountByTypeEventCopyWith<$Res> {
  _$LoadMovementCountByTypeEventCopyWithImpl(this._self, this._then);

  final LoadMovementCountByTypeEvent _self;
  final $Res Function(LoadMovementCountByTypeEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? type = null,
  }) {
    return _then(LoadMovementCountByTypeEvent(
      null == type
          ? _self.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadCurrentStockEvent implements StockMovementsEvent {
  const LoadCurrentStockEvent({required this.storeId, required this.productId});

  final int storeId;
  final int productId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCurrentStockEventCopyWith<LoadCurrentStockEvent> get copyWith =>
      _$LoadCurrentStockEventCopyWithImpl<LoadCurrentStockEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCurrentStockEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, productId);

  @override
  String toString() {
    return 'StockMovementsEvent.loadCurrentStock(storeId: $storeId, productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadCurrentStockEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadCurrentStockEventCopyWith(LoadCurrentStockEvent value,
          $Res Function(LoadCurrentStockEvent) _then) =
      _$LoadCurrentStockEventCopyWithImpl;
  @useResult
  $Res call({int storeId, int productId});
}

/// @nodoc
class _$LoadCurrentStockEventCopyWithImpl<$Res>
    implements $LoadCurrentStockEventCopyWith<$Res> {
  _$LoadCurrentStockEventCopyWithImpl(this._self, this._then);

  final LoadCurrentStockEvent _self;
  final $Res Function(LoadCurrentStockEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? productId = null,
  }) {
    return _then(LoadCurrentStockEvent(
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

class LoadAvailableStockEvent implements StockMovementsEvent {
  const LoadAvailableStockEvent(
      {required this.storeId, required this.productId});

  final int storeId;
  final int productId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadAvailableStockEventCopyWith<LoadAvailableStockEvent> get copyWith =>
      _$LoadAvailableStockEventCopyWithImpl<LoadAvailableStockEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadAvailableStockEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, productId);

  @override
  String toString() {
    return 'StockMovementsEvent.loadAvailableStock(storeId: $storeId, productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadAvailableStockEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadAvailableStockEventCopyWith(LoadAvailableStockEvent value,
          $Res Function(LoadAvailableStockEvent) _then) =
      _$LoadAvailableStockEventCopyWithImpl;
  @useResult
  $Res call({int storeId, int productId});
}

/// @nodoc
class _$LoadAvailableStockEventCopyWithImpl<$Res>
    implements $LoadAvailableStockEventCopyWith<$Res> {
  _$LoadAvailableStockEventCopyWithImpl(this._self, this._then);

  final LoadAvailableStockEvent _self;
  final $Res Function(LoadAvailableStockEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? productId = null,
  }) {
    return _then(LoadAvailableStockEvent(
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

class LoadAverageCostEvent implements StockMovementsEvent {
  const LoadAverageCostEvent({required this.storeId, required this.productId});

  final int storeId;
  final int productId;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadAverageCostEventCopyWith<LoadAverageCostEvent> get copyWith =>
      _$LoadAverageCostEventCopyWithImpl<LoadAverageCostEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadAverageCostEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId, productId);

  @override
  String toString() {
    return 'StockMovementsEvent.loadAverageCost(storeId: $storeId, productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadAverageCostEventCopyWith<$Res>
    implements $StockMovementsEventCopyWith<$Res> {
  factory $LoadAverageCostEventCopyWith(LoadAverageCostEvent value,
          $Res Function(LoadAverageCostEvent) _then) =
      _$LoadAverageCostEventCopyWithImpl;
  @useResult
  $Res call({int storeId, int productId});
}

/// @nodoc
class _$LoadAverageCostEventCopyWithImpl<$Res>
    implements $LoadAverageCostEventCopyWith<$Res> {
  _$LoadAverageCostEventCopyWithImpl(this._self, this._then);

  final LoadAverageCostEvent _self;
  final $Res Function(LoadAverageCostEvent) _then;

  /// Create a copy of StockMovementsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
    Object? productId = null,
  }) {
    return _then(LoadAverageCostEvent(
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

class ClearMovementSelectionEvent implements StockMovementsEvent {
  const ClearMovementSelectionEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearMovementSelectionEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockMovementsEvent.clearSelection()';
  }
}

/// @nodoc

class ClearMovementErrorEvent implements StockMovementsEvent {
  const ClearMovementErrorEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearMovementErrorEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockMovementsEvent.clearError()';
  }
}

/// @nodoc

class ResetStockMovementsEvent implements StockMovementsEvent {
  const ResetStockMovementsEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ResetStockMovementsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockMovementsEvent.reset()';
  }
}

// dart format on
