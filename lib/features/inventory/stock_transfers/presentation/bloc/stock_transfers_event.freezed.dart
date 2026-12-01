// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stock_transfers_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StockTransfersEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is StockTransfersEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockTransfersEvent()';
  }
}

/// @nodoc
class $StockTransfersEventCopyWith<$Res> {
  $StockTransfersEventCopyWith(
      StockTransfersEvent _, $Res Function(StockTransfersEvent) __);
}

/// Adds pattern-matching-related methods to [StockTransfersEvent].
extension StockTransfersEventPatterns on StockTransfersEvent {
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
    TResult Function(LoadAllTransfersEvent value)? loadAll,
    TResult Function(LoadTransferByIdEvent value)? loadById,
    TResult Function(LoadTransferByNumberEvent value)? loadByNumber,
    TResult Function(LoadTransferItemsEvent value)? loadItems,
    TResult Function(LoadTransfersByStatusEvent value)? loadByStatus,
    TResult Function(LoadTransfersByStoreEvent value)? loadByStore,
    TResult Function(CreateTransferEvent value)? create,
    TResult Function(AddTransferItemEvent value)? addItem,
    TResult Function(UpdateTransferItemEvent value)? updateItem,
    TResult Function(RemoveTransferItemEvent value)? removeItem,
    TResult Function(DeleteDraftTransferEvent value)? deleteDraft,
    TResult Function(ApproveTransferEvent value)? approve,
    TResult Function(ShipTransferEvent value)? ship,
    TResult Function(ReceiveTransferItemEvent value)? receiveItem,
    TResult Function(CancelTransferEvent value)? cancel,
    TResult Function(WatchAllTransfersEvent value)? watchAll,
    TResult Function(WatchTransfersByStatusEvent value)? watchByStatus,
    TResult Function(WatchTransferItemsEvent value)? watchItems,
    TResult Function(StopWatchingTransfersEvent value)? stopWatching,
    TResult Function(CountTransfersEvent value)? countAll,
    TResult Function(CountTransfersByStatusEvent value)? countByStatus,
    TResult Function(TransfersUpdatedEvent value)? transfersUpdated,
    TResult Function(TransferItemsUpdatedEvent value)? itemsUpdated,
    TResult Function(TransferStreamErrorEvent value)? streamError,
    TResult Function(ClearTransferMessagesEvent value)? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllTransfersEvent() when loadAll != null:
        return loadAll(_that);
      case LoadTransferByIdEvent() when loadById != null:
        return loadById(_that);
      case LoadTransferByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadTransferItemsEvent() when loadItems != null:
        return loadItems(_that);
      case LoadTransfersByStatusEvent() when loadByStatus != null:
        return loadByStatus(_that);
      case LoadTransfersByStoreEvent() when loadByStore != null:
        return loadByStore(_that);
      case CreateTransferEvent() when create != null:
        return create(_that);
      case AddTransferItemEvent() when addItem != null:
        return addItem(_that);
      case UpdateTransferItemEvent() when updateItem != null:
        return updateItem(_that);
      case RemoveTransferItemEvent() when removeItem != null:
        return removeItem(_that);
      case DeleteDraftTransferEvent() when deleteDraft != null:
        return deleteDraft(_that);
      case ApproveTransferEvent() when approve != null:
        return approve(_that);
      case ShipTransferEvent() when ship != null:
        return ship(_that);
      case ReceiveTransferItemEvent() when receiveItem != null:
        return receiveItem(_that);
      case CancelTransferEvent() when cancel != null:
        return cancel(_that);
      case WatchAllTransfersEvent() when watchAll != null:
        return watchAll(_that);
      case WatchTransfersByStatusEvent() when watchByStatus != null:
        return watchByStatus(_that);
      case WatchTransferItemsEvent() when watchItems != null:
        return watchItems(_that);
      case StopWatchingTransfersEvent() when stopWatching != null:
        return stopWatching(_that);
      case CountTransfersEvent() when countAll != null:
        return countAll(_that);
      case CountTransfersByStatusEvent() when countByStatus != null:
        return countByStatus(_that);
      case TransfersUpdatedEvent() when transfersUpdated != null:
        return transfersUpdated(_that);
      case TransferItemsUpdatedEvent() when itemsUpdated != null:
        return itemsUpdated(_that);
      case TransferStreamErrorEvent() when streamError != null:
        return streamError(_that);
      case ClearTransferMessagesEvent() when clearMessages != null:
        return clearMessages(_that);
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
    required TResult Function(LoadAllTransfersEvent value) loadAll,
    required TResult Function(LoadTransferByIdEvent value) loadById,
    required TResult Function(LoadTransferByNumberEvent value) loadByNumber,
    required TResult Function(LoadTransferItemsEvent value) loadItems,
    required TResult Function(LoadTransfersByStatusEvent value) loadByStatus,
    required TResult Function(LoadTransfersByStoreEvent value) loadByStore,
    required TResult Function(CreateTransferEvent value) create,
    required TResult Function(AddTransferItemEvent value) addItem,
    required TResult Function(UpdateTransferItemEvent value) updateItem,
    required TResult Function(RemoveTransferItemEvent value) removeItem,
    required TResult Function(DeleteDraftTransferEvent value) deleteDraft,
    required TResult Function(ApproveTransferEvent value) approve,
    required TResult Function(ShipTransferEvent value) ship,
    required TResult Function(ReceiveTransferItemEvent value) receiveItem,
    required TResult Function(CancelTransferEvent value) cancel,
    required TResult Function(WatchAllTransfersEvent value) watchAll,
    required TResult Function(WatchTransfersByStatusEvent value) watchByStatus,
    required TResult Function(WatchTransferItemsEvent value) watchItems,
    required TResult Function(StopWatchingTransfersEvent value) stopWatching,
    required TResult Function(CountTransfersEvent value) countAll,
    required TResult Function(CountTransfersByStatusEvent value) countByStatus,
    required TResult Function(TransfersUpdatedEvent value) transfersUpdated,
    required TResult Function(TransferItemsUpdatedEvent value) itemsUpdated,
    required TResult Function(TransferStreamErrorEvent value) streamError,
    required TResult Function(ClearTransferMessagesEvent value) clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllTransfersEvent():
        return loadAll(_that);
      case LoadTransferByIdEvent():
        return loadById(_that);
      case LoadTransferByNumberEvent():
        return loadByNumber(_that);
      case LoadTransferItemsEvent():
        return loadItems(_that);
      case LoadTransfersByStatusEvent():
        return loadByStatus(_that);
      case LoadTransfersByStoreEvent():
        return loadByStore(_that);
      case CreateTransferEvent():
        return create(_that);
      case AddTransferItemEvent():
        return addItem(_that);
      case UpdateTransferItemEvent():
        return updateItem(_that);
      case RemoveTransferItemEvent():
        return removeItem(_that);
      case DeleteDraftTransferEvent():
        return deleteDraft(_that);
      case ApproveTransferEvent():
        return approve(_that);
      case ShipTransferEvent():
        return ship(_that);
      case ReceiveTransferItemEvent():
        return receiveItem(_that);
      case CancelTransferEvent():
        return cancel(_that);
      case WatchAllTransfersEvent():
        return watchAll(_that);
      case WatchTransfersByStatusEvent():
        return watchByStatus(_that);
      case WatchTransferItemsEvent():
        return watchItems(_that);
      case StopWatchingTransfersEvent():
        return stopWatching(_that);
      case CountTransfersEvent():
        return countAll(_that);
      case CountTransfersByStatusEvent():
        return countByStatus(_that);
      case TransfersUpdatedEvent():
        return transfersUpdated(_that);
      case TransferItemsUpdatedEvent():
        return itemsUpdated(_that);
      case TransferStreamErrorEvent():
        return streamError(_that);
      case ClearTransferMessagesEvent():
        return clearMessages(_that);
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
    TResult? Function(LoadAllTransfersEvent value)? loadAll,
    TResult? Function(LoadTransferByIdEvent value)? loadById,
    TResult? Function(LoadTransferByNumberEvent value)? loadByNumber,
    TResult? Function(LoadTransferItemsEvent value)? loadItems,
    TResult? Function(LoadTransfersByStatusEvent value)? loadByStatus,
    TResult? Function(LoadTransfersByStoreEvent value)? loadByStore,
    TResult? Function(CreateTransferEvent value)? create,
    TResult? Function(AddTransferItemEvent value)? addItem,
    TResult? Function(UpdateTransferItemEvent value)? updateItem,
    TResult? Function(RemoveTransferItemEvent value)? removeItem,
    TResult? Function(DeleteDraftTransferEvent value)? deleteDraft,
    TResult? Function(ApproveTransferEvent value)? approve,
    TResult? Function(ShipTransferEvent value)? ship,
    TResult? Function(ReceiveTransferItemEvent value)? receiveItem,
    TResult? Function(CancelTransferEvent value)? cancel,
    TResult? Function(WatchAllTransfersEvent value)? watchAll,
    TResult? Function(WatchTransfersByStatusEvent value)? watchByStatus,
    TResult? Function(WatchTransferItemsEvent value)? watchItems,
    TResult? Function(StopWatchingTransfersEvent value)? stopWatching,
    TResult? Function(CountTransfersEvent value)? countAll,
    TResult? Function(CountTransfersByStatusEvent value)? countByStatus,
    TResult? Function(TransfersUpdatedEvent value)? transfersUpdated,
    TResult? Function(TransferItemsUpdatedEvent value)? itemsUpdated,
    TResult? Function(TransferStreamErrorEvent value)? streamError,
    TResult? Function(ClearTransferMessagesEvent value)? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllTransfersEvent() when loadAll != null:
        return loadAll(_that);
      case LoadTransferByIdEvent() when loadById != null:
        return loadById(_that);
      case LoadTransferByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that);
      case LoadTransferItemsEvent() when loadItems != null:
        return loadItems(_that);
      case LoadTransfersByStatusEvent() when loadByStatus != null:
        return loadByStatus(_that);
      case LoadTransfersByStoreEvent() when loadByStore != null:
        return loadByStore(_that);
      case CreateTransferEvent() when create != null:
        return create(_that);
      case AddTransferItemEvent() when addItem != null:
        return addItem(_that);
      case UpdateTransferItemEvent() when updateItem != null:
        return updateItem(_that);
      case RemoveTransferItemEvent() when removeItem != null:
        return removeItem(_that);
      case DeleteDraftTransferEvent() when deleteDraft != null:
        return deleteDraft(_that);
      case ApproveTransferEvent() when approve != null:
        return approve(_that);
      case ShipTransferEvent() when ship != null:
        return ship(_that);
      case ReceiveTransferItemEvent() when receiveItem != null:
        return receiveItem(_that);
      case CancelTransferEvent() when cancel != null:
        return cancel(_that);
      case WatchAllTransfersEvent() when watchAll != null:
        return watchAll(_that);
      case WatchTransfersByStatusEvent() when watchByStatus != null:
        return watchByStatus(_that);
      case WatchTransferItemsEvent() when watchItems != null:
        return watchItems(_that);
      case StopWatchingTransfersEvent() when stopWatching != null:
        return stopWatching(_that);
      case CountTransfersEvent() when countAll != null:
        return countAll(_that);
      case CountTransfersByStatusEvent() when countByStatus != null:
        return countByStatus(_that);
      case TransfersUpdatedEvent() when transfersUpdated != null:
        return transfersUpdated(_that);
      case TransferItemsUpdatedEvent() when itemsUpdated != null:
        return itemsUpdated(_that);
      case TransferStreamErrorEvent() when streamError != null:
        return streamError(_that);
      case ClearTransferMessagesEvent() when clearMessages != null:
        return clearMessages(_that);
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
    TResult Function(String number)? loadByNumber,
    TResult Function(int transferId)? loadItems,
    TResult Function(String status)? loadByStatus,
    TResult Function(int storeId)? loadByStore,
    TResult Function(
            String transferNumber,
            int fromStoreId,
            int toStoreId,
            DateTime transferDate,
            DateTime? expectedArrivalDate,
            String? note,
            int? createdBy)?
        create,
    TResult Function(
            int transferId,
            int productId,
            int? productUnitId,
            String unitName,
            double enteredQuantity,
            double conversionFactor,
            double unitCost,
            String? note)?
        addItem,
    TResult Function(
            int itemId, double enteredQuantity, double unitCost, String? note)?
        updateItem,
    TResult Function(int itemId)? removeItem,
    TResult Function(int transferId)? deleteDraft,
    TResult Function(int transferId, int? approvedBy)? approve,
    TResult Function(int transferId, int? shippedBy, DateTime? shippedAt)? ship,
    TResult Function(int itemId, double receivedEnteredQuantity,
            int? receivedBy, DateTime? receivedAt, String? note)?
        receiveItem,
    TResult Function(int transferId)? cancel,
    TResult Function()? watchAll,
    TResult Function(String status)? watchByStatus,
    TResult Function(int transferId)? watchItems,
    TResult Function()? stopWatching,
    TResult Function()? countAll,
    TResult Function(String status)? countByStatus,
    TResult Function(List<StockTransfer> transfers)? transfersUpdated,
    TResult Function(List<StockTransferItem> items)? itemsUpdated,
    TResult Function(String message)? streamError,
    TResult Function()? clearMessages,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllTransfersEvent() when loadAll != null:
        return loadAll();
      case LoadTransferByIdEvent() when loadById != null:
        return loadById(_that.id);
      case LoadTransferByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that.number);
      case LoadTransferItemsEvent() when loadItems != null:
        return loadItems(_that.transferId);
      case LoadTransfersByStatusEvent() when loadByStatus != null:
        return loadByStatus(_that.status);
      case LoadTransfersByStoreEvent() when loadByStore != null:
        return loadByStore(_that.storeId);
      case CreateTransferEvent() when create != null:
        return create(
            _that.transferNumber,
            _that.fromStoreId,
            _that.toStoreId,
            _that.transferDate,
            _that.expectedArrivalDate,
            _that.note,
            _that.createdBy);
      case AddTransferItemEvent() when addItem != null:
        return addItem(
            _that.transferId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitCost,
            _that.note);
      case UpdateTransferItemEvent() when updateItem != null:
        return updateItem(
            _that.itemId, _that.enteredQuantity, _that.unitCost, _that.note);
      case RemoveTransferItemEvent() when removeItem != null:
        return removeItem(_that.itemId);
      case DeleteDraftTransferEvent() when deleteDraft != null:
        return deleteDraft(_that.transferId);
      case ApproveTransferEvent() when approve != null:
        return approve(_that.transferId, _that.approvedBy);
      case ShipTransferEvent() when ship != null:
        return ship(_that.transferId, _that.shippedBy, _that.shippedAt);
      case ReceiveTransferItemEvent() when receiveItem != null:
        return receiveItem(_that.itemId, _that.receivedEnteredQuantity,
            _that.receivedBy, _that.receivedAt, _that.note);
      case CancelTransferEvent() when cancel != null:
        return cancel(_that.transferId);
      case WatchAllTransfersEvent() when watchAll != null:
        return watchAll();
      case WatchTransfersByStatusEvent() when watchByStatus != null:
        return watchByStatus(_that.status);
      case WatchTransferItemsEvent() when watchItems != null:
        return watchItems(_that.transferId);
      case StopWatchingTransfersEvent() when stopWatching != null:
        return stopWatching();
      case CountTransfersEvent() when countAll != null:
        return countAll();
      case CountTransfersByStatusEvent() when countByStatus != null:
        return countByStatus(_that.status);
      case TransfersUpdatedEvent() when transfersUpdated != null:
        return transfersUpdated(_that.transfers);
      case TransferItemsUpdatedEvent() when itemsUpdated != null:
        return itemsUpdated(_that.items);
      case TransferStreamErrorEvent() when streamError != null:
        return streamError(_that.message);
      case ClearTransferMessagesEvent() when clearMessages != null:
        return clearMessages();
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
    required TResult Function(String number) loadByNumber,
    required TResult Function(int transferId) loadItems,
    required TResult Function(String status) loadByStatus,
    required TResult Function(int storeId) loadByStore,
    required TResult Function(
            String transferNumber,
            int fromStoreId,
            int toStoreId,
            DateTime transferDate,
            DateTime? expectedArrivalDate,
            String? note,
            int? createdBy)
        create,
    required TResult Function(
            int transferId,
            int productId,
            int? productUnitId,
            String unitName,
            double enteredQuantity,
            double conversionFactor,
            double unitCost,
            String? note)
        addItem,
    required TResult Function(
            int itemId, double enteredQuantity, double unitCost, String? note)
        updateItem,
    required TResult Function(int itemId) removeItem,
    required TResult Function(int transferId) deleteDraft,
    required TResult Function(int transferId, int? approvedBy) approve,
    required TResult Function(
            int transferId, int? shippedBy, DateTime? shippedAt)
        ship,
    required TResult Function(int itemId, double receivedEnteredQuantity,
            int? receivedBy, DateTime? receivedAt, String? note)
        receiveItem,
    required TResult Function(int transferId) cancel,
    required TResult Function() watchAll,
    required TResult Function(String status) watchByStatus,
    required TResult Function(int transferId) watchItems,
    required TResult Function() stopWatching,
    required TResult Function() countAll,
    required TResult Function(String status) countByStatus,
    required TResult Function(List<StockTransfer> transfers) transfersUpdated,
    required TResult Function(List<StockTransferItem> items) itemsUpdated,
    required TResult Function(String message) streamError,
    required TResult Function() clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllTransfersEvent():
        return loadAll();
      case LoadTransferByIdEvent():
        return loadById(_that.id);
      case LoadTransferByNumberEvent():
        return loadByNumber(_that.number);
      case LoadTransferItemsEvent():
        return loadItems(_that.transferId);
      case LoadTransfersByStatusEvent():
        return loadByStatus(_that.status);
      case LoadTransfersByStoreEvent():
        return loadByStore(_that.storeId);
      case CreateTransferEvent():
        return create(
            _that.transferNumber,
            _that.fromStoreId,
            _that.toStoreId,
            _that.transferDate,
            _that.expectedArrivalDate,
            _that.note,
            _that.createdBy);
      case AddTransferItemEvent():
        return addItem(
            _that.transferId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitCost,
            _that.note);
      case UpdateTransferItemEvent():
        return updateItem(
            _that.itemId, _that.enteredQuantity, _that.unitCost, _that.note);
      case RemoveTransferItemEvent():
        return removeItem(_that.itemId);
      case DeleteDraftTransferEvent():
        return deleteDraft(_that.transferId);
      case ApproveTransferEvent():
        return approve(_that.transferId, _that.approvedBy);
      case ShipTransferEvent():
        return ship(_that.transferId, _that.shippedBy, _that.shippedAt);
      case ReceiveTransferItemEvent():
        return receiveItem(_that.itemId, _that.receivedEnteredQuantity,
            _that.receivedBy, _that.receivedAt, _that.note);
      case CancelTransferEvent():
        return cancel(_that.transferId);
      case WatchAllTransfersEvent():
        return watchAll();
      case WatchTransfersByStatusEvent():
        return watchByStatus(_that.status);
      case WatchTransferItemsEvent():
        return watchItems(_that.transferId);
      case StopWatchingTransfersEvent():
        return stopWatching();
      case CountTransfersEvent():
        return countAll();
      case CountTransfersByStatusEvent():
        return countByStatus(_that.status);
      case TransfersUpdatedEvent():
        return transfersUpdated(_that.transfers);
      case TransferItemsUpdatedEvent():
        return itemsUpdated(_that.items);
      case TransferStreamErrorEvent():
        return streamError(_that.message);
      case ClearTransferMessagesEvent():
        return clearMessages();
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
    TResult? Function(String number)? loadByNumber,
    TResult? Function(int transferId)? loadItems,
    TResult? Function(String status)? loadByStatus,
    TResult? Function(int storeId)? loadByStore,
    TResult? Function(
            String transferNumber,
            int fromStoreId,
            int toStoreId,
            DateTime transferDate,
            DateTime? expectedArrivalDate,
            String? note,
            int? createdBy)?
        create,
    TResult? Function(
            int transferId,
            int productId,
            int? productUnitId,
            String unitName,
            double enteredQuantity,
            double conversionFactor,
            double unitCost,
            String? note)?
        addItem,
    TResult? Function(
            int itemId, double enteredQuantity, double unitCost, String? note)?
        updateItem,
    TResult? Function(int itemId)? removeItem,
    TResult? Function(int transferId)? deleteDraft,
    TResult? Function(int transferId, int? approvedBy)? approve,
    TResult? Function(int transferId, int? shippedBy, DateTime? shippedAt)?
        ship,
    TResult? Function(int itemId, double receivedEnteredQuantity,
            int? receivedBy, DateTime? receivedAt, String? note)?
        receiveItem,
    TResult? Function(int transferId)? cancel,
    TResult? Function()? watchAll,
    TResult? Function(String status)? watchByStatus,
    TResult? Function(int transferId)? watchItems,
    TResult? Function()? stopWatching,
    TResult? Function()? countAll,
    TResult? Function(String status)? countByStatus,
    TResult? Function(List<StockTransfer> transfers)? transfersUpdated,
    TResult? Function(List<StockTransferItem> items)? itemsUpdated,
    TResult? Function(String message)? streamError,
    TResult? Function()? clearMessages,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllTransfersEvent() when loadAll != null:
        return loadAll();
      case LoadTransferByIdEvent() when loadById != null:
        return loadById(_that.id);
      case LoadTransferByNumberEvent() when loadByNumber != null:
        return loadByNumber(_that.number);
      case LoadTransferItemsEvent() when loadItems != null:
        return loadItems(_that.transferId);
      case LoadTransfersByStatusEvent() when loadByStatus != null:
        return loadByStatus(_that.status);
      case LoadTransfersByStoreEvent() when loadByStore != null:
        return loadByStore(_that.storeId);
      case CreateTransferEvent() when create != null:
        return create(
            _that.transferNumber,
            _that.fromStoreId,
            _that.toStoreId,
            _that.transferDate,
            _that.expectedArrivalDate,
            _that.note,
            _that.createdBy);
      case AddTransferItemEvent() when addItem != null:
        return addItem(
            _that.transferId,
            _that.productId,
            _that.productUnitId,
            _that.unitName,
            _that.enteredQuantity,
            _that.conversionFactor,
            _that.unitCost,
            _that.note);
      case UpdateTransferItemEvent() when updateItem != null:
        return updateItem(
            _that.itemId, _that.enteredQuantity, _that.unitCost, _that.note);
      case RemoveTransferItemEvent() when removeItem != null:
        return removeItem(_that.itemId);
      case DeleteDraftTransferEvent() when deleteDraft != null:
        return deleteDraft(_that.transferId);
      case ApproveTransferEvent() when approve != null:
        return approve(_that.transferId, _that.approvedBy);
      case ShipTransferEvent() when ship != null:
        return ship(_that.transferId, _that.shippedBy, _that.shippedAt);
      case ReceiveTransferItemEvent() when receiveItem != null:
        return receiveItem(_that.itemId, _that.receivedEnteredQuantity,
            _that.receivedBy, _that.receivedAt, _that.note);
      case CancelTransferEvent() when cancel != null:
        return cancel(_that.transferId);
      case WatchAllTransfersEvent() when watchAll != null:
        return watchAll();
      case WatchTransfersByStatusEvent() when watchByStatus != null:
        return watchByStatus(_that.status);
      case WatchTransferItemsEvent() when watchItems != null:
        return watchItems(_that.transferId);
      case StopWatchingTransfersEvent() when stopWatching != null:
        return stopWatching();
      case CountTransfersEvent() when countAll != null:
        return countAll();
      case CountTransfersByStatusEvent() when countByStatus != null:
        return countByStatus(_that.status);
      case TransfersUpdatedEvent() when transfersUpdated != null:
        return transfersUpdated(_that.transfers);
      case TransferItemsUpdatedEvent() when itemsUpdated != null:
        return itemsUpdated(_that.items);
      case TransferStreamErrorEvent() when streamError != null:
        return streamError(_that.message);
      case ClearTransferMessagesEvent() when clearMessages != null:
        return clearMessages();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllTransfersEvent implements StockTransfersEvent {
  const LoadAllTransfersEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllTransfersEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockTransfersEvent.loadAll()';
  }
}

/// @nodoc

class LoadTransferByIdEvent implements StockTransfersEvent {
  const LoadTransferByIdEvent(this.id);

  final int id;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadTransferByIdEventCopyWith<LoadTransferByIdEvent> get copyWith =>
      _$LoadTransferByIdEventCopyWithImpl<LoadTransferByIdEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadTransferByIdEvent &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'StockTransfersEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadTransferByIdEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $LoadTransferByIdEventCopyWith(LoadTransferByIdEvent value,
          $Res Function(LoadTransferByIdEvent) _then) =
      _$LoadTransferByIdEventCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadTransferByIdEventCopyWithImpl<$Res>
    implements $LoadTransferByIdEventCopyWith<$Res> {
  _$LoadTransferByIdEventCopyWithImpl(this._self, this._then);

  final LoadTransferByIdEvent _self;
  final $Res Function(LoadTransferByIdEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadTransferByIdEvent(
      null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadTransferByNumberEvent implements StockTransfersEvent {
  const LoadTransferByNumberEvent(this.number);

  final String number;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadTransferByNumberEventCopyWith<LoadTransferByNumberEvent> get copyWith =>
      _$LoadTransferByNumberEventCopyWithImpl<LoadTransferByNumberEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadTransferByNumberEvent &&
            (identical(other.number, number) || other.number == number));
  }

  @override
  int get hashCode => Object.hash(runtimeType, number);

  @override
  String toString() {
    return 'StockTransfersEvent.loadByNumber(number: $number)';
  }
}

/// @nodoc
abstract mixin class $LoadTransferByNumberEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $LoadTransferByNumberEventCopyWith(LoadTransferByNumberEvent value,
          $Res Function(LoadTransferByNumberEvent) _then) =
      _$LoadTransferByNumberEventCopyWithImpl;
  @useResult
  $Res call({String number});
}

/// @nodoc
class _$LoadTransferByNumberEventCopyWithImpl<$Res>
    implements $LoadTransferByNumberEventCopyWith<$Res> {
  _$LoadTransferByNumberEventCopyWithImpl(this._self, this._then);

  final LoadTransferByNumberEvent _self;
  final $Res Function(LoadTransferByNumberEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? number = null,
  }) {
    return _then(LoadTransferByNumberEvent(
      null == number
          ? _self.number
          : number // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadTransferItemsEvent implements StockTransfersEvent {
  const LoadTransferItemsEvent(this.transferId);

  final int transferId;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadTransferItemsEventCopyWith<LoadTransferItemsEvent> get copyWith =>
      _$LoadTransferItemsEventCopyWithImpl<LoadTransferItemsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadTransferItemsEvent &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transferId);

  @override
  String toString() {
    return 'StockTransfersEvent.loadItems(transferId: $transferId)';
  }
}

/// @nodoc
abstract mixin class $LoadTransferItemsEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $LoadTransferItemsEventCopyWith(LoadTransferItemsEvent value,
          $Res Function(LoadTransferItemsEvent) _then) =
      _$LoadTransferItemsEventCopyWithImpl;
  @useResult
  $Res call({int transferId});
}

/// @nodoc
class _$LoadTransferItemsEventCopyWithImpl<$Res>
    implements $LoadTransferItemsEventCopyWith<$Res> {
  _$LoadTransferItemsEventCopyWithImpl(this._self, this._then);

  final LoadTransferItemsEvent _self;
  final $Res Function(LoadTransferItemsEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferId = null,
  }) {
    return _then(LoadTransferItemsEvent(
      null == transferId
          ? _self.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadTransfersByStatusEvent implements StockTransfersEvent {
  const LoadTransfersByStatusEvent(this.status);

  final String status;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadTransfersByStatusEventCopyWith<LoadTransfersByStatusEvent>
      get copyWith =>
          _$LoadTransfersByStatusEventCopyWithImpl<LoadTransfersByStatusEvent>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadTransfersByStatusEvent &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'StockTransfersEvent.loadByStatus(status: $status)';
  }
}

/// @nodoc
abstract mixin class $LoadTransfersByStatusEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $LoadTransfersByStatusEventCopyWith(LoadTransfersByStatusEvent value,
          $Res Function(LoadTransfersByStatusEvent) _then) =
      _$LoadTransfersByStatusEventCopyWithImpl;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$LoadTransfersByStatusEventCopyWithImpl<$Res>
    implements $LoadTransfersByStatusEventCopyWith<$Res> {
  _$LoadTransfersByStatusEventCopyWithImpl(this._self, this._then);

  final LoadTransfersByStatusEvent _self;
  final $Res Function(LoadTransfersByStatusEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(LoadTransfersByStatusEvent(
      null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class LoadTransfersByStoreEvent implements StockTransfersEvent {
  const LoadTransfersByStoreEvent(this.storeId);

  final int storeId;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadTransfersByStoreEventCopyWith<LoadTransfersByStoreEvent> get copyWith =>
      _$LoadTransfersByStoreEventCopyWithImpl<LoadTransfersByStoreEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadTransfersByStoreEvent &&
            (identical(other.storeId, storeId) || other.storeId == storeId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, storeId);

  @override
  String toString() {
    return 'StockTransfersEvent.loadByStore(storeId: $storeId)';
  }
}

/// @nodoc
abstract mixin class $LoadTransfersByStoreEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $LoadTransfersByStoreEventCopyWith(LoadTransfersByStoreEvent value,
          $Res Function(LoadTransfersByStoreEvent) _then) =
      _$LoadTransfersByStoreEventCopyWithImpl;
  @useResult
  $Res call({int storeId});
}

/// @nodoc
class _$LoadTransfersByStoreEventCopyWithImpl<$Res>
    implements $LoadTransfersByStoreEventCopyWith<$Res> {
  _$LoadTransfersByStoreEventCopyWithImpl(this._self, this._then);

  final LoadTransfersByStoreEvent _self;
  final $Res Function(LoadTransfersByStoreEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? storeId = null,
  }) {
    return _then(LoadTransfersByStoreEvent(
      null == storeId
          ? _self.storeId
          : storeId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class CreateTransferEvent implements StockTransfersEvent {
  const CreateTransferEvent(
      {required this.transferNumber,
      required this.fromStoreId,
      required this.toStoreId,
      required this.transferDate,
      this.expectedArrivalDate,
      this.note,
      this.createdBy});

  final String transferNumber;
  final int fromStoreId;
  final int toStoreId;
  final DateTime transferDate;
  final DateTime? expectedArrivalDate;
  final String? note;
  final int? createdBy;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateTransferEventCopyWith<CreateTransferEvent> get copyWith =>
      _$CreateTransferEventCopyWithImpl<CreateTransferEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateTransferEvent &&
            (identical(other.transferNumber, transferNumber) ||
                other.transferNumber == transferNumber) &&
            (identical(other.fromStoreId, fromStoreId) ||
                other.fromStoreId == fromStoreId) &&
            (identical(other.toStoreId, toStoreId) ||
                other.toStoreId == toStoreId) &&
            (identical(other.transferDate, transferDate) ||
                other.transferDate == transferDate) &&
            (identical(other.expectedArrivalDate, expectedArrivalDate) ||
                other.expectedArrivalDate == expectedArrivalDate) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.createdBy, createdBy) ||
                other.createdBy == createdBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transferNumber, fromStoreId,
      toStoreId, transferDate, expectedArrivalDate, note, createdBy);

  @override
  String toString() {
    return 'StockTransfersEvent.create(transferNumber: $transferNumber, fromStoreId: $fromStoreId, toStoreId: $toStoreId, transferDate: $transferDate, expectedArrivalDate: $expectedArrivalDate, note: $note, createdBy: $createdBy)';
  }
}

/// @nodoc
abstract mixin class $CreateTransferEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $CreateTransferEventCopyWith(
          CreateTransferEvent value, $Res Function(CreateTransferEvent) _then) =
      _$CreateTransferEventCopyWithImpl;
  @useResult
  $Res call(
      {String transferNumber,
      int fromStoreId,
      int toStoreId,
      DateTime transferDate,
      DateTime? expectedArrivalDate,
      String? note,
      int? createdBy});
}

/// @nodoc
class _$CreateTransferEventCopyWithImpl<$Res>
    implements $CreateTransferEventCopyWith<$Res> {
  _$CreateTransferEventCopyWithImpl(this._self, this._then);

  final CreateTransferEvent _self;
  final $Res Function(CreateTransferEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferNumber = null,
    Object? fromStoreId = null,
    Object? toStoreId = null,
    Object? transferDate = null,
    Object? expectedArrivalDate = freezed,
    Object? note = freezed,
    Object? createdBy = freezed,
  }) {
    return _then(CreateTransferEvent(
      transferNumber: null == transferNumber
          ? _self.transferNumber
          : transferNumber // ignore: cast_nullable_to_non_nullable
              as String,
      fromStoreId: null == fromStoreId
          ? _self.fromStoreId
          : fromStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      toStoreId: null == toStoreId
          ? _self.toStoreId
          : toStoreId // ignore: cast_nullable_to_non_nullable
              as int,
      transferDate: null == transferDate
          ? _self.transferDate
          : transferDate // ignore: cast_nullable_to_non_nullable
              as DateTime,
      expectedArrivalDate: freezed == expectedArrivalDate
          ? _self.expectedArrivalDate
          : expectedArrivalDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
      createdBy: freezed == createdBy
          ? _self.createdBy
          : createdBy // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class AddTransferItemEvent implements StockTransfersEvent {
  const AddTransferItemEvent(
      {required this.transferId,
      required this.productId,
      this.productUnitId,
      required this.unitName,
      required this.enteredQuantity,
      this.conversionFactor = 1.0,
      this.unitCost = 0.0,
      this.note});

  final int transferId;
  final int productId;
  final int? productUnitId;
  final String unitName;
  final double enteredQuantity;
  @JsonKey()
  final double conversionFactor;
  @JsonKey()
  final double unitCost;
  final String? note;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddTransferItemEventCopyWith<AddTransferItemEvent> get copyWith =>
      _$AddTransferItemEventCopyWithImpl<AddTransferItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddTransferItemEvent &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.note, note) || other.note == note));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      transferId,
      productId,
      productUnitId,
      unitName,
      enteredQuantity,
      conversionFactor,
      unitCost,
      note);

  @override
  String toString() {
    return 'StockTransfersEvent.addItem(transferId: $transferId, productId: $productId, productUnitId: $productUnitId, unitName: $unitName, enteredQuantity: $enteredQuantity, conversionFactor: $conversionFactor, unitCost: $unitCost, note: $note)';
  }
}

/// @nodoc
abstract mixin class $AddTransferItemEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $AddTransferItemEventCopyWith(AddTransferItemEvent value,
          $Res Function(AddTransferItemEvent) _then) =
      _$AddTransferItemEventCopyWithImpl;
  @useResult
  $Res call(
      {int transferId,
      int productId,
      int? productUnitId,
      String unitName,
      double enteredQuantity,
      double conversionFactor,
      double unitCost,
      String? note});
}

/// @nodoc
class _$AddTransferItemEventCopyWithImpl<$Res>
    implements $AddTransferItemEventCopyWith<$Res> {
  _$AddTransferItemEventCopyWithImpl(this._self, this._then);

  final AddTransferItemEvent _self;
  final $Res Function(AddTransferItemEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? unitName = null,
    Object? enteredQuantity = null,
    Object? conversionFactor = null,
    Object? unitCost = null,
    Object? note = freezed,
  }) {
    return _then(AddTransferItemEvent(
      transferId: null == transferId
          ? _self.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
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
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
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

class UpdateTransferItemEvent implements StockTransfersEvent {
  const UpdateTransferItemEvent(
      {required this.itemId,
      required this.enteredQuantity,
      required this.unitCost,
      this.note});

  final int itemId;
  final double enteredQuantity;
  final double unitCost;
  final String? note;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateTransferItemEventCopyWith<UpdateTransferItemEvent> get copyWith =>
      _$UpdateTransferItemEventCopyWithImpl<UpdateTransferItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateTransferItemEvent &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.enteredQuantity, enteredQuantity) ||
                other.enteredQuantity == enteredQuantity) &&
            (identical(other.unitCost, unitCost) ||
                other.unitCost == unitCost) &&
            (identical(other.note, note) || other.note == note));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, itemId, enteredQuantity, unitCost, note);

  @override
  String toString() {
    return 'StockTransfersEvent.updateItem(itemId: $itemId, enteredQuantity: $enteredQuantity, unitCost: $unitCost, note: $note)';
  }
}

/// @nodoc
abstract mixin class $UpdateTransferItemEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $UpdateTransferItemEventCopyWith(UpdateTransferItemEvent value,
          $Res Function(UpdateTransferItemEvent) _then) =
      _$UpdateTransferItemEventCopyWithImpl;
  @useResult
  $Res call(
      {int itemId, double enteredQuantity, double unitCost, String? note});
}

/// @nodoc
class _$UpdateTransferItemEventCopyWithImpl<$Res>
    implements $UpdateTransferItemEventCopyWith<$Res> {
  _$UpdateTransferItemEventCopyWithImpl(this._self, this._then);

  final UpdateTransferItemEvent _self;
  final $Res Function(UpdateTransferItemEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemId = null,
    Object? enteredQuantity = null,
    Object? unitCost = null,
    Object? note = freezed,
  }) {
    return _then(UpdateTransferItemEvent(
      itemId: null == itemId
          ? _self.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
      enteredQuantity: null == enteredQuantity
          ? _self.enteredQuantity
          : enteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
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

class RemoveTransferItemEvent implements StockTransfersEvent {
  const RemoveTransferItemEvent(this.itemId);

  final int itemId;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RemoveTransferItemEventCopyWith<RemoveTransferItemEvent> get copyWith =>
      _$RemoveTransferItemEventCopyWithImpl<RemoveTransferItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RemoveTransferItemEvent &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  @override
  String toString() {
    return 'StockTransfersEvent.removeItem(itemId: $itemId)';
  }
}

/// @nodoc
abstract mixin class $RemoveTransferItemEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $RemoveTransferItemEventCopyWith(RemoveTransferItemEvent value,
          $Res Function(RemoveTransferItemEvent) _then) =
      _$RemoveTransferItemEventCopyWithImpl;
  @useResult
  $Res call({int itemId});
}

/// @nodoc
class _$RemoveTransferItemEventCopyWithImpl<$Res>
    implements $RemoveTransferItemEventCopyWith<$Res> {
  _$RemoveTransferItemEventCopyWithImpl(this._self, this._then);

  final RemoveTransferItemEvent _self;
  final $Res Function(RemoveTransferItemEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemId = null,
  }) {
    return _then(RemoveTransferItemEvent(
      null == itemId
          ? _self.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeleteDraftTransferEvent implements StockTransfersEvent {
  const DeleteDraftTransferEvent(this.transferId);

  final int transferId;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteDraftTransferEventCopyWith<DeleteDraftTransferEvent> get copyWith =>
      _$DeleteDraftTransferEventCopyWithImpl<DeleteDraftTransferEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteDraftTransferEvent &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transferId);

  @override
  String toString() {
    return 'StockTransfersEvent.deleteDraft(transferId: $transferId)';
  }
}

/// @nodoc
abstract mixin class $DeleteDraftTransferEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $DeleteDraftTransferEventCopyWith(DeleteDraftTransferEvent value,
          $Res Function(DeleteDraftTransferEvent) _then) =
      _$DeleteDraftTransferEventCopyWithImpl;
  @useResult
  $Res call({int transferId});
}

/// @nodoc
class _$DeleteDraftTransferEventCopyWithImpl<$Res>
    implements $DeleteDraftTransferEventCopyWith<$Res> {
  _$DeleteDraftTransferEventCopyWithImpl(this._self, this._then);

  final DeleteDraftTransferEvent _self;
  final $Res Function(DeleteDraftTransferEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferId = null,
  }) {
    return _then(DeleteDraftTransferEvent(
      null == transferId
          ? _self.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ApproveTransferEvent implements StockTransfersEvent {
  const ApproveTransferEvent({required this.transferId, this.approvedBy});

  final int transferId;
  final int? approvedBy;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ApproveTransferEventCopyWith<ApproveTransferEvent> get copyWith =>
      _$ApproveTransferEventCopyWithImpl<ApproveTransferEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ApproveTransferEvent &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.approvedBy, approvedBy) ||
                other.approvedBy == approvedBy));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transferId, approvedBy);

  @override
  String toString() {
    return 'StockTransfersEvent.approve(transferId: $transferId, approvedBy: $approvedBy)';
  }
}

/// @nodoc
abstract mixin class $ApproveTransferEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $ApproveTransferEventCopyWith(ApproveTransferEvent value,
          $Res Function(ApproveTransferEvent) _then) =
      _$ApproveTransferEventCopyWithImpl;
  @useResult
  $Res call({int transferId, int? approvedBy});
}

/// @nodoc
class _$ApproveTransferEventCopyWithImpl<$Res>
    implements $ApproveTransferEventCopyWith<$Res> {
  _$ApproveTransferEventCopyWithImpl(this._self, this._then);

  final ApproveTransferEvent _self;
  final $Res Function(ApproveTransferEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferId = null,
    Object? approvedBy = freezed,
  }) {
    return _then(ApproveTransferEvent(
      transferId: null == transferId
          ? _self.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as int,
      approvedBy: freezed == approvedBy
          ? _self.approvedBy
          : approvedBy // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc

class ShipTransferEvent implements StockTransfersEvent {
  const ShipTransferEvent(
      {required this.transferId, this.shippedBy, this.shippedAt});

  final int transferId;
  final int? shippedBy;
  final DateTime? shippedAt;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ShipTransferEventCopyWith<ShipTransferEvent> get copyWith =>
      _$ShipTransferEventCopyWithImpl<ShipTransferEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ShipTransferEvent &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId) &&
            (identical(other.shippedBy, shippedBy) ||
                other.shippedBy == shippedBy) &&
            (identical(other.shippedAt, shippedAt) ||
                other.shippedAt == shippedAt));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, transferId, shippedBy, shippedAt);

  @override
  String toString() {
    return 'StockTransfersEvent.ship(transferId: $transferId, shippedBy: $shippedBy, shippedAt: $shippedAt)';
  }
}

/// @nodoc
abstract mixin class $ShipTransferEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $ShipTransferEventCopyWith(
          ShipTransferEvent value, $Res Function(ShipTransferEvent) _then) =
      _$ShipTransferEventCopyWithImpl;
  @useResult
  $Res call({int transferId, int? shippedBy, DateTime? shippedAt});
}

/// @nodoc
class _$ShipTransferEventCopyWithImpl<$Res>
    implements $ShipTransferEventCopyWith<$Res> {
  _$ShipTransferEventCopyWithImpl(this._self, this._then);

  final ShipTransferEvent _self;
  final $Res Function(ShipTransferEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferId = null,
    Object? shippedBy = freezed,
    Object? shippedAt = freezed,
  }) {
    return _then(ShipTransferEvent(
      transferId: null == transferId
          ? _self.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as int,
      shippedBy: freezed == shippedBy
          ? _self.shippedBy
          : shippedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      shippedAt: freezed == shippedAt
          ? _self.shippedAt
          : shippedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc

class ReceiveTransferItemEvent implements StockTransfersEvent {
  const ReceiveTransferItemEvent(
      {required this.itemId,
      required this.receivedEnteredQuantity,
      this.receivedBy,
      this.receivedAt,
      this.note});

  final int itemId;
  final double receivedEnteredQuantity;
  final int? receivedBy;
  final DateTime? receivedAt;
  final String? note;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReceiveTransferItemEventCopyWith<ReceiveTransferItemEvent> get copyWith =>
      _$ReceiveTransferItemEventCopyWithImpl<ReceiveTransferItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReceiveTransferItemEvent &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(
                    other.receivedEnteredQuantity, receivedEnteredQuantity) ||
                other.receivedEnteredQuantity == receivedEnteredQuantity) &&
            (identical(other.receivedBy, receivedBy) ||
                other.receivedBy == receivedBy) &&
            (identical(other.receivedAt, receivedAt) ||
                other.receivedAt == receivedAt) &&
            (identical(other.note, note) || other.note == note));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId, receivedEnteredQuantity,
      receivedBy, receivedAt, note);

  @override
  String toString() {
    return 'StockTransfersEvent.receiveItem(itemId: $itemId, receivedEnteredQuantity: $receivedEnteredQuantity, receivedBy: $receivedBy, receivedAt: $receivedAt, note: $note)';
  }
}

/// @nodoc
abstract mixin class $ReceiveTransferItemEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $ReceiveTransferItemEventCopyWith(ReceiveTransferItemEvent value,
          $Res Function(ReceiveTransferItemEvent) _then) =
      _$ReceiveTransferItemEventCopyWithImpl;
  @useResult
  $Res call(
      {int itemId,
      double receivedEnteredQuantity,
      int? receivedBy,
      DateTime? receivedAt,
      String? note});
}

/// @nodoc
class _$ReceiveTransferItemEventCopyWithImpl<$Res>
    implements $ReceiveTransferItemEventCopyWith<$Res> {
  _$ReceiveTransferItemEventCopyWithImpl(this._self, this._then);

  final ReceiveTransferItemEvent _self;
  final $Res Function(ReceiveTransferItemEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemId = null,
    Object? receivedEnteredQuantity = null,
    Object? receivedBy = freezed,
    Object? receivedAt = freezed,
    Object? note = freezed,
  }) {
    return _then(ReceiveTransferItemEvent(
      itemId: null == itemId
          ? _self.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
      receivedEnteredQuantity: null == receivedEnteredQuantity
          ? _self.receivedEnteredQuantity
          : receivedEnteredQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      receivedBy: freezed == receivedBy
          ? _self.receivedBy
          : receivedBy // ignore: cast_nullable_to_non_nullable
              as int?,
      receivedAt: freezed == receivedAt
          ? _self.receivedAt
          : receivedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      note: freezed == note
          ? _self.note
          : note // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class CancelTransferEvent implements StockTransfersEvent {
  const CancelTransferEvent(this.transferId);

  final int transferId;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CancelTransferEventCopyWith<CancelTransferEvent> get copyWith =>
      _$CancelTransferEventCopyWithImpl<CancelTransferEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CancelTransferEvent &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transferId);

  @override
  String toString() {
    return 'StockTransfersEvent.cancel(transferId: $transferId)';
  }
}

/// @nodoc
abstract mixin class $CancelTransferEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $CancelTransferEventCopyWith(
          CancelTransferEvent value, $Res Function(CancelTransferEvent) _then) =
      _$CancelTransferEventCopyWithImpl;
  @useResult
  $Res call({int transferId});
}

/// @nodoc
class _$CancelTransferEventCopyWithImpl<$Res>
    implements $CancelTransferEventCopyWith<$Res> {
  _$CancelTransferEventCopyWithImpl(this._self, this._then);

  final CancelTransferEvent _self;
  final $Res Function(CancelTransferEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferId = null,
  }) {
    return _then(CancelTransferEvent(
      null == transferId
          ? _self.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchAllTransfersEvent implements StockTransfersEvent {
  const WatchAllTransfersEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is WatchAllTransfersEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockTransfersEvent.watchAll()';
  }
}

/// @nodoc

class WatchTransfersByStatusEvent implements StockTransfersEvent {
  const WatchTransfersByStatusEvent(this.status);

  final String status;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchTransfersByStatusEventCopyWith<WatchTransfersByStatusEvent>
      get copyWith => _$WatchTransfersByStatusEventCopyWithImpl<
          WatchTransfersByStatusEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchTransfersByStatusEvent &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'StockTransfersEvent.watchByStatus(status: $status)';
  }
}

/// @nodoc
abstract mixin class $WatchTransfersByStatusEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $WatchTransfersByStatusEventCopyWith(
          WatchTransfersByStatusEvent value,
          $Res Function(WatchTransfersByStatusEvent) _then) =
      _$WatchTransfersByStatusEventCopyWithImpl;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$WatchTransfersByStatusEventCopyWithImpl<$Res>
    implements $WatchTransfersByStatusEventCopyWith<$Res> {
  _$WatchTransfersByStatusEventCopyWithImpl(this._self, this._then);

  final WatchTransfersByStatusEvent _self;
  final $Res Function(WatchTransfersByStatusEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(WatchTransfersByStatusEvent(
      null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class WatchTransferItemsEvent implements StockTransfersEvent {
  const WatchTransferItemsEvent(this.transferId);

  final int transferId;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchTransferItemsEventCopyWith<WatchTransferItemsEvent> get copyWith =>
      _$WatchTransferItemsEventCopyWithImpl<WatchTransferItemsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchTransferItemsEvent &&
            (identical(other.transferId, transferId) ||
                other.transferId == transferId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, transferId);

  @override
  String toString() {
    return 'StockTransfersEvent.watchItems(transferId: $transferId)';
  }
}

/// @nodoc
abstract mixin class $WatchTransferItemsEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $WatchTransferItemsEventCopyWith(WatchTransferItemsEvent value,
          $Res Function(WatchTransferItemsEvent) _then) =
      _$WatchTransferItemsEventCopyWithImpl;
  @useResult
  $Res call({int transferId});
}

/// @nodoc
class _$WatchTransferItemsEventCopyWithImpl<$Res>
    implements $WatchTransferItemsEventCopyWith<$Res> {
  _$WatchTransferItemsEventCopyWithImpl(this._self, this._then);

  final WatchTransferItemsEvent _self;
  final $Res Function(WatchTransferItemsEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transferId = null,
  }) {
    return _then(WatchTransferItemsEvent(
      null == transferId
          ? _self.transferId
          : transferId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class StopWatchingTransfersEvent implements StockTransfersEvent {
  const StopWatchingTransfersEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StopWatchingTransfersEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockTransfersEvent.stopWatching()';
  }
}

/// @nodoc

class CountTransfersEvent implements StockTransfersEvent {
  const CountTransfersEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is CountTransfersEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockTransfersEvent.countAll()';
  }
}

/// @nodoc

class CountTransfersByStatusEvent implements StockTransfersEvent {
  const CountTransfersByStatusEvent(this.status);

  final String status;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountTransfersByStatusEventCopyWith<CountTransfersByStatusEvent>
      get copyWith => _$CountTransfersByStatusEventCopyWithImpl<
          CountTransfersByStatusEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountTransfersByStatusEvent &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'StockTransfersEvent.countByStatus(status: $status)';
  }
}

/// @nodoc
abstract mixin class $CountTransfersByStatusEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $CountTransfersByStatusEventCopyWith(
          CountTransfersByStatusEvent value,
          $Res Function(CountTransfersByStatusEvent) _then) =
      _$CountTransfersByStatusEventCopyWithImpl;
  @useResult
  $Res call({String status});
}

/// @nodoc
class _$CountTransfersByStatusEventCopyWithImpl<$Res>
    implements $CountTransfersByStatusEventCopyWith<$Res> {
  _$CountTransfersByStatusEventCopyWithImpl(this._self, this._then);

  final CountTransfersByStatusEvent _self;
  final $Res Function(CountTransfersByStatusEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(CountTransfersByStatusEvent(
      null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class TransfersUpdatedEvent implements StockTransfersEvent {
  const TransfersUpdatedEvent(final List<StockTransfer> transfers)
      : _transfers = transfers;

  final List<StockTransfer> _transfers;
  List<StockTransfer> get transfers {
    if (_transfers is EqualUnmodifiableListView) return _transfers;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_transfers);
  }

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransfersUpdatedEventCopyWith<TransfersUpdatedEvent> get copyWith =>
      _$TransfersUpdatedEventCopyWithImpl<TransfersUpdatedEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransfersUpdatedEvent &&
            const DeepCollectionEquality()
                .equals(other._transfers, _transfers));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_transfers));

  @override
  String toString() {
    return 'StockTransfersEvent.transfersUpdated(transfers: $transfers)';
  }
}

/// @nodoc
abstract mixin class $TransfersUpdatedEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $TransfersUpdatedEventCopyWith(TransfersUpdatedEvent value,
          $Res Function(TransfersUpdatedEvent) _then) =
      _$TransfersUpdatedEventCopyWithImpl;
  @useResult
  $Res call({List<StockTransfer> transfers});
}

/// @nodoc
class _$TransfersUpdatedEventCopyWithImpl<$Res>
    implements $TransfersUpdatedEventCopyWith<$Res> {
  _$TransfersUpdatedEventCopyWithImpl(this._self, this._then);

  final TransfersUpdatedEvent _self;
  final $Res Function(TransfersUpdatedEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? transfers = null,
  }) {
    return _then(TransfersUpdatedEvent(
      null == transfers
          ? _self._transfers
          : transfers // ignore: cast_nullable_to_non_nullable
              as List<StockTransfer>,
    ));
  }
}

/// @nodoc

class TransferItemsUpdatedEvent implements StockTransfersEvent {
  const TransferItemsUpdatedEvent(final List<StockTransferItem> items)
      : _items = items;

  final List<StockTransferItem> _items;
  List<StockTransferItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransferItemsUpdatedEventCopyWith<TransferItemsUpdatedEvent> get copyWith =>
      _$TransferItemsUpdatedEventCopyWithImpl<TransferItemsUpdatedEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransferItemsUpdatedEvent &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'StockTransfersEvent.itemsUpdated(items: $items)';
  }
}

/// @nodoc
abstract mixin class $TransferItemsUpdatedEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $TransferItemsUpdatedEventCopyWith(TransferItemsUpdatedEvent value,
          $Res Function(TransferItemsUpdatedEvent) _then) =
      _$TransferItemsUpdatedEventCopyWithImpl;
  @useResult
  $Res call({List<StockTransferItem> items});
}

/// @nodoc
class _$TransferItemsUpdatedEventCopyWithImpl<$Res>
    implements $TransferItemsUpdatedEventCopyWith<$Res> {
  _$TransferItemsUpdatedEventCopyWithImpl(this._self, this._then);

  final TransferItemsUpdatedEvent _self;
  final $Res Function(TransferItemsUpdatedEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(TransferItemsUpdatedEvent(
      null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<StockTransferItem>,
    ));
  }
}

/// @nodoc

class TransferStreamErrorEvent implements StockTransfersEvent {
  const TransferStreamErrorEvent(this.message);

  final String message;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TransferStreamErrorEventCopyWith<TransferStreamErrorEvent> get copyWith =>
      _$TransferStreamErrorEventCopyWithImpl<TransferStreamErrorEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TransferStreamErrorEvent &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'StockTransfersEvent.streamError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $TransferStreamErrorEventCopyWith<$Res>
    implements $StockTransfersEventCopyWith<$Res> {
  factory $TransferStreamErrorEventCopyWith(TransferStreamErrorEvent value,
          $Res Function(TransferStreamErrorEvent) _then) =
      _$TransferStreamErrorEventCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$TransferStreamErrorEventCopyWithImpl<$Res>
    implements $TransferStreamErrorEventCopyWith<$Res> {
  _$TransferStreamErrorEventCopyWithImpl(this._self, this._then);

  final TransferStreamErrorEvent _self;
  final $Res Function(TransferStreamErrorEvent) _then;

  /// Create a copy of StockTransfersEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(TransferStreamErrorEvent(
      null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearTransferMessagesEvent implements StockTransfersEvent {
  const ClearTransferMessagesEvent();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ClearTransferMessagesEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'StockTransfersEvent.clearMessages()';
  }
}

// dart format on
