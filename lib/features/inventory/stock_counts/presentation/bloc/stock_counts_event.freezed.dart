// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_counts_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockCountsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StockCountsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockCountsEvent()';
  }
}

/// @nodoc
class $StockCountsEventCopyWith<$Res> {
  $StockCountsEventCopyWith(
      StockCountsEvent _, $Res Function(StockCountsEvent) __);
}

/// Adds pattern-matching-related methods to [StockCountsEvent].
extension StockCountsEventPatterns on StockCountsEvent {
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
    TResult Function(LoadAllCounts value)? loadAll,
    TResult Function(LoadCountById value)? loadById,
    TResult Function(LoadCountByNumber value)? loadByNumber,
    TResult Function(LoadCountDetails value)? loadDetails,
    TResult Function(LoadCountsByStore value)? loadByStore,
    TResult Function(LoadCountsByStatus value)? loadByStatus,
    TResult Function(LoadCountsByDateRange value)? loadByDateRange,
    TResult Function(CreateCount value)? create,
    TResult Function(UpdateCount value)? update,
    TResult Function(DeleteCount value)? delete,
    TResult Function(WatchAllCounts value)? watchAll,
    TResult Function(WatchCountById value)? watchById,
    TResult Function(WatchCountsByStore value)? watchByStore,
    TResult Function(StopWatchingCounts value)? stopWatching,
    TResult Function(LoadCountItems value)? loadItems,
    TResult Function(WatchCountItems value)? watchItems,
    TResult Function(AddCountItem value)? addItem,
    TResult Function(UpdateCountItem value)? updateItem,
    TResult Function(DeleteCountItem value)? deleteItem,
    TResult Function(DeleteAllCountItems value)? deleteAllItems,
    TResult Function(LoadCountItemById value)? loadItemById,
    TResult Function(StartCount value)? start,
    TResult Function(CompleteCount value)? complete,
    TResult Function(ApproveCount value)? approve,
    TResult Function(CancelCount value)? cancel,
    TResult Function(ApplyCount value)? apply,
    TResult Function(LoadCountStatistics value)? loadStatistics,
    TResult Function(CountsUpdated value)? countsUpdated,
    TResult Function(CountUpdated value)? countUpdated,
    TResult Function(CountItemsUpdated value)? itemsUpdated,
    TResult Function(CountStreamError value)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCounts() when loadAll != null:
        return loadAll(_that);
      case LoadCountById() when loadById != null:
        return loadById(_that);
      case LoadCountByNumber() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadCountDetails() when loadDetails != null:
        return loadDetails(_that);
      case LoadCountsByStore() when loadByStore != null:
        return loadByStore(_that);
      case LoadCountsByStatus() when loadByStatus != null:
        return loadByStatus(_that);
      case LoadCountsByDateRange() when loadByDateRange != null:
        return loadByDateRange(_that);
      case CreateCount() when create != null:
        return create(_that);
      case UpdateCount() when update != null:
        return update(_that);
      case DeleteCount() when delete != null:
        return delete(_that);
      case WatchAllCounts() when watchAll != null:
        return watchAll(_that);
      case WatchCountById() when watchById != null:
        return watchById(_that);
      case WatchCountsByStore() when watchByStore != null:
        return watchByStore(_that);
      case StopWatchingCounts() when stopWatching != null:
        return stopWatching(_that);
      case LoadCountItems() when loadItems != null:
        return loadItems(_that);
      case WatchCountItems() when watchItems != null:
        return watchItems(_that);
      case AddCountItem() when addItem != null:
        return addItem(_that);
      case UpdateCountItem() when updateItem != null:
        return updateItem(_that);
      case DeleteCountItem() when deleteItem != null:
        return deleteItem(_that);
      case DeleteAllCountItems() when deleteAllItems != null:
        return deleteAllItems(_that);
      case LoadCountItemById() when loadItemById != null:
        return loadItemById(_that);
      case StartCount() when start != null:
        return start(_that);
      case CompleteCount() when complete != null:
        return complete(_that);
      case ApproveCount() when approve != null:
        return approve(_that);
      case CancelCount() when cancel != null:
        return cancel(_that);
      case ApplyCount() when apply != null:
        return apply(_that);
      case LoadCountStatistics() when loadStatistics != null:
        return loadStatistics(_that);
      case CountsUpdated() when countsUpdated != null:
        return countsUpdated(_that);
      case CountUpdated() when countUpdated != null:
        return countUpdated(_that);
      case CountItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that);
      case CountStreamError() when streamError != null:
        return streamError(_that);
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
    required TResult Function(LoadAllCounts value) loadAll,
    required TResult Function(LoadCountById value) loadById,
    required TResult Function(LoadCountByNumber value) loadByNumber,
    required TResult Function(LoadCountDetails value) loadDetails,
    required TResult Function(LoadCountsByStore value) loadByStore,
    required TResult Function(LoadCountsByStatus value) loadByStatus,
    required TResult Function(LoadCountsByDateRange value) loadByDateRange,
    required TResult Function(CreateCount value) create,
    required TResult Function(UpdateCount value) update,
    required TResult Function(DeleteCount value) delete,
    required TResult Function(WatchAllCounts value) watchAll,
    required TResult Function(WatchCountById value) watchById,
    required TResult Function(WatchCountsByStore value) watchByStore,
    required TResult Function(StopWatchingCounts value) stopWatching,
    required TResult Function(LoadCountItems value) loadItems,
    required TResult Function(WatchCountItems value) watchItems,
    required TResult Function(AddCountItem value) addItem,
    required TResult Function(UpdateCountItem value) updateItem,
    required TResult Function(DeleteCountItem value) deleteItem,
    required TResult Function(DeleteAllCountItems value) deleteAllItems,
    required TResult Function(LoadCountItemById value) loadItemById,
    required TResult Function(StartCount value) start,
    required TResult Function(CompleteCount value) complete,
    required TResult Function(ApproveCount value) approve,
    required TResult Function(CancelCount value) cancel,
    required TResult Function(ApplyCount value) apply,
    required TResult Function(LoadCountStatistics value) loadStatistics,
    required TResult Function(CountsUpdated value) countsUpdated,
    required TResult Function(CountUpdated value) countUpdated,
    required TResult Function(CountItemsUpdated value) itemsUpdated,
    required TResult Function(CountStreamError value) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCounts():
        return loadAll(_that);
      case LoadCountById():
        return loadById(_that);
      case LoadCountByNumber():
        return loadByNumber(_that);
      case LoadCountDetails():
        return loadDetails(_that);
      case LoadCountsByStore():
        return loadByStore(_that);
      case LoadCountsByStatus():
        return loadByStatus(_that);
      case LoadCountsByDateRange():
        return loadByDateRange(_that);
      case CreateCount():
        return create(_that);
      case UpdateCount():
        return update(_that);
      case DeleteCount():
        return delete(_that);
      case WatchAllCounts():
        return watchAll(_that);
      case WatchCountById():
        return watchById(_that);
      case WatchCountsByStore():
        return watchByStore(_that);
      case StopWatchingCounts():
        return stopWatching(_that);
      case LoadCountItems():
        return loadItems(_that);
      case WatchCountItems():
        return watchItems(_that);
      case AddCountItem():
        return addItem(_that);
      case UpdateCountItem():
        return updateItem(_that);
      case DeleteCountItem():
        return deleteItem(_that);
      case DeleteAllCountItems():
        return deleteAllItems(_that);
      case LoadCountItemById():
        return loadItemById(_that);
      case StartCount():
        return start(_that);
      case CompleteCount():
        return complete(_that);
      case ApproveCount():
        return approve(_that);
      case CancelCount():
        return cancel(_that);
      case ApplyCount():
        return apply(_that);
      case LoadCountStatistics():
        return loadStatistics(_that);
      case CountsUpdated():
        return countsUpdated(_that);
      case CountUpdated():
        return countUpdated(_that);
      case CountItemsUpdated():
        return itemsUpdated(_that);
      case CountStreamError():
        return streamError(_that);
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
    TResult? Function(LoadAllCounts value)? loadAll,
    TResult? Function(LoadCountById value)? loadById,
    TResult? Function(LoadCountByNumber value)? loadByNumber,
    TResult? Function(LoadCountDetails value)? loadDetails,
    TResult? Function(LoadCountsByStore value)? loadByStore,
    TResult? Function(LoadCountsByStatus value)? loadByStatus,
    TResult? Function(LoadCountsByDateRange value)? loadByDateRange,
    TResult? Function(CreateCount value)? create,
    TResult? Function(UpdateCount value)? update,
    TResult? Function(DeleteCount value)? delete,
    TResult? Function(WatchAllCounts value)? watchAll,
    TResult? Function(WatchCountById value)? watchById,
    TResult? Function(WatchCountsByStore value)? watchByStore,
    TResult? Function(StopWatchingCounts value)? stopWatching,
    TResult? Function(LoadCountItems value)? loadItems,
    TResult? Function(WatchCountItems value)? watchItems,
    TResult? Function(AddCountItem value)? addItem,
    TResult? Function(UpdateCountItem value)? updateItem,
    TResult? Function(DeleteCountItem value)? deleteItem,
    TResult? Function(DeleteAllCountItems value)? deleteAllItems,
    TResult? Function(LoadCountItemById value)? loadItemById,
    TResult? Function(StartCount value)? start,
    TResult? Function(CompleteCount value)? complete,
    TResult? Function(ApproveCount value)? approve,
    TResult? Function(CancelCount value)? cancel,
    TResult? Function(ApplyCount value)? apply,
    TResult? Function(LoadCountStatistics value)? loadStatistics,
    TResult? Function(CountsUpdated value)? countsUpdated,
    TResult? Function(CountUpdated value)? countUpdated,
    TResult? Function(CountItemsUpdated value)? itemsUpdated,
    TResult? Function(CountStreamError value)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCounts() when loadAll != null:
        return loadAll(_that);
      case LoadCountById() when loadById != null:
        return loadById(_that);
      case LoadCountByNumber() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadCountDetails() when loadDetails != null:
        return loadDetails(_that);
      case LoadCountsByStore() when loadByStore != null:
        return loadByStore(_that);
      case LoadCountsByStatus() when loadByStatus != null:
        return loadByStatus(_that);
      case LoadCountsByDateRange() when loadByDateRange != null:
        return loadByDateRange(_that);
      case CreateCount() when create != null:
        return create(_that);
      case UpdateCount() when update != null:
        return update(_that);
      case DeleteCount() when delete != null:
        return delete(_that);
      case WatchAllCounts() when watchAll != null:
        return watchAll(_that);
      case WatchCountById() when watchById != null:
        return watchById(_that);
      case WatchCountsByStore() when watchByStore != null:
        return watchByStore(_that);
      case StopWatchingCounts() when stopWatching != null:
        return stopWatching(_that);
      case LoadCountItems() when loadItems != null:
        return loadItems(_that);
      case WatchCountItems() when watchItems != null:
        return watchItems(_that);
      case AddCountItem() when addItem != null:
        return addItem(_that);
      case UpdateCountItem() when updateItem != null:
        return updateItem(_that);
      case DeleteCountItem() when deleteItem != null:
        return deleteItem(_that);
      case DeleteAllCountItems() when deleteAllItems != null:
        return deleteAllItems(_that);
      case LoadCountItemById() when loadItemById != null:
        return loadItemById(_that);
      case StartCount() when start != null:
        return start(_that);
      case CompleteCount() when complete != null:
        return complete(_that);
      case ApproveCount() when approve != null:
        return approve(_that);
      case CancelCount() when cancel != null:
        return cancel(_that);
      case ApplyCount() when apply != null:
        return apply(_that);
      case LoadCountStatistics() when loadStatistics != null:
        return loadStatistics(_that);
      case CountsUpdated() when countsUpdated != null:
        return countsUpdated(_that);
      case CountUpdated() when countUpdated != null:
        return countUpdated(_that);
      case CountItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that);
      case CountStreamError() when streamError != null:
        return streamError(_that);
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
    TResult Function(int id)? loadById,
    TResult Function(String countNumber)? loadByNumber,
    TResult Function(int id)? loadDetails,
    TResult Function(int storeId)? loadByStore,
    TResult Function(StockCountStatus status)? loadByStatus,
    TResult Function(DateTime startDate, DateTime endDate)? loadByDateRange,
    TResult Function(
            String countNumber,
            int storeId,
            DateTime countDate,
            bool isBlindCount,
            bool freezeStock,
            String? note,
            String? createdBy)?
        create,
    TResult Function(
            int id,
            String countNumber,
            int storeId,
            DateTime countDate,
            bool isBlindCount,
            bool freezeStock,
            String? note)?
        update,
    TResult Function(int id)? delete,
    TResult Function()? watchAll,
    TResult Function(int id)? watchById,
    TResult Function(int storeId)? watchByStore,
    TResult Function()? stopWatching,
    TResult Function(int countId)? loadItems,
    TResult Function(int countId)? watchItems,
    TResult Function(
            int countId,
            int productId,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note)?
        addItem,
    TResult Function(
            int id,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note,
            DateTime? countedAt,
            String? countedBy)?
        updateItem,
    TResult Function(int id)? deleteItem,
    TResult Function(int countId)? deleteAllItems,
    TResult Function(int id)? loadItemById,
    TResult Function(int countId, String countedBy)? start,
    TResult Function(int countId)? complete,
    TResult Function(int countId, String approvedBy)? approve,
    TResult Function(int countId)? cancel,
    TResult Function(int countId, String appliedBy)? apply,
    TResult Function(int countId)? loadStatistics,
    TResult Function(List<StockCount> counts)? countsUpdated,
    TResult Function(StockCount? count)? countUpdated,
    TResult Function(List<StockCountItem> items)? itemsUpdated,
    TResult Function(String message)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCounts() when loadAll != null:
        return loadAll();
      case LoadCountById() when loadById != null:
        return loadById(_that.id);
      case LoadCountByNumber() when loadByNumber != null:
        return loadByNumber(_that.countNumber);
      case LoadCountDetails() when loadDetails != null:
        return loadDetails(_that.id);
      case LoadCountsByStore() when loadByStore != null:
        return loadByStore(_that.storeId);
      case LoadCountsByStatus() when loadByStatus != null:
        return loadByStatus(_that.status);
      case LoadCountsByDateRange() when loadByDateRange != null:
        return loadByDateRange(_that.startDate, _that.endDate);
      case CreateCount() when create != null:
        return create(_that.countNumber, _that.storeId, _that.countDate,
            _that.isBlindCount, _that.freezeStock, _that.note, _that.createdBy);
      case UpdateCount() when update != null:
        return update(_that.id, _that.countNumber, _that.storeId,
            _that.countDate, _that.isBlindCount, _that.freezeStock, _that.note);
      case DeleteCount() when delete != null:
        return delete(_that.id);
      case WatchAllCounts() when watchAll != null:
        return watchAll();
      case WatchCountById() when watchById != null:
        return watchById(_that.id);
      case WatchCountsByStore() when watchByStore != null:
        return watchByStore(_that.storeId);
      case StopWatchingCounts() when stopWatching != null:
        return stopWatching();
      case LoadCountItems() when loadItems != null:
        return loadItems(_that.countId);
      case WatchCountItems() when watchItems != null:
        return watchItems(_that.countId);
      case AddCountItem() when addItem != null:
        return addItem(
            _that.countId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note);
      case UpdateCountItem() when updateItem != null:
        return updateItem(
            _that.id,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note,
            _that.countedAt,
            _that.countedBy);
      case DeleteCountItem() when deleteItem != null:
        return deleteItem(_that.id);
      case DeleteAllCountItems() when deleteAllItems != null:
        return deleteAllItems(_that.countId);
      case LoadCountItemById() when loadItemById != null:
        return loadItemById(_that.id);
      case StartCount() when start != null:
        return start(_that.countId, _that.countedBy);
      case CompleteCount() when complete != null:
        return complete(_that.countId);
      case ApproveCount() when approve != null:
        return approve(_that.countId, _that.approvedBy);
      case CancelCount() when cancel != null:
        return cancel(_that.countId);
      case ApplyCount() when apply != null:
        return apply(_that.countId, _that.appliedBy);
      case LoadCountStatistics() when loadStatistics != null:
        return loadStatistics(_that.countId);
      case CountsUpdated() when countsUpdated != null:
        return countsUpdated(_that.counts);
      case CountUpdated() when countUpdated != null:
        return countUpdated(_that.count);
      case CountItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that.items);
      case CountStreamError() when streamError != null:
        return streamError(_that.message);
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
    required TResult Function(int id) loadById,
    required TResult Function(String countNumber) loadByNumber,
    required TResult Function(int id) loadDetails,
    required TResult Function(int storeId) loadByStore,
    required TResult Function(StockCountStatus status) loadByStatus,
    required TResult Function(DateTime startDate, DateTime endDate)
        loadByDateRange,
    required TResult Function(
            String countNumber,
            int storeId,
            DateTime countDate,
            bool isBlindCount,
            bool freezeStock,
            String? note,
            String? createdBy)
        create,
    required TResult Function(
            int id,
            String countNumber,
            int storeId,
            DateTime countDate,
            bool isBlindCount,
            bool freezeStock,
            String? note)
        update,
    required TResult Function(int id) delete,
    required TResult Function() watchAll,
    required TResult Function(int id) watchById,
    required TResult Function(int storeId) watchByStore,
    required TResult Function() stopWatching,
    required TResult Function(int countId) loadItems,
    required TResult Function(int countId) watchItems,
    required TResult Function(
            int countId,
            int productId,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note)
        addItem,
    required TResult Function(
            int id,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note,
            DateTime? countedAt,
            String? countedBy)
        updateItem,
    required TResult Function(int id) deleteItem,
    required TResult Function(int countId) deleteAllItems,
    required TResult Function(int id) loadItemById,
    required TResult Function(int countId, String countedBy) start,
    required TResult Function(int countId) complete,
    required TResult Function(int countId, String approvedBy) approve,
    required TResult Function(int countId) cancel,
    required TResult Function(int countId, String appliedBy) apply,
    required TResult Function(int countId) loadStatistics,
    required TResult Function(List<StockCount> counts) countsUpdated,
    required TResult Function(StockCount? count) countUpdated,
    required TResult Function(List<StockCountItem> items) itemsUpdated,
    required TResult Function(String message) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCounts():
        return loadAll();
      case LoadCountById():
        return loadById(_that.id);
      case LoadCountByNumber():
        return loadByNumber(_that.countNumber);
      case LoadCountDetails():
        return loadDetails(_that.id);
      case LoadCountsByStore():
        return loadByStore(_that.storeId);
      case LoadCountsByStatus():
        return loadByStatus(_that.status);
      case LoadCountsByDateRange():
        return loadByDateRange(_that.startDate, _that.endDate);
      case CreateCount():
        return create(_that.countNumber, _that.storeId, _that.countDate,
            _that.isBlindCount, _that.freezeStock, _that.note, _that.createdBy);
      case UpdateCount():
        return update(_that.id, _that.countNumber, _that.storeId,
            _that.countDate, _that.isBlindCount, _that.freezeStock, _that.note);
      case DeleteCount():
        return delete(_that.id);
      case WatchAllCounts():
        return watchAll();
      case WatchCountById():
        return watchById(_that.id);
      case WatchCountsByStore():
        return watchByStore(_that.storeId);
      case StopWatchingCounts():
        return stopWatching();
      case LoadCountItems():
        return loadItems(_that.countId);
      case WatchCountItems():
        return watchItems(_that.countId);
      case AddCountItem():
        return addItem(
            _that.countId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note);
      case UpdateCountItem():
        return updateItem(
            _that.id,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note,
            _that.countedAt,
            _that.countedBy);
      case DeleteCountItem():
        return deleteItem(_that.id);
      case DeleteAllCountItems():
        return deleteAllItems(_that.countId);
      case LoadCountItemById():
        return loadItemById(_that.id);
      case StartCount():
        return start(_that.countId, _that.countedBy);
      case CompleteCount():
        return complete(_that.countId);
      case ApproveCount():
        return approve(_that.countId, _that.approvedBy);
      case CancelCount():
        return cancel(_that.countId);
      case ApplyCount():
        return apply(_that.countId, _that.appliedBy);
      case LoadCountStatistics():
        return loadStatistics(_that.countId);
      case CountsUpdated():
        return countsUpdated(_that.counts);
      case CountUpdated():
        return countUpdated(_that.count);
      case CountItemsUpdated():
        return itemsUpdated(_that.items);
      case CountStreamError():
        return streamError(_that.message);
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
    TResult? Function(int id)? loadById,
    TResult? Function(String countNumber)? loadByNumber,
    TResult? Function(int id)? loadDetails,
    TResult? Function(int storeId)? loadByStore,
    TResult? Function(StockCountStatus status)? loadByStatus,
    TResult? Function(DateTime startDate, DateTime endDate)? loadByDateRange,
    TResult? Function(
            String countNumber,
            int storeId,
            DateTime countDate,
            bool isBlindCount,
            bool freezeStock,
            String? note,
            String? createdBy)?
        create,
    TResult? Function(
            int id,
            String countNumber,
            int storeId,
            DateTime countDate,
            bool isBlindCount,
            bool freezeStock,
            String? note)?
        update,
    TResult? Function(int id)? delete,
    TResult? Function()? watchAll,
    TResult? Function(int id)? watchById,
    TResult? Function(int storeId)? watchByStore,
    TResult? Function()? stopWatching,
    TResult? Function(int countId)? loadItems,
    TResult? Function(int countId)? watchItems,
    TResult? Function(
            int countId,
            int productId,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note)?
        addItem,
    TResult? Function(
            int id,
            int? productUnitId,
            String unitName,
            double conversionFactor,
            double systemQuantity,
            double? countedEnteredQuantity,
            double? countedQuantity,
            double? difference,
            double unitCost,
            String? note,
            DateTime? countedAt,
            String? countedBy)?
        updateItem,
    TResult? Function(int id)? deleteItem,
    TResult? Function(int countId)? deleteAllItems,
    TResult? Function(int id)? loadItemById,
    TResult? Function(int countId, String countedBy)? start,
    TResult? Function(int countId)? complete,
    TResult? Function(int countId, String approvedBy)? approve,
    TResult? Function(int countId)? cancel,
    TResult? Function(int countId, String appliedBy)? apply,
    TResult? Function(int countId)? loadStatistics,
    TResult? Function(List<StockCount> counts)? countsUpdated,
    TResult? Function(StockCount? count)? countUpdated,
    TResult? Function(List<StockCountItem> items)? itemsUpdated,
    TResult? Function(String message)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllCounts() when loadAll != null:
        return loadAll();
      case LoadCountById() when loadById != null:
        return loadById(_that.id);
      case LoadCountByNumber() when loadByNumber != null:
        return loadByNumber(_that.countNumber);
      case LoadCountDetails() when loadDetails != null:
        return loadDetails(_that.id);
      case LoadCountsByStore() when loadByStore != null:
        return loadByStore(_that.storeId);
      case LoadCountsByStatus() when loadByStatus != null:
        return loadByStatus(_that.status);
      case LoadCountsByDateRange() when loadByDateRange != null:
        return loadByDateRange(_that.startDate, _that.endDate);
      case CreateCount() when create != null:
        return create(_that.countNumber, _that.storeId, _that.countDate,
            _that.isBlindCount, _that.freezeStock, _that.note, _that.createdBy);
      case UpdateCount() when update != null:
        return update(_that.id, _that.countNumber, _that.storeId,
            _that.countDate, _that.isBlindCount, _that.freezeStock, _that.note);
      case DeleteCount() when delete != null:
        return delete(_that.id);
      case WatchAllCounts() when watchAll != null:
        return watchAll();
      case WatchCountById() when watchById != null:
        return watchById(_that.id);
      case WatchCountsByStore() when watchByStore != null:
        return watchByStore(_that.storeId);
      case StopWatchingCounts() when stopWatching != null:
        return stopWatching();
      case LoadCountItems() when loadItems != null:
        return loadItems(_that.countId);
      case WatchCountItems() when watchItems != null:
        return watchItems(_that.countId);
      case AddCountItem() when addItem != null:
        return addItem(
            _that.countId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note);
      case UpdateCountItem() when updateItem != null:
        return updateItem(
            _that.id,
            _that.productUnitId,
            _that.unitName,
            _that.conversionFactor,
            _that.systemQuantity,
            _that.countedEnteredQuantity,
            _that.countedQuantity,
            _that.difference,
            _that.unitCost,
            _that.note,
            _that.countedAt,
            _that.countedBy);
      case DeleteCountItem() when deleteItem != null:
        return deleteItem(_that.id);
      case DeleteAllCountItems() when deleteAllItems != null:
        return deleteAllItems(_that.countId);
      case LoadCountItemById() when loadItemById != null:
        return loadItemById(_that.id);
      case StartCount() when start != null:
        return start(_that.countId, _that.countedBy);
      case CompleteCount() when complete != null:
        return complete(_that.countId);
      case ApproveCount() when approve != null:
        return approve(_that.countId, _that.approvedBy);
      case CancelCount() when cancel != null:
        return cancel(_that.countId);
      case ApplyCount() when apply != null:
        return apply(_that.countId, _that.appliedBy);
      case LoadCountStatistics() when loadStatistics != null:
        return loadStatistics(_that.countId);
      case CountsUpdated() when countsUpdated != null:
        return countsUpdated(_that.counts);
      case CountUpdated() when countUpdated != null:
        return countUpdated(_that.count);
      case CountItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that.items);
      case CountStreamError() when streamError != null:
        return streamError(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllCounts implements StockCountsEvent {
  const LoadAllCounts();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllCounts);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockCountsEvent.loadAll()';
  }
}

/// @nodoc

class LoadCountById implements StockCountsEvent {
  const LoadCountById(this.id);

  final int id;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountByIdCopyWith<LoadCountById> get copyWith =>
      _$LoadCountByIdCopyWithImpl<LoadCountById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockCountsEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadCountByIdCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountByIdCopyWith(
          LoadCountById value, $Res Function(LoadCountById) _then) =
      _$LoadCountByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadCountByIdCopyWithImpl<$Res>
    implements $LoadCountByIdCopyWith<$Res> {
  _$LoadCountByIdCopyWithImpl(this._self, this._then);

  final LoadCountById _self;
  final $Res Function(LoadCountById) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadCountById(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCountByNumber implements StockCountsEvent {
  const LoadCountByNumber(this.countNumber);

  final String countNumber;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountByNumberCopyWith<LoadCountByNumber> get copyWith =>
      _$LoadCountByNumberCopyWithImpl<LoadCountByNumber>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountByNumber &&
            (identical(other.countNumber, countNumber) ||
                other.countNumber == countNumber));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countNumber);

  @override
  String toString() {
    return 'StockCountsEvent.loadByNumber(countNumber: $countNumber)';
  }
}

/// @nodoc
abstract mixin class $LoadCountByNumberCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountByNumberCopyWith(
          LoadCountByNumber value, $Res Function(LoadCountByNumber) _then) =
      _$LoadCountByNumberCopyWithImpl;
  @useResult
  $Res call({String countNumber});
}

/// @nodoc
class _$LoadCountByNumberCopyWithImpl<$Res>
    implements $LoadCountByNumberCopyWith<$Res> {
  _$LoadCountByNumberCopyWithImpl(this._self, this._then);

  final LoadCountByNumber _self;
  final $Res Function(LoadCountByNumber) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countNumber = null,
  }) {
    return _then(LoadCountByNumber(
      null == countNumber
          ? _self.countNumber
          : countNumber // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadCountDetails implements StockCountsEvent {
  const LoadCountDetails(this.id);

  final int id;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountDetailsCopyWith<LoadCountDetails> get copyWith =>
      _$LoadCountDetailsCopyWithImpl<LoadCountDetails>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountDetails &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockCountsEvent.loadDetails(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadCountDetailsCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountDetailsCopyWith(
          LoadCountDetails value, $Res Function(LoadCountDetails) _then) =
      _$LoadCountDetailsCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadCountDetailsCopyWithImpl<$Res>
    implements $LoadCountDetailsCopyWith<$Res> {
  _$LoadCountDetailsCopyWithImpl(this._self, this._then);

  final LoadCountDetails _self;
  final $Res Function(LoadCountDetails) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadCountDetails(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCountsByStore implements StockCountsEvent {
  const LoadCountsByStore(this.storeId);

  final int storeId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountsByStoreCopyWith<LoadCountsByStore> get copyWith =>
      _$LoadCountsByStoreCopyWithImpl<LoadCountsByStore>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountsByStore &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'StockCountsEvent.loadByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $LoadCountsByStoreCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountsByStoreCopyWith(
          LoadCountsByStore value, $Res Function(LoadCountsByStore) _then) =
      _$LoadCountsByStoreCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$LoadCountsByStoreCopyWithImpl<$Res>
    implements $LoadCountsByStoreCopyWith<$Res> {
  _$LoadCountsByStoreCopyWithImpl(this._self, this._then);

  final LoadCountsByStore _self;
  final $Res Function(LoadCountsByStore) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(LoadCountsByStore(
      null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCountsByStatus implements StockCountsEvent {
  const LoadCountsByStatus(this.status);

  final StockCountStatus status;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountsByStatusCopyWith<LoadCountsByStatus> get copyWith =>
      _$LoadCountsByStatusCopyWithImpl<LoadCountsByStatus>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountsByStatus &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'StockCountsEvent.loadByStatus(status: $status)';
  }
}

/// @nodoc
abstract mixin class $LoadCountsByStatusCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountsByStatusCopyWith(
          LoadCountsByStatus value, $Res Function(LoadCountsByStatus) _then) =
      _$LoadCountsByStatusCopyWithImpl;
  @useResult
  $Res call({StockCountStatus status});
}

/// @nodoc
class _$LoadCountsByStatusCopyWithImpl<$Res>
    implements $LoadCountsByStatusCopyWith<$Res> {
  _$LoadCountsByStatusCopyWithImpl(this._self, this._then);

  final LoadCountsByStatus _self;
  final $Res Function(LoadCountsByStatus) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(LoadCountsByStatus(
      null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as StockCountStatus,
    ));
  }
}

/// @nodoc

class LoadCountsByDateRange implements StockCountsEvent {
  const LoadCountsByDateRange({required this.startDate, required this.endDate});

  final DateTime startDate;
  final DateTime endDate;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountsByDateRangeCopyWith<LoadCountsByDateRange> get copyWith =>
      _$LoadCountsByDateRangeCopyWithImpl<LoadCountsByDateRange>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountsByDateRange &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate));
  }

  @override
  int get hashCode => Object.hash(runtimeType, startDate, endDate);

  @override
  String toString() {
    return 'StockCountsEvent.loadByDateRange(startDate: $startDate, endDate: $endDate)';
  }
}

/// @nodoc
abstract mixin class $LoadCountsByDateRangeCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountsByDateRangeCopyWith(LoadCountsByDateRange value,
          $Res Function(LoadCountsByDateRange) _then) =
      _$LoadCountsByDateRangeCopyWithImpl;
  @useResult
  $Res call({DateTime startDate, DateTime endDate});
}

/// @nodoc
class _$LoadCountsByDateRangeCopyWithImpl<$Res>
    implements $LoadCountsByDateRangeCopyWith<$Res> {
  _$LoadCountsByDateRangeCopyWithImpl(this._self, this._then);

  final LoadCountsByDateRange _self;
  final $Res Function(LoadCountsByDateRange) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? startDate = null,
    Object? endDate = null,
  }) {
    return _then(LoadCountsByDateRange(
      startDate: null == startDate
          ? _self.startDate
          : startDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      endDate: null == endDate
          ? _self.endDate
          : endDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
    ));
  }
}

/// @nodoc

class CreateCount implements StockCountsEvent {
  const CreateCount(
      {required this.countNumber,
      required this.storeId,
      required this.countDate,
      required this.isBlindCount,
      required this.freezeStock,
      this.note,
      this.createdBy});

  final String countNumber;
  final int storeId;
  final DateTime countDate;
  final bool isBlindCount;
  final bool freezeStock;
  final String? note;
  final String? createdBy;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateCountCopyWith<CreateCount> get copyWith =>
      _$CreateCountCopyWithImpl<CreateCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateCount &&
            (identical(other.countNumber, countNumber) ||
                other.countNumber == countNumber) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.countDate, countDate) ||
                other.countDate == countDate) &&
            (identical(other.isBlindCount, isBlindCount) ||
                other.isBlindCount == isBlindCount) &&
            (identical(other.freezeStock, freezeStock) ||
                other.freezeStock == freezeStock) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countNumber, storeId, countDate,
      isBlindCount, freezeStock, note, createdBy);

  @override
  String toString() {
    return 'StockCountsEvent.create(countNumber: $countNumber, storeId: $storeId, countDate: $countDate, isBlindCount: $isBlindCount, freezeStock: $freezeStock, note: $note, createdBy: $createdBy)';
  }
}

/// @nodoc
abstract mixin class $CreateCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $CreateCountCopyWith(
          CreateCount value, $Res Function(CreateCount) _then) =
      _$CreateCountCopyWithImpl;
  @useResult
  $Res call(
      {String countNumber,
      int storeId,
      DateTime countDate,
      bool isBlindCount,
      bool freezeStock,
      String? note,
      String? createdBy});
}

/// @nodoc
class _$CreateCountCopyWithImpl<$Res> implements $CreateCountCopyWith<$Res> {
  _$CreateCountCopyWithImpl(this._self, this._then);

  final CreateCount _self;
  final $Res Function(CreateCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countNumber = null,
    Object? storeId = null,
    Object? countDate = null,
    Object? isBlindCount = null,
    Object? freezeStock = null,
    Object? note = freezed,
    Object? createdBy = freezed,
  }) {
    return _then(CreateCount(
      countNumber: null == countNumber
          ? _self.countNumber
          : countNumber // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      countDate: null == countDate
          ? _self.countDate
          : countDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isBlindCount: null == isBlindCount
          ? _self.isBlindCount
          : isBlindCount // ignore: cast_nullable_to_non_nullable
              as bool,
      freezeStock: null == freezeStock
          ? _self.freezeStock
          : freezeStock // ignore: cast_nullable_to_non_nullable
              as bool,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class UpdateCount implements StockCountsEvent {
  const UpdateCount(
      {required this.id,
      required this.countNumber,
      required this.storeId,
      required this.countDate,
      required this.isBlindCount,
      required this.freezeStock,
      this.note});

  final int id;
  final String countNumber;
  final int storeId;
  final DateTime countDate;
  final bool isBlindCount;
  final bool freezeStock;
  final String? note;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCountCopyWith<UpdateCount> get copyWith =>
      _$UpdateCountCopyWithImpl<UpdateCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCount &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.countNumber, countNumber) ||
                other.countNumber == countNumber) &&
            (identical(other.storeId, storeId) || other.storeId == storeId) &&
            (identical(other.countDate, countDate) ||
                other.countDate == countDate) &&
            (identical(other.isBlindCount, isBlindCount) ||
                other.isBlindCount == isBlindCount) &&
            (identical(other.freezeStock, freezeStock) ||
                other.freezeStock == freezeStock) &&
            (identical(other.note, note) || other.note == note));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, countNumber, storeId,
      countDate, isBlindCount, freezeStock, note);

  @override
  String toString() {
    return 'StockCountsEvent.update(id: $id, countNumber: $countNumber, storeId: $storeId, countDate: $countDate, isBlindCount: $isBlindCount, freezeStock: $freezeStock, note: $note)';
  }
}

/// @nodoc
abstract mixin class $UpdateCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $UpdateCountCopyWith(
          UpdateCount value, $Res Function(UpdateCount) _then) =
      _$UpdateCountCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String countNumber,
      int storeId,
      DateTime countDate,
      bool isBlindCount,
      bool freezeStock,
      String? note});
}

/// @nodoc
class _$UpdateCountCopyWithImpl<$Res> implements $UpdateCountCopyWith<$Res> {
  _$UpdateCountCopyWithImpl(this._self, this._then);

  final UpdateCount _self;
  final $Res Function(UpdateCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? countNumber = null,
    Object? storeId = null,
    Object? countDate = null,
    Object? isBlindCount = null,
    Object? freezeStock = null,
    Object? note = freezed,
  }) {
    return _then(UpdateCount(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      countNumber: null == countNumber
          ? _self.countNumber
          : countNumber // ignore: cast_nullable_to_non_nullable
              as String,
      storeId: null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
      countDate: null == countDate
          ? _self.countDate
          : countDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      isBlindCount: null == isBlindCount
          ? _self.isBlindCount
          : isBlindCount // ignore: cast_nullable_to_non_nullable
              as bool,
      freezeStock: null == freezeStock
          ? _self.freezeStock
          : freezeStock // ignore: cast_nullable_to_non_nullable
              as bool,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class DeleteCount implements StockCountsEvent {
  const DeleteCount(this.id);

  final int id;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteCountCopyWith<DeleteCount> get copyWith =>
      _$DeleteCountCopyWithImpl<DeleteCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteCount &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockCountsEvent.delete(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $DeleteCountCopyWith(
          DeleteCount value, $Res Function(DeleteCount) _then) =
      _$DeleteCountCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteCountCopyWithImpl<$Res> implements $DeleteCountCopyWith<$Res> {
  _$DeleteCountCopyWithImpl(this._self, this._then);

  final DeleteCount _self;
  final $Res Function(DeleteCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteCount(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchAllCounts implements StockCountsEvent {
  const WatchAllCounts();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllCounts);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockCountsEvent.watchAll()';
  }
}

/// @nodoc

class WatchCountById implements StockCountsEvent {
  const WatchCountById(this.id);

  final int id;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCountByIdCopyWith<WatchCountById> get copyWith =>
      _$WatchCountByIdCopyWithImpl<WatchCountById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCountById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockCountsEvent.watchById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $WatchCountByIdCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $WatchCountByIdCopyWith(
          WatchCountById value, $Res Function(WatchCountById) _then) =
      _$WatchCountByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$WatchCountByIdCopyWithImpl<$Res>
    implements $WatchCountByIdCopyWith<$Res> {
  _$WatchCountByIdCopyWithImpl(this._self, this._then);

  final WatchCountById _self;
  final $Res Function(WatchCountById) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(WatchCountById(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchCountsByStore implements StockCountsEvent {
  const WatchCountsByStore(this.storeId);

  final int storeId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCountsByStoreCopyWith<WatchCountsByStore> get copyWith =>
      _$WatchCountsByStoreCopyWithImpl<WatchCountsByStore>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCountsByStore &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'StockCountsEvent.watchByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $WatchCountsByStoreCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $WatchCountsByStoreCopyWith(
          WatchCountsByStore value, $Res Function(WatchCountsByStore) _then) =
      _$WatchCountsByStoreCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$WatchCountsByStoreCopyWithImpl<$Res>
    implements $WatchCountsByStoreCopyWith<$Res> {
  _$WatchCountsByStoreCopyWithImpl(this._self, this._then);

  final WatchCountsByStore _self;
  final $Res Function(WatchCountsByStore) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(WatchCountsByStore(
      null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingCounts implements StockCountsEvent {
  const StopWatchingCounts();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StopWatchingCounts);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockCountsEvent.stopWatching()';
  }
}

/// @nodoc

class LoadCountItems implements StockCountsEvent {
  const LoadCountItems(this.countId);

  final int countId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountItemsCopyWith<LoadCountItems> get copyWith =>
      _$LoadCountItemsCopyWithImpl<LoadCountItems>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountItems &&
            (identical(other.countId, countId) || other.countId == countId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId);

  @override
  String toString() {
    return 'StockCountsEvent.loadItems(countId: $countId)';
  }
}

/// @nodoc
abstract mixin class $LoadCountItemsCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountItemsCopyWith(
          LoadCountItems value, $Res Function(LoadCountItems) _then) =
      _$LoadCountItemsCopyWithImpl;
  @useResult
  $Res call({int countId});
}

/// @nodoc
class _$LoadCountItemsCopyWithImpl<$Res>
    implements $LoadCountItemsCopyWith<$Res> {
  _$LoadCountItemsCopyWithImpl(this._self, this._then);

  final LoadCountItems _self;
  final $Res Function(LoadCountItems) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
  }) {
    return _then(LoadCountItems(
      null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchCountItems implements StockCountsEvent {
  const WatchCountItems(this.countId);

  final int countId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchCountItemsCopyWith<WatchCountItems> get copyWith =>
      _$WatchCountItemsCopyWithImpl<WatchCountItems>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchCountItems &&
            (identical(other.countId, countId) || other.countId == countId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId);

  @override
  String toString() {
    return 'StockCountsEvent.watchItems(countId: $countId)';
  }
}

/// @nodoc
abstract mixin class $WatchCountItemsCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $WatchCountItemsCopyWith(
          WatchCountItems value, $Res Function(WatchCountItems) _then) =
      _$WatchCountItemsCopyWithImpl;
  @useResult
  $Res call({int countId});
}

/// @nodoc
class _$WatchCountItemsCopyWithImpl<$Res>
    implements $WatchCountItemsCopyWith<$Res> {
  _$WatchCountItemsCopyWithImpl(this._self, this._then);

  final WatchCountItems _self;
  final $Res Function(WatchCountItems) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
  }) {
    return _then(WatchCountItems(
      null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class AddCountItem implements StockCountsEvent {
  const AddCountItem(
      {required this.countId,
      required this.productId,
      this.productUnitId,
      required this.unitName,
      required this.conversionFactor,
      required this.systemQuantity,
      this.countedEnteredQuantity,
      this.countedQuantity,
      this.difference,
      this.unitCost = 0.0,
      this.note});

  final int countId;
  final int productId;
  final int? productUnitId;
  final String unitName;
  final double conversionFactor;
  final double systemQuantity;
  final double? countedEnteredQuantity;
  final double? countedQuantity;
  final double? difference;
  @JsonKey()
  final double unitCost;
  final String? note;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddCountItemCopyWith<AddCountItem> get copyWith =>
      _$AddCountItemCopyWithImpl<AddCountItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddCountItem &&
            (identical(other.countId, countId) || other.countId == countId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.systemQuantity, systemQuantity) ||
                other.systemQuantity == systemQuantity) &&
            (identical(other.countedEnteredQuantity, countedEnteredQuantity) ||
                other.countedEnteredQuantity == countedEnteredQuantity) &&
            (identical(other.countedQuantity, countedQuantity) ||
                other.countedQuantity == countedQuantity) &&
            (identical(other.difference, difference) ||
                other.difference == difference) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.note, note) || other.note == note));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      countId,
      productId,
      productUnitId,
      unitName,
      conversionFactor,
      systemQuantity,
      countedEnteredQuantity,
      countedQuantity,
      difference,
      unitCost,
      note);

  @override
  String toString() {
    return 'StockCountsEvent.addItem(countId: $countId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, conversionFactor: $conversionFactor, systemQuantity: $systemQuantity, countedEnteredQuantity: $countedEnteredQuantity, countedQuantity: $countedQuantity, difference: $difference, unitCost: $unitCost, note: $note)';
  }
}

/// @nodoc
abstract mixin class $AddCountItemCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $AddCountItemCopyWith(
          AddCountItem value, $Res Function(AddCountItem) _then) =
      _$AddCountItemCopyWithImpl;
  @useResult
  $Res call(
      {int countId,
      int productId,
      int? productUnitId,
      String unitName,
      double conversionFactor,
      double systemQuantity,
      double? countedEnteredQuantity,
      double? countedQuantity,
      double? difference,
      double unitCost,
      String? note});
}

/// @nodoc
class _$AddCountItemCopyWithImpl<$Res> implements $AddCountItemCopyWith<$Res> {
  _$AddCountItemCopyWithImpl(this._self, this._then);

  final AddCountItem _self;
  final $Res Function(AddCountItem) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? unitName = null,
    Object? conversionFactor = null,
    Object? systemQuantity = null,
    Object? countedEnteredQuantity = freezed,
    Object? countedQuantity = freezed,
    Object? difference = freezed,
    Object? unitCost = null,
    Object? note = freezed,
  }) {
    return _then(AddCountItem(
      countId: null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      systemQuantity: null == systemQuantity
          ? _self.systemQuantity
          : systemQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      countedEnteredQuantity: freezed == countedEnteredQuantity
          ? _self.countedEnteredQuantity
          : countedEnteredQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      countedQuantity: freezed == countedQuantity
          ? _self.countedQuantity
          : countedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      difference: freezed == difference
          ? _self.difference
          : difference // ignore: cast_nullable_to_non_nullable
              as double?,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class UpdateCountItem implements StockCountsEvent {
  const UpdateCountItem(
      {required this.id,
      this.productUnitId,
      required this.unitName,
      required this.conversionFactor,
      required this.systemQuantity,
      this.countedEnteredQuantity,
      this.countedQuantity,
      this.difference,
      required this.unitCost,
      this.note,
      this.countedAt,
      this.countedBy});

  final int id;
  final int? productUnitId;
  final String unitName;
  final double conversionFactor;
  final double systemQuantity;
  final double? countedEnteredQuantity;
  final double? countedQuantity;
  final double? difference;
  final double unitCost;
  final String? note;
  final DateTime? countedAt;
  final String? countedBy;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateCountItemCopyWith<UpdateCountItem> get copyWith =>
      _$UpdateCountItemCopyWithImpl<UpdateCountItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateCountItem &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.systemQuantity, systemQuantity) ||
                other.systemQuantity == systemQuantity) &&
            (identical(other.countedEnteredQuantity, countedEnteredQuantity) ||
                other.countedEnteredQuantity == countedEnteredQuantity) &&
            (identical(other.countedQuantity, countedQuantity) ||
                other.countedQuantity == countedQuantity) &&
            (identical(other.difference, difference) ||
                other.difference == difference) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.countedAt, countedAt) ||
                other.countedAt == countedAt) &&
            (identical(other.countedBy, countedBy) ||
                other.countedBy == countedBy));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      productUnitId,
      unitName,
      conversionFactor,
      systemQuantity,
      countedEnteredQuantity,
      countedQuantity,
      difference,
      unitCost,
      note,
      countedAt,
      countedBy);

  @override
  String toString() {
    return 'StockCountsEvent.updateItem(id: $id, productUnitId: $productUnitId, unitName: $unitName, conversionFactor: $conversionFactor, systemQuantity: $systemQuantity, countedEnteredQuantity: $countedEnteredQuantity, countedQuantity: $countedQuantity, difference: $difference, unitCost: $unitCost, note: $note, countedAt: $countedAt, countedBy: $countedBy)';
  }
}

/// @nodoc
abstract mixin class $UpdateCountItemCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $UpdateCountItemCopyWith(
          UpdateCountItem value, $Res Function(UpdateCountItem) _then) =
      _$UpdateCountItemCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      int? productUnitId,
      String unitName,
      double conversionFactor,
      double systemQuantity,
      double? countedEnteredQuantity,
      double? countedQuantity,
      double? difference,
      double unitCost,
      String? note,
      DateTime? countedAt,
      String? countedBy});
}

/// @nodoc
class _$UpdateCountItemCopyWithImpl<$Res>
    implements $UpdateCountItemCopyWith<$Res> {
  _$UpdateCountItemCopyWithImpl(this._self, this._then);

  final UpdateCountItem _self;
  final $Res Function(UpdateCountItem) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? productUnitId = freezed,
    Object? unitName = null,
    Object? conversionFactor = null,
    Object? systemQuantity = null,
    Object? countedEnteredQuantity = freezed,
    Object? countedQuantity = freezed,
    Object? difference = freezed,
    Object? unitCost = null,
    Object? note = freezed,
    Object? countedAt = freezed,
    Object? countedBy = freezed,
  }) {
    return _then(UpdateCountItem(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      systemQuantity: null == systemQuantity
          ? _self.systemQuantity
          : systemQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      countedEnteredQuantity: freezed == countedEnteredQuantity
          ? _self.countedEnteredQuantity
          : countedEnteredQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      countedQuantity: freezed == countedQuantity
          ? _self.countedQuantity
          : countedQuantity // ignore: cast_nullable_to_non_nullable
              as double?,
      difference: freezed == difference
          ? _self.difference
          : difference // ignore: cast_nullable_to_non_nullable
              as double?,
      unitCost: null == unitCost
          ? _self.unitCost
          : unitCost // ignore: cast_nullable_to_non_nullable
              as double,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      countedAt: freezed == countedAt
          ? _self.countedAt
          : countedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      countedBy: freezed == countedBy
          ? _self.countedBy
          : countedBy // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class DeleteCountItem implements StockCountsEvent {
  const DeleteCountItem(this.id);

  final int id;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteCountItemCopyWith<DeleteCountItem> get copyWith =>
      _$DeleteCountItemCopyWithImpl<DeleteCountItem>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteCountItem &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockCountsEvent.deleteItem(id: $id)';
  }
}

/// @nodoc
abstract mixin class $DeleteCountItemCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $DeleteCountItemCopyWith(
          DeleteCountItem value, $Res Function(DeleteCountItem) _then) =
      _$DeleteCountItemCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$DeleteCountItemCopyWithImpl<$Res>
    implements $DeleteCountItemCopyWith<$Res> {
  _$DeleteCountItemCopyWithImpl(this._self, this._then);

  final DeleteCountItem _self;
  final $Res Function(DeleteCountItem) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(DeleteCountItem(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeleteAllCountItems implements StockCountsEvent {
  const DeleteAllCountItems(this.countId);

  final int countId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteAllCountItemsCopyWith<DeleteAllCountItems> get copyWith =>
      _$DeleteAllCountItemsCopyWithImpl<DeleteAllCountItems>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteAllCountItems &&
            (identical(other.countId, countId) || other.countId == countId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId);

  @override
  String toString() {
    return 'StockCountsEvent.deleteAllItems(countId: $countId)';
  }
}

/// @nodoc
abstract mixin class $DeleteAllCountItemsCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $DeleteAllCountItemsCopyWith(
          DeleteAllCountItems value, $Res Function(DeleteAllCountItems) _then) =
      _$DeleteAllCountItemsCopyWithImpl;
  @useResult
  $Res call({int countId});
}

/// @nodoc
class _$DeleteAllCountItemsCopyWithImpl<$Res>
    implements $DeleteAllCountItemsCopyWith<$Res> {
  _$DeleteAllCountItemsCopyWithImpl(this._self, this._then);

  final DeleteAllCountItems _self;
  final $Res Function(DeleteAllCountItems) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
  }) {
    return _then(DeleteAllCountItems(
      null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadCountItemById implements StockCountsEvent {
  const LoadCountItemById(this.id);

  final int id;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountItemByIdCopyWith<LoadCountItemById> get copyWith =>
      _$LoadCountItemByIdCopyWithImpl<LoadCountItemById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountItemById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockCountsEvent.loadItemById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadCountItemByIdCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountItemByIdCopyWith(
          LoadCountItemById value, $Res Function(LoadCountItemById) _then) =
      _$LoadCountItemByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadCountItemByIdCopyWithImpl<$Res>
    implements $LoadCountItemByIdCopyWith<$Res> {
  _$LoadCountItemByIdCopyWithImpl(this._self, this._then);

  final LoadCountItemById _self;
  final $Res Function(LoadCountItemById) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadCountItemById(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StartCount implements StockCountsEvent {
  const StartCount({required this.countId, required this.countedBy});

  final int countId;
  final String countedBy;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StartCountCopyWith<StartCount> get copyWith =>
      _$StartCountCopyWithImpl<StartCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StartCount &&
            (identical(other.countId, countId) || other.countId == countId) &&
            (identical(other.countedBy, countedBy) ||
                other.countedBy == countedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId, countedBy);

  @override
  String toString() {
    return 'StockCountsEvent.start(countId: $countId, countedBy: $countedBy)';
  }
}

/// @nodoc
abstract mixin class $StartCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $StartCountCopyWith(
          StartCount value, $Res Function(StartCount) _then) =
      _$StartCountCopyWithImpl;
  @useResult
  $Res call({int countId, String countedBy});
}

/// @nodoc
class _$StartCountCopyWithImpl<$Res> implements $StartCountCopyWith<$Res> {
  _$StartCountCopyWithImpl(this._self, this._then);

  final StartCount _self;
  final $Res Function(StartCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
    Object? countedBy = null,
  }) {
    return _then(StartCount(
      countId: null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
      countedBy: null == countedBy
          ? _self.countedBy
          : countedBy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CompleteCount implements StockCountsEvent {
  const CompleteCount(this.countId);

  final int countId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CompleteCountCopyWith<CompleteCount> get copyWith =>
      _$CompleteCountCopyWithImpl<CompleteCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CompleteCount &&
            (identical(other.countId, countId) || other.countId == countId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId);

  @override
  String toString() {
    return 'StockCountsEvent.complete(countId: $countId)';
  }
}

/// @nodoc
abstract mixin class $CompleteCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $CompleteCountCopyWith(
          CompleteCount value, $Res Function(CompleteCount) _then) =
      _$CompleteCountCopyWithImpl;
  @useResult
  $Res call({int countId});
}

/// @nodoc
class _$CompleteCountCopyWithImpl<$Res>
    implements $CompleteCountCopyWith<$Res> {
  _$CompleteCountCopyWithImpl(this._self, this._then);

  final CompleteCount _self;
  final $Res Function(CompleteCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
  }) {
    return _then(CompleteCount(
      null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ApproveCount implements StockCountsEvent {
  const ApproveCount({required this.countId, required this.approvedBy});

  final int countId;
  final String approvedBy;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApproveCountCopyWith<ApproveCount> get copyWith =>
      _$ApproveCountCopyWithImpl<ApproveCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApproveCount &&
            (identical(other.countId, countId) || other.countId == countId) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId, approvedBy);

  @override
  String toString() {
    return 'StockCountsEvent.approve(countId: $countId, approvedBy: $approvedBy)';
  }
}

/// @nodoc
abstract mixin class $ApproveCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $ApproveCountCopyWith(
          ApproveCount value, $Res Function(ApproveCount) _then) =
      _$ApproveCountCopyWithImpl;
  @useResult
  $Res call({int countId, String approvedBy});
}

/// @nodoc
class _$ApproveCountCopyWithImpl<$Res> implements $ApproveCountCopyWith<$Res> {
  _$ApproveCountCopyWithImpl(this._self, this._then);

  final ApproveCount _self;
  final $Res Function(ApproveCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
    Object? approvedBy = null,
  }) {
    return _then(ApproveCount(
      countId: null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
      approvedBy: null == approvedBy
          ? _self.approvedBy
          : approvedBy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class CancelCount implements StockCountsEvent {
  const CancelCount(this.countId);

  final int countId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelCountCopyWith<CancelCount> get copyWith =>
      _$CancelCountCopyWithImpl<CancelCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelCount &&
            (identical(other.countId, countId) || other.countId == countId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId);

  @override
  String toString() {
    return 'StockCountsEvent.cancel(countId: $countId)';
  }
}

/// @nodoc
abstract mixin class $CancelCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $CancelCountCopyWith(
          CancelCount value, $Res Function(CancelCount) _then) =
      _$CancelCountCopyWithImpl;
  @useResult
  $Res call({int countId});
}

/// @nodoc
class _$CancelCountCopyWithImpl<$Res> implements $CancelCountCopyWith<$Res> {
  _$CancelCountCopyWithImpl(this._self, this._then);

  final CancelCount _self;
  final $Res Function(CancelCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
  }) {
    return _then(CancelCount(
      null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ApplyCount implements StockCountsEvent {
  const ApplyCount({required this.countId, required this.appliedBy});

  final int countId;
  final String appliedBy;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApplyCountCopyWith<ApplyCount> get copyWith =>
      _$ApplyCountCopyWithImpl<ApplyCount>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApplyCount &&
            (identical(other.countId, countId) || other.countId == countId) &&
            (identical(other.appliedBy, appliedBy) ||
                other.appliedBy == appliedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId, appliedBy);

  @override
  String toString() {
    return 'StockCountsEvent.apply(countId: $countId, appliedBy: $appliedBy)';
  }
}

/// @nodoc
abstract mixin class $ApplyCountCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $ApplyCountCopyWith(
          ApplyCount value, $Res Function(ApplyCount) _then) =
      _$ApplyCountCopyWithImpl;
  @useResult
  $Res call({int countId, String appliedBy});
}

/// @nodoc
class _$ApplyCountCopyWithImpl<$Res> implements $ApplyCountCopyWith<$Res> {
  _$ApplyCountCopyWithImpl(this._self, this._then);

  final ApplyCount _self;
  final $Res Function(ApplyCount) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
    Object? appliedBy = null,
  }) {
    return _then(ApplyCount(
      countId: null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
      appliedBy: null == appliedBy
          ? _self.appliedBy
          : appliedBy // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadCountStatistics implements StockCountsEvent {
  const LoadCountStatistics(this.countId);

  final int countId;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadCountStatisticsCopyWith<LoadCountStatistics> get copyWith =>
      _$LoadCountStatisticsCopyWithImpl<LoadCountStatistics>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadCountStatistics &&
            (identical(other.countId, countId) || other.countId == countId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, countId);

  @override
  String toString() {
    return 'StockCountsEvent.loadStatistics(countId: $countId)';
  }
}

/// @nodoc
abstract mixin class $LoadCountStatisticsCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $LoadCountStatisticsCopyWith(
          LoadCountStatistics value, $Res Function(LoadCountStatistics) _then) =
      _$LoadCountStatisticsCopyWithImpl;
  @useResult
  $Res call({int countId});
}

/// @nodoc
class _$LoadCountStatisticsCopyWithImpl<$Res>
    implements $LoadCountStatisticsCopyWith<$Res> {
  _$LoadCountStatisticsCopyWithImpl(this._self, this._then);

  final LoadCountStatistics _self;
  final $Res Function(LoadCountStatistics) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? countId = null,
  }) {
    return _then(LoadCountStatistics(
      null == countId
          ? _self.countId
          : countId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CountsUpdated implements StockCountsEvent {
  const CountsUpdated(final List<StockCount> counts) : _counts = counts;

  final List<StockCount> _counts;
  List<StockCount> get counts {
    if (_counts is EqualUnmodifiableListView) return _counts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_counts);
  }

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountsUpdatedCopyWith<CountsUpdated> get copyWith =>
      _$CountsUpdatedCopyWithImpl<CountsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountsUpdated &&
            const DeepCollectionEquality().equals(other._counts, _counts));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_counts));

  @override
  String toString() {
    return 'StockCountsEvent.countsUpdated(counts: $counts)';
  }
}

/// @nodoc
abstract mixin class $CountsUpdatedCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $CountsUpdatedCopyWith(
          CountsUpdated value, $Res Function(CountsUpdated) _then) =
      _$CountsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<StockCount> counts});
}

/// @nodoc
class _$CountsUpdatedCopyWithImpl<$Res>
    implements $CountsUpdatedCopyWith<$Res> {
  _$CountsUpdatedCopyWithImpl(this._self, this._then);

  final CountsUpdated _self;
  final $Res Function(CountsUpdated) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? counts = null,
  }) {
    return _then(CountsUpdated(
      null == counts
          ? _self._counts
          : counts // ignore: cast_nullable_to_non_nullable
              as List<StockCount>,
    ));
  }
}

/// @nodoc

class CountUpdated implements StockCountsEvent {
  const CountUpdated(this.count);

  final StockCount? count;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountUpdatedCopyWith<CountUpdated> get copyWith =>
      _$CountUpdatedCopyWithImpl<CountUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountUpdated &&
            (identical(other.count, count) || other.count == count));
  }

  @override
  int get hashCode => Object.hash(runtimeType, count);

  @override
  String toString() {
    return 'StockCountsEvent.countUpdated(count: $count)';
  }
}

/// @nodoc
abstract mixin class $CountUpdatedCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $CountUpdatedCopyWith(
          CountUpdated value, $Res Function(CountUpdated) _then) =
      _$CountUpdatedCopyWithImpl;
  @useResult
  $Res call({StockCount? count});

  $StockCountCopyWith<$Res>? get count;
}

/// @nodoc
class _$CountUpdatedCopyWithImpl<$Res> implements $CountUpdatedCopyWith<$Res> {
  _$CountUpdatedCopyWithImpl(this._self, this._then);

  final CountUpdated _self;
  final $Res Function(CountUpdated) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? count = freezed,
  }) {
    return _then(CountUpdated(
      freezed == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as StockCount?,
    ));
  }

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $StockCountCopyWith<$Res>? get count {
    if (_self.count == null) {
      return null;
    }

    return $StockCountCopyWith<$Res>(_self.count!, (value) {
      return _then(_self.copyWith(count: value));
    });
  }
}

/// @nodoc

class CountItemsUpdated implements StockCountsEvent {
  const CountItemsUpdated(final List<StockCountItem> items) : _items = items;

  final List<StockCountItem> _items;
  List<StockCountItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountItemsUpdatedCopyWith<CountItemsUpdated> get copyWith =>
      _$CountItemsUpdatedCopyWithImpl<CountItemsUpdated>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountItemsUpdated &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'StockCountsEvent.itemsUpdated(items: $items)';
  }
}

/// @nodoc
abstract mixin class $CountItemsUpdatedCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $CountItemsUpdatedCopyWith(
          CountItemsUpdated value, $Res Function(CountItemsUpdated) _then) =
      _$CountItemsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<StockCountItem> items});
}

/// @nodoc
class _$CountItemsUpdatedCopyWithImpl<$Res>
    implements $CountItemsUpdatedCopyWith<$Res> {
  _$CountItemsUpdatedCopyWithImpl(this._self, this._then);

  final CountItemsUpdated _self;
  final $Res Function(CountItemsUpdated) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(CountItemsUpdated(
      null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockCountItem>,
    ));
  }
}

/// @nodoc

class CountStreamError implements StockCountsEvent {
  const CountStreamError(this.message);

  final String message;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountStreamErrorCopyWith<CountStreamError> get copyWith =>
      _$CountStreamErrorCopyWithImpl<CountStreamError>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountStreamError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'StockCountsEvent.streamError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $CountStreamErrorCopyWith<$Res>
    implements $StockCountsEventCopyWith<$Res> {
  factory $CountStreamErrorCopyWith(
          CountStreamError value, $Res Function(CountStreamError) _then) =
      _$CountStreamErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$CountStreamErrorCopyWithImpl<$Res>
    implements $CountStreamErrorCopyWith<$Res> {
  _$CountStreamErrorCopyWithImpl(this._self, this._then);

  final CountStreamError _self;
  final $Res Function(CountStreamError) _then;

  /// Create a copy of StockCountsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(CountStreamError(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
