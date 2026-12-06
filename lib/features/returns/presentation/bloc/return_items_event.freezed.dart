// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'return_items_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReturnItemsEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ReturnItemsEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnItemsEvent()';
  }
}

/// @nodoc
class $ReturnItemsEventCopyWith<$Res> {
  $ReturnItemsEventCopyWith(
      ReturnItemsEvent _, $Res Function(ReturnItemsEvent) __);
}

/// Adds pattern-matching-related methods to [ReturnItemsEvent].
extension ReturnItemsEventPatterns on ReturnItemsEvent {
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
    TResult Function(LoadAllReturnItems value)? loadAll,
    TResult Function(LoadReturnItemById value)? loadById,
    TResult Function(LoadReturnItemsByReturnId value)? loadByReturnId,
    TResult Function(WatchReturnItemsByReturnId value)? watchByReturnId,
    TResult Function(LoadReturnItemsByProductId value)? loadByProductId,
    TResult Function(LoadReturnItemsBySaleItemId value)? loadBySaleItemId,
    TResult Function(AddReturnItemEvent value)? add,
    TResult Function(UpdateReturnItemEvent value)? update,
    TResult Function(DeleteReturnItemEvent value)? delete,
    TResult Function(DeleteAllReturnItemsEvent value)? deleteAll,
    TResult Function(LoadPreviouslyReturnedQuantity value)?
        loadPreviouslyReturnedQuantity,
    TResult Function(LoadAvailableReturnQuantity value)? loadAvailableQuantity,
    TResult Function(LoadReturnItemsStatistics value)? loadStatistics,
    TResult Function(ReturnItemsStreamUpdated value)? streamUpdated,
    TResult Function(ReturnItemsStreamFailed value)? streamFailed,
    TResult Function(ClearReturnItemsMessage value)? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturnItems() when loadAll != null:
        return loadAll(_that);
      case LoadReturnItemById() when loadById != null:
        return loadById(_that);
      case LoadReturnItemsByReturnId() when loadByReturnId != null:
        return loadByReturnId(_that);
      case WatchReturnItemsByReturnId() when watchByReturnId != null:
        return watchByReturnId(_that);
      case LoadReturnItemsByProductId() when loadByProductId != null:
        return loadByProductId(_that);
      case LoadReturnItemsBySaleItemId() when loadBySaleItemId != null:
        return loadBySaleItemId(_that);
      case AddReturnItemEvent() when add != null:
        return add(_that);
      case UpdateReturnItemEvent() when update != null:
        return update(_that);
      case DeleteReturnItemEvent() when delete != null:
        return delete(_that);
      case DeleteAllReturnItemsEvent() when deleteAll != null:
        return deleteAll(_that);
      case LoadPreviouslyReturnedQuantity()
          when loadPreviouslyReturnedQuantity != null:
        return loadPreviouslyReturnedQuantity(_that);
      case LoadAvailableReturnQuantity() when loadAvailableQuantity != null:
        return loadAvailableQuantity(_that);
      case LoadReturnItemsStatistics() when loadStatistics != null:
        return loadStatistics(_that);
      case ReturnItemsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case ReturnItemsStreamFailed() when streamFailed != null:
        return streamFailed(_that);
      case ClearReturnItemsMessage() when clearMessage != null:
        return clearMessage(_that);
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
    required TResult Function(LoadAllReturnItems value) loadAll,
    required TResult Function(LoadReturnItemById value) loadById,
    required TResult Function(LoadReturnItemsByReturnId value) loadByReturnId,
    required TResult Function(WatchReturnItemsByReturnId value) watchByReturnId,
    required TResult Function(LoadReturnItemsByProductId value) loadByProductId,
    required TResult Function(LoadReturnItemsBySaleItemId value)
        loadBySaleItemId,
    required TResult Function(AddReturnItemEvent value) add,
    required TResult Function(UpdateReturnItemEvent value) update,
    required TResult Function(DeleteReturnItemEvent value) delete,
    required TResult Function(DeleteAllReturnItemsEvent value) deleteAll,
    required TResult Function(LoadPreviouslyReturnedQuantity value)
        loadPreviouslyReturnedQuantity,
    required TResult Function(LoadAvailableReturnQuantity value)
        loadAvailableQuantity,
    required TResult Function(LoadReturnItemsStatistics value) loadStatistics,
    required TResult Function(ReturnItemsStreamUpdated value) streamUpdated,
    required TResult Function(ReturnItemsStreamFailed value) streamFailed,
    required TResult Function(ClearReturnItemsMessage value) clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturnItems():
        return loadAll(_that);
      case LoadReturnItemById():
        return loadById(_that);
      case LoadReturnItemsByReturnId():
        return loadByReturnId(_that);
      case WatchReturnItemsByReturnId():
        return watchByReturnId(_that);
      case LoadReturnItemsByProductId():
        return loadByProductId(_that);
      case LoadReturnItemsBySaleItemId():
        return loadBySaleItemId(_that);
      case AddReturnItemEvent():
        return add(_that);
      case UpdateReturnItemEvent():
        return update(_that);
      case DeleteReturnItemEvent():
        return delete(_that);
      case DeleteAllReturnItemsEvent():
        return deleteAll(_that);
      case LoadPreviouslyReturnedQuantity():
        return loadPreviouslyReturnedQuantity(_that);
      case LoadAvailableReturnQuantity():
        return loadAvailableQuantity(_that);
      case LoadReturnItemsStatistics():
        return loadStatistics(_that);
      case ReturnItemsStreamUpdated():
        return streamUpdated(_that);
      case ReturnItemsStreamFailed():
        return streamFailed(_that);
      case ClearReturnItemsMessage():
        return clearMessage(_that);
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
    TResult? Function(LoadAllReturnItems value)? loadAll,
    TResult? Function(LoadReturnItemById value)? loadById,
    TResult? Function(LoadReturnItemsByReturnId value)? loadByReturnId,
    TResult? Function(WatchReturnItemsByReturnId value)? watchByReturnId,
    TResult? Function(LoadReturnItemsByProductId value)? loadByProductId,
    TResult? Function(LoadReturnItemsBySaleItemId value)? loadBySaleItemId,
    TResult? Function(AddReturnItemEvent value)? add,
    TResult? Function(UpdateReturnItemEvent value)? update,
    TResult? Function(DeleteReturnItemEvent value)? delete,
    TResult? Function(DeleteAllReturnItemsEvent value)? deleteAll,
    TResult? Function(LoadPreviouslyReturnedQuantity value)?
        loadPreviouslyReturnedQuantity,
    TResult? Function(LoadAvailableReturnQuantity value)? loadAvailableQuantity,
    TResult? Function(LoadReturnItemsStatistics value)? loadStatistics,
    TResult? Function(ReturnItemsStreamUpdated value)? streamUpdated,
    TResult? Function(ReturnItemsStreamFailed value)? streamFailed,
    TResult? Function(ClearReturnItemsMessage value)? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturnItems() when loadAll != null:
        return loadAll(_that);
      case LoadReturnItemById() when loadById != null:
        return loadById(_that);
      case LoadReturnItemsByReturnId() when loadByReturnId != null:
        return loadByReturnId(_that);
      case WatchReturnItemsByReturnId() when watchByReturnId != null:
        return watchByReturnId(_that);
      case LoadReturnItemsByProductId() when loadByProductId != null:
        return loadByProductId(_that);
      case LoadReturnItemsBySaleItemId() when loadBySaleItemId != null:
        return loadBySaleItemId(_that);
      case AddReturnItemEvent() when add != null:
        return add(_that);
      case UpdateReturnItemEvent() when update != null:
        return update(_that);
      case DeleteReturnItemEvent() when delete != null:
        return delete(_that);
      case DeleteAllReturnItemsEvent() when deleteAll != null:
        return deleteAll(_that);
      case LoadPreviouslyReturnedQuantity()
          when loadPreviouslyReturnedQuantity != null:
        return loadPreviouslyReturnedQuantity(_that);
      case LoadAvailableReturnQuantity() when loadAvailableQuantity != null:
        return loadAvailableQuantity(_that);
      case LoadReturnItemsStatistics() when loadStatistics != null:
        return loadStatistics(_that);
      case ReturnItemsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that);
      case ReturnItemsStreamFailed() when streamFailed != null:
        return streamFailed(_that);
      case ClearReturnItemsMessage() when clearMessage != null:
        return clearMessage(_that);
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
    TResult Function(int returnId)? loadByReturnId,
    TResult Function(int returnId)? watchByReturnId,
    TResult Function(int productId)? loadByProductId,
    TResult Function(int saleItemId)? loadBySaleItemId,
    TResult Function(
            int returnId,
            int saleItemId,
            int productId,
            int? productUnitId,
            String productName,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            String baseUnit,
            double unitPrice,
            double originalQuantity,
            double originalBaseQuantity,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            bool addedToStock,
            String? reason,
            String? notes)?
        add,
    TResult Function(
            int itemId,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            double unitPrice,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            String? reason,
            String? notes)?
        update,
    TResult Function(int itemId)? delete,
    TResult Function(int returnId)? deleteAll,
    TResult Function(int saleItemId, int saleId)?
        loadPreviouslyReturnedQuantity,
    TResult Function(int saleItemId, int saleId, double originalQuantity)?
        loadAvailableQuantity,
    TResult Function(int returnId)? loadStatistics,
    TResult Function(List<ReturnItemEntity> items)? streamUpdated,
    TResult Function(String message)? streamFailed,
    TResult Function()? clearMessage,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturnItems() when loadAll != null:
        return loadAll();
      case LoadReturnItemById() when loadById != null:
        return loadById(_that.id);
      case LoadReturnItemsByReturnId() when loadByReturnId != null:
        return loadByReturnId(_that.returnId);
      case WatchReturnItemsByReturnId() when watchByReturnId != null:
        return watchByReturnId(_that.returnId);
      case LoadReturnItemsByProductId() when loadByProductId != null:
        return loadByProductId(_that.productId);
      case LoadReturnItemsBySaleItemId() when loadBySaleItemId != null:
        return loadBySaleItemId(_that.saleItemId);
      case AddReturnItemEvent() when add != null:
        return add(
            _that.returnId,
            _that.saleItemId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.baseUnit,
            _that.unitPrice,
            _that.originalQuantity,
            _that.originalBaseQuantity,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.addedToStock,
            _that.reason,
            _that.notes);
      case UpdateReturnItemEvent() when update != null:
        return update(
            _that.itemId,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitPrice,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.reason,
            _that.notes);
      case DeleteReturnItemEvent() when delete != null:
        return delete(_that.itemId);
      case DeleteAllReturnItemsEvent() when deleteAll != null:
        return deleteAll(_that.returnId);
      case LoadPreviouslyReturnedQuantity()
          when loadPreviouslyReturnedQuantity != null:
        return loadPreviouslyReturnedQuantity(_that.saleItemId, _that.saleId);
      case LoadAvailableReturnQuantity() when loadAvailableQuantity != null:
        return loadAvailableQuantity(
            _that.saleItemId, _that.saleId, _that.originalQuantity);
      case LoadReturnItemsStatistics() when loadStatistics != null:
        return loadStatistics(_that.returnId);
      case ReturnItemsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.items);
      case ReturnItemsStreamFailed() when streamFailed != null:
        return streamFailed(_that.message);
      case ClearReturnItemsMessage() when clearMessage != null:
        return clearMessage();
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
    required TResult Function(int returnId) loadByReturnId,
    required TResult Function(int returnId) watchByReturnId,
    required TResult Function(int productId) loadByProductId,
    required TResult Function(int saleItemId) loadBySaleItemId,
    required TResult Function(
            int returnId,
            int saleItemId,
            int productId,
            int? productUnitId,
            String productName,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            String baseUnit,
            double unitPrice,
            double originalQuantity,
            double originalBaseQuantity,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            bool addedToStock,
            String? reason,
            String? notes)
        add,
    required TResult Function(
            int itemId,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            double unitPrice,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            String? reason,
            String? notes)
        update,
    required TResult Function(int itemId) delete,
    required TResult Function(int returnId) deleteAll,
    required TResult Function(int saleItemId, int saleId)
        loadPreviouslyReturnedQuantity,
    required TResult Function(
            int saleItemId, int saleId, double originalQuantity)
        loadAvailableQuantity,
    required TResult Function(int returnId) loadStatistics,
    required TResult Function(List<ReturnItemEntity> items) streamUpdated,
    required TResult Function(String message) streamFailed,
    required TResult Function() clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturnItems():
        return loadAll();
      case LoadReturnItemById():
        return loadById(_that.id);
      case LoadReturnItemsByReturnId():
        return loadByReturnId(_that.returnId);
      case WatchReturnItemsByReturnId():
        return watchByReturnId(_that.returnId);
      case LoadReturnItemsByProductId():
        return loadByProductId(_that.productId);
      case LoadReturnItemsBySaleItemId():
        return loadBySaleItemId(_that.saleItemId);
      case AddReturnItemEvent():
        return add(
            _that.returnId,
            _that.saleItemId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.baseUnit,
            _that.unitPrice,
            _that.originalQuantity,
            _that.originalBaseQuantity,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.addedToStock,
            _that.reason,
            _that.notes);
      case UpdateReturnItemEvent():
        return update(
            _that.itemId,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitPrice,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.reason,
            _that.notes);
      case DeleteReturnItemEvent():
        return delete(_that.itemId);
      case DeleteAllReturnItemsEvent():
        return deleteAll(_that.returnId);
      case LoadPreviouslyReturnedQuantity():
        return loadPreviouslyReturnedQuantity(_that.saleItemId, _that.saleId);
      case LoadAvailableReturnQuantity():
        return loadAvailableQuantity(
            _that.saleItemId, _that.saleId, _that.originalQuantity);
      case LoadReturnItemsStatistics():
        return loadStatistics(_that.returnId);
      case ReturnItemsStreamUpdated():
        return streamUpdated(_that.items);
      case ReturnItemsStreamFailed():
        return streamFailed(_that.message);
      case ClearReturnItemsMessage():
        return clearMessage();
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
    TResult? Function(int returnId)? loadByReturnId,
    TResult? Function(int returnId)? watchByReturnId,
    TResult? Function(int productId)? loadByProductId,
    TResult? Function(int saleItemId)? loadBySaleItemId,
    TResult? Function(
            int returnId,
            int saleItemId,
            int productId,
            int? productUnitId,
            String productName,
            String unitName,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            String baseUnit,
            double unitPrice,
            double originalQuantity,
            double originalBaseQuantity,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            bool addedToStock,
            String? reason,
            String? notes)?
        add,
    TResult? Function(
            int itemId,
            double quantity,
            double conversionFactor,
            double baseQuantity,
            double unitPrice,
            double discountPercentage,
            double discountAmount,
            double taxPercentage,
            double taxAmount,
            double subtotal,
            double totalAmount,
            String itemCondition,
            String inventoryDisposition,
            String? reason,
            String? notes)?
        update,
    TResult? Function(int itemId)? delete,
    TResult? Function(int returnId)? deleteAll,
    TResult? Function(int saleItemId, int saleId)?
        loadPreviouslyReturnedQuantity,
    TResult? Function(int saleItemId, int saleId, double originalQuantity)?
        loadAvailableQuantity,
    TResult? Function(int returnId)? loadStatistics,
    TResult? Function(List<ReturnItemEntity> items)? streamUpdated,
    TResult? Function(String message)? streamFailed,
    TResult? Function()? clearMessage,
  }) {
    final _that = this;
    switch (_that) {
      case LoadAllReturnItems() when loadAll != null:
        return loadAll();
      case LoadReturnItemById() when loadById != null:
        return loadById(_that.id);
      case LoadReturnItemsByReturnId() when loadByReturnId != null:
        return loadByReturnId(_that.returnId);
      case WatchReturnItemsByReturnId() when watchByReturnId != null:
        return watchByReturnId(_that.returnId);
      case LoadReturnItemsByProductId() when loadByProductId != null:
        return loadByProductId(_that.productId);
      case LoadReturnItemsBySaleItemId() when loadBySaleItemId != null:
        return loadBySaleItemId(_that.saleItemId);
      case AddReturnItemEvent() when add != null:
        return add(
            _that.returnId,
            _that.saleItemId,
            _that.productId,
            _that.productUnitId,
            _that.productName,
            _that.unitName,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.baseUnit,
            _that.unitPrice,
            _that.originalQuantity,
            _that.originalBaseQuantity,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.addedToStock,
            _that.reason,
            _that.notes);
      case UpdateReturnItemEvent() when update != null:
        return update(
            _that.itemId,
            _that.quantity,
            _that.conversionFactor,
            _that.baseQuantity,
            _that.unitPrice,
            _that.discountPercentage,
            _that.discountAmount,
            _that.taxPercentage,
            _that.taxAmount,
            _that.subtotal,
            _that.totalAmount,
            _that.itemCondition,
            _that.inventoryDisposition,
            _that.reason,
            _that.notes);
      case DeleteReturnItemEvent() when delete != null:
        return delete(_that.itemId);
      case DeleteAllReturnItemsEvent() when deleteAll != null:
        return deleteAll(_that.returnId);
      case LoadPreviouslyReturnedQuantity()
          when loadPreviouslyReturnedQuantity != null:
        return loadPreviouslyReturnedQuantity(_that.saleItemId, _that.saleId);
      case LoadAvailableReturnQuantity() when loadAvailableQuantity != null:
        return loadAvailableQuantity(
            _that.saleItemId, _that.saleId, _that.originalQuantity);
      case LoadReturnItemsStatistics() when loadStatistics != null:
        return loadStatistics(_that.returnId);
      case ReturnItemsStreamUpdated() when streamUpdated != null:
        return streamUpdated(_that.items);
      case ReturnItemsStreamFailed() when streamFailed != null:
        return streamFailed(_that.message);
      case ClearReturnItemsMessage() when clearMessage != null:
        return clearMessage();
      case _:
        return null;
    }
  }
}

/// @nodoc

class LoadAllReturnItems implements ReturnItemsEvent {
  const LoadAllReturnItems();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is LoadAllReturnItems);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnItemsEvent.loadAll()';
  }
}

/// @nodoc

class LoadReturnItemById implements ReturnItemsEvent {
  const LoadReturnItemById({required this.id});

  final int id;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnItemByIdCopyWith<LoadReturnItemById> get copyWith =>
      _$LoadReturnItemByIdCopyWithImpl<LoadReturnItemById>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnItemById &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'ReturnItemsEvent.loadById(id: $id)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnItemByIdCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $LoadReturnItemByIdCopyWith(
          LoadReturnItemById value, $Res Function(LoadReturnItemById) _then) =
      _$LoadReturnItemByIdCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$LoadReturnItemByIdCopyWithImpl<$Res>
    implements $LoadReturnItemByIdCopyWith<$Res> {
  _$LoadReturnItemByIdCopyWithImpl(this._self, this._then);

  final LoadReturnItemById _self;
  final $Res Function(LoadReturnItemById) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(LoadReturnItemById(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadReturnItemsByReturnId implements ReturnItemsEvent {
  const LoadReturnItemsByReturnId({required this.returnId});

  final int returnId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnItemsByReturnIdCopyWith<LoadReturnItemsByReturnId> get copyWith =>
      _$LoadReturnItemsByReturnIdCopyWithImpl<LoadReturnItemsByReturnId>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnItemsByReturnId &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId);

  @override
  String toString() {
    return 'ReturnItemsEvent.loadByReturnId(returnId: $returnId)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnItemsByReturnIdCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $LoadReturnItemsByReturnIdCopyWith(LoadReturnItemsByReturnId value,
          $Res Function(LoadReturnItemsByReturnId) _then) =
      _$LoadReturnItemsByReturnIdCopyWithImpl;
  @useResult
  $Res call({int returnId});
}

/// @nodoc
class _$LoadReturnItemsByReturnIdCopyWithImpl<$Res>
    implements $LoadReturnItemsByReturnIdCopyWith<$Res> {
  _$LoadReturnItemsByReturnIdCopyWithImpl(this._self, this._then);

  final LoadReturnItemsByReturnId _self;
  final $Res Function(LoadReturnItemsByReturnId) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
  }) {
    return _then(LoadReturnItemsByReturnId(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class WatchReturnItemsByReturnId implements ReturnItemsEvent {
  const WatchReturnItemsByReturnId({required this.returnId});

  final int returnId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $WatchReturnItemsByReturnIdCopyWith<WatchReturnItemsByReturnId>
      get copyWith =>
          _$WatchReturnItemsByReturnIdCopyWithImpl<WatchReturnItemsByReturnId>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is WatchReturnItemsByReturnId &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId);

  @override
  String toString() {
    return 'ReturnItemsEvent.watchByReturnId(returnId: $returnId)';
  }
}

/// @nodoc
abstract mixin class $WatchReturnItemsByReturnIdCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $WatchReturnItemsByReturnIdCopyWith(WatchReturnItemsByReturnId value,
          $Res Function(WatchReturnItemsByReturnId) _then) =
      _$WatchReturnItemsByReturnIdCopyWithImpl;
  @useResult
  $Res call({int returnId});
}

/// @nodoc
class _$WatchReturnItemsByReturnIdCopyWithImpl<$Res>
    implements $WatchReturnItemsByReturnIdCopyWith<$Res> {
  _$WatchReturnItemsByReturnIdCopyWithImpl(this._self, this._then);

  final WatchReturnItemsByReturnId _self;
  final $Res Function(WatchReturnItemsByReturnId) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
  }) {
    return _then(WatchReturnItemsByReturnId(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadReturnItemsByProductId implements ReturnItemsEvent {
  const LoadReturnItemsByProductId({required this.productId});

  final int productId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnItemsByProductIdCopyWith<LoadReturnItemsByProductId>
      get copyWith =>
          _$LoadReturnItemsByProductIdCopyWithImpl<LoadReturnItemsByProductId>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnItemsByProductId &&
            (identical(other.productId, productId) ||
                other.productId == productId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, productId);

  @override
  String toString() {
    return 'ReturnItemsEvent.loadByProductId(productId: $productId)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnItemsByProductIdCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $LoadReturnItemsByProductIdCopyWith(LoadReturnItemsByProductId value,
          $Res Function(LoadReturnItemsByProductId) _then) =
      _$LoadReturnItemsByProductIdCopyWithImpl;
  @useResult
  $Res call({int productId});
}

/// @nodoc
class _$LoadReturnItemsByProductIdCopyWithImpl<$Res>
    implements $LoadReturnItemsByProductIdCopyWith<$Res> {
  _$LoadReturnItemsByProductIdCopyWithImpl(this._self, this._then);

  final LoadReturnItemsByProductId _self;
  final $Res Function(LoadReturnItemsByProductId) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? productId = null,
  }) {
    return _then(LoadReturnItemsByProductId(
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadReturnItemsBySaleItemId implements ReturnItemsEvent {
  const LoadReturnItemsBySaleItemId({required this.saleItemId});

  final int saleItemId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnItemsBySaleItemIdCopyWith<LoadReturnItemsBySaleItemId>
      get copyWith => _$LoadReturnItemsBySaleItemIdCopyWithImpl<
          LoadReturnItemsBySaleItemId>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnItemsBySaleItemId &&
            (identical(other.saleItemId, saleItemId) ||
                other.saleItemId == saleItemId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleItemId);

  @override
  String toString() {
    return 'ReturnItemsEvent.loadBySaleItemId(saleItemId: $saleItemId)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnItemsBySaleItemIdCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $LoadReturnItemsBySaleItemIdCopyWith(
          LoadReturnItemsBySaleItemId value,
          $Res Function(LoadReturnItemsBySaleItemId) _then) =
      _$LoadReturnItemsBySaleItemIdCopyWithImpl;
  @useResult
  $Res call({int saleItemId});
}

/// @nodoc
class _$LoadReturnItemsBySaleItemIdCopyWithImpl<$Res>
    implements $LoadReturnItemsBySaleItemIdCopyWith<$Res> {
  _$LoadReturnItemsBySaleItemIdCopyWithImpl(this._self, this._then);

  final LoadReturnItemsBySaleItemId _self;
  final $Res Function(LoadReturnItemsBySaleItemId) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleItemId = null,
  }) {
    return _then(LoadReturnItemsBySaleItemId(
      saleItemId: null == saleItemId
          ? _self.saleItemId
          : saleItemId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class AddReturnItemEvent implements ReturnItemsEvent {
  const AddReturnItemEvent(
      {required this.returnId,
      required this.saleItemId,
      required this.productId,
      this.productUnitId,
      required this.productName,
      required this.unitName,
      required this.quantity,
      required this.conversionFactor,
      required this.baseQuantity,
      required this.baseUnit,
      required this.unitPrice,
      required this.originalQuantity,
      required this.originalBaseQuantity,
      this.discountPercentage = 0,
      this.discountAmount = 0,
      this.taxPercentage = 0,
      this.taxAmount = 0,
      required this.subtotal,
      required this.totalAmount,
      this.itemCondition = 'good',
      this.inventoryDisposition = 'restock',
      this.addedToStock = false,
      this.reason,
      this.notes});

  final int returnId;
  final int saleItemId;
  final int productId;
  final int? productUnitId;
  final String productName;
  final String unitName;
  final double quantity;
  final double conversionFactor;
  final double baseQuantity;
  final String baseUnit;
  final double unitPrice;
  final double originalQuantity;
  final double originalBaseQuantity;
  @JsonKey()
  final double discountPercentage;
  @JsonKey()
  final double discountAmount;
  @JsonKey()
  final double taxPercentage;
  @JsonKey()
  final double taxAmount;
  final double subtotal;
  final double totalAmount;
  @JsonKey()
  final String itemCondition;
  @JsonKey()
  final String inventoryDisposition;
  @JsonKey()
  final bool addedToStock;
  final String? reason;
  final String? notes;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AddReturnItemEventCopyWith<AddReturnItemEvent> get copyWith =>
      _$AddReturnItemEventCopyWithImpl<AddReturnItemEvent>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AddReturnItemEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId) &&
            (identical(other.saleItemId, saleItemId) ||
                other.saleItemId == saleItemId) &&
            (identical(other.productId, productId) ||
                other.productId == productId) &&
            (identical(other.productUnitId, productUnitId) ||
                other.productUnitId == productUnitId) &&
            (identical(other.productName, productName) ||
                other.productName == productName) &&
            (identical(other.unitName, unitName) ||
                other.unitName == unitName) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.baseUnit, baseUnit) ||
                other.baseUnit == baseUnit) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.originalQuantity, originalQuantity) ||
                other.originalQuantity == originalQuantity) &&
            (identical(other.originalBaseQuantity, originalBaseQuantity) ||
                other.originalBaseQuantity == originalBaseQuantity) &&
            (identical(other.discountPercentage, discountPercentage) ||
                other.discountPercentage == discountPercentage) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxPercentage, taxPercentage) ||
                other.taxPercentage == taxPercentage) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.itemCondition, itemCondition) ||
                other.itemCondition == itemCondition) &&
            (identical(other.inventoryDisposition, inventoryDisposition) ||
                other.inventoryDisposition == inventoryDisposition) &&
            (identical(other.addedToStock, addedToStock) ||
                other.addedToStock == addedToStock) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        returnId,
        saleItemId,
        productId,
        productUnitId,
        productName,
        unitName,
        quantity,
        conversionFactor,
        baseQuantity,
        baseUnit,
        unitPrice,
        originalQuantity,
        originalBaseQuantity,
        discountPercentage,
        discountAmount,
        taxPercentage,
        taxAmount,
        subtotal,
        totalAmount,
        itemCondition,
        inventoryDisposition,
        addedToStock,
        reason,
        notes
      ]);

  @override
  String toString() {
    return 'ReturnItemsEvent.add(returnId: $returnId, saleItemId: $saleItemId, productId: $productId, productUnitId: $productUnitId, productName: $productName, unitName: $unitName, quantity: $quantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, baseUnit: $baseUnit, unitPrice: $unitPrice, originalQuantity: $originalQuantity, originalBaseQuantity: $originalBaseQuantity, discountPercentage: $discountPercentage, discountAmount: $discountAmount, taxPercentage: $taxPercentage, taxAmount: $taxAmount, subtotal: $subtotal, totalAmount: $totalAmount, itemCondition: $itemCondition, inventoryDisposition: $inventoryDisposition, addedToStock: $addedToStock, reason: $reason, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $AddReturnItemEventCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $AddReturnItemEventCopyWith(
          AddReturnItemEvent value, $Res Function(AddReturnItemEvent) _then) =
      _$AddReturnItemEventCopyWithImpl;
  @useResult
  $Res call(
      {int returnId,
      int saleItemId,
      int productId,
      int? productUnitId,
      String productName,
      String unitName,
      double quantity,
      double conversionFactor,
      double baseQuantity,
      String baseUnit,
      double unitPrice,
      double originalQuantity,
      double originalBaseQuantity,
      double discountPercentage,
      double discountAmount,
      double taxPercentage,
      double taxAmount,
      double subtotal,
      double totalAmount,
      String itemCondition,
      String inventoryDisposition,
      bool addedToStock,
      String? reason,
      String? notes});
}

/// @nodoc
class _$AddReturnItemEventCopyWithImpl<$Res>
    implements $AddReturnItemEventCopyWith<$Res> {
  _$AddReturnItemEventCopyWithImpl(this._self, this._then);

  final AddReturnItemEvent _self;
  final $Res Function(AddReturnItemEvent) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
    Object? saleItemId = null,
    Object? productId = null,
    Object? productUnitId = freezed,
    Object? productName = null,
    Object? unitName = null,
    Object? quantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? baseUnit = null,
    Object? unitPrice = null,
    Object? originalQuantity = null,
    Object? originalBaseQuantity = null,
    Object? discountPercentage = null,
    Object? discountAmount = null,
    Object? taxPercentage = null,
    Object? taxAmount = null,
    Object? subtotal = null,
    Object? totalAmount = null,
    Object? itemCondition = null,
    Object? inventoryDisposition = null,
    Object? addedToStock = null,
    Object? reason = freezed,
    Object? notes = freezed,
  }) {
    return _then(AddReturnItemEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
      saleItemId: null == saleItemId
          ? _self.saleItemId
          : saleItemId // ignore: cast_nullable_to_non_nullable
              as int,
      productId: null == productId
          ? _self.productId
          : productId // ignore: cast_nullable_to_non_nullable
              as int,
      productUnitId: freezed == productUnitId
          ? _self.productUnitId
          : productUnitId // ignore: cast_nullable_to_non_nullable
              as int?,
      productName: null == productName
          ? _self.productName
          : productName // ignore: cast_nullable_to_non_nullable
              as String,
      unitName: null == unitName
          ? _self.unitName
          : unitName // ignore: cast_nullable_to_non_nullable
              as String,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      baseQuantity: null == baseQuantity
          ? _self.baseQuantity
          : baseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      baseUnit: null == baseUnit
          ? _self.baseUnit
          : baseUnit // ignore: cast_nullable_to_non_nullable
              as String,
      unitPrice: null == unitPrice
          ? _self.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      originalQuantity: null == originalQuantity
          ? _self.originalQuantity
          : originalQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      originalBaseQuantity: null == originalBaseQuantity
          ? _self.originalBaseQuantity
          : originalBaseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      discountPercentage: null == discountPercentage
          ? _self.discountPercentage
          : discountPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxPercentage: null == taxPercentage
          ? _self.taxPercentage
          : taxPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      itemCondition: null == itemCondition
          ? _self.itemCondition
          : itemCondition // ignore: cast_nullable_to_non_nullable
              as String,
      inventoryDisposition: null == inventoryDisposition
          ? _self.inventoryDisposition
          : inventoryDisposition // ignore: cast_nullable_to_non_nullable
              as String,
      addedToStock: null == addedToStock
          ? _self.addedToStock
          : addedToStock // ignore: cast_nullable_to_non_nullable
              as bool,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class UpdateReturnItemEvent implements ReturnItemsEvent {
  const UpdateReturnItemEvent(
      {required this.itemId,
      required this.quantity,
      required this.conversionFactor,
      required this.baseQuantity,
      required this.unitPrice,
      required this.discountPercentage,
      required this.discountAmount,
      required this.taxPercentage,
      required this.taxAmount,
      required this.subtotal,
      required this.totalAmount,
      required this.itemCondition,
      required this.inventoryDisposition,
      this.reason,
      this.notes});

  final int itemId;
  final double quantity;
  final double conversionFactor;
  final double baseQuantity;
  final double unitPrice;
  final double discountPercentage;
  final double discountAmount;
  final double taxPercentage;
  final double taxAmount;
  final double subtotal;
  final double totalAmount;
  final String itemCondition;
  final String inventoryDisposition;
  final String? reason;
  final String? notes;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdateReturnItemEventCopyWith<UpdateReturnItemEvent> get copyWith =>
      _$UpdateReturnItemEventCopyWithImpl<UpdateReturnItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateReturnItemEvent &&
            (identical(other.itemId, itemId) || other.itemId == itemId) &&
            (identical(other.quantity, quantity) ||
                other.quantity == quantity) &&
            (identical(other.conversionFactor, conversionFactor) ||
                other.conversionFactor == conversionFactor) &&
            (identical(other.baseQuantity, baseQuantity) ||
                other.baseQuantity == baseQuantity) &&
            (identical(other.unitPrice, unitPrice) ||
                other.unitPrice == unitPrice) &&
            (identical(other.discountPercentage, discountPercentage) ||
                other.discountPercentage == discountPercentage) &&
            (identical(other.discountAmount, discountAmount) ||
                other.discountAmount == discountAmount) &&
            (identical(other.taxPercentage, taxPercentage) ||
                other.taxPercentage == taxPercentage) &&
            (identical(other.taxAmount, taxAmount) ||
                other.taxAmount == taxAmount) &&
            (identical(other.subtotal, subtotal) ||
                other.subtotal == subtotal) &&
            (identical(other.totalAmount, totalAmount) ||
                other.totalAmount == totalAmount) &&
            (identical(other.itemCondition, itemCondition) ||
                other.itemCondition == itemCondition) &&
            (identical(other.inventoryDisposition, inventoryDisposition) ||
                other.inventoryDisposition == inventoryDisposition) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.notes, notes) || other.notes == notes));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      itemId,
      quantity,
      conversionFactor,
      baseQuantity,
      unitPrice,
      discountPercentage,
      discountAmount,
      taxPercentage,
      taxAmount,
      subtotal,
      totalAmount,
      itemCondition,
      inventoryDisposition,
      reason,
      notes);

  @override
  String toString() {
    return 'ReturnItemsEvent.update(itemId: $itemId, quantity: $quantity, conversionFactor: $conversionFactor, baseQuantity: $baseQuantity, unitPrice: $unitPrice, discountPercentage: $discountPercentage, discountAmount: $discountAmount, taxPercentage: $taxPercentage, taxAmount: $taxAmount, subtotal: $subtotal, totalAmount: $totalAmount, itemCondition: $itemCondition, inventoryDisposition: $inventoryDisposition, reason: $reason, notes: $notes)';
  }
}

/// @nodoc
abstract mixin class $UpdateReturnItemEventCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $UpdateReturnItemEventCopyWith(UpdateReturnItemEvent value,
          $Res Function(UpdateReturnItemEvent) _then) =
      _$UpdateReturnItemEventCopyWithImpl;
  @useResult
  $Res call(
      {int itemId,
      double quantity,
      double conversionFactor,
      double baseQuantity,
      double unitPrice,
      double discountPercentage,
      double discountAmount,
      double taxPercentage,
      double taxAmount,
      double subtotal,
      double totalAmount,
      String itemCondition,
      String inventoryDisposition,
      String? reason,
      String? notes});
}

/// @nodoc
class _$UpdateReturnItemEventCopyWithImpl<$Res>
    implements $UpdateReturnItemEventCopyWith<$Res> {
  _$UpdateReturnItemEventCopyWithImpl(this._self, this._then);

  final UpdateReturnItemEvent _self;
  final $Res Function(UpdateReturnItemEvent) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemId = null,
    Object? quantity = null,
    Object? conversionFactor = null,
    Object? baseQuantity = null,
    Object? unitPrice = null,
    Object? discountPercentage = null,
    Object? discountAmount = null,
    Object? taxPercentage = null,
    Object? taxAmount = null,
    Object? subtotal = null,
    Object? totalAmount = null,
    Object? itemCondition = null,
    Object? inventoryDisposition = null,
    Object? reason = freezed,
    Object? notes = freezed,
  }) {
    return _then(UpdateReturnItemEvent(
      itemId: null == itemId
          ? _self.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
      quantity: null == quantity
          ? _self.quantity
          : quantity // ignore: cast_nullable_to_non_nullable
              as double,
      conversionFactor: null == conversionFactor
          ? _self.conversionFactor
          : conversionFactor // ignore: cast_nullable_to_non_nullable
              as double,
      baseQuantity: null == baseQuantity
          ? _self.baseQuantity
          : baseQuantity // ignore: cast_nullable_to_non_nullable
              as double,
      unitPrice: null == unitPrice
          ? _self.unitPrice
          : unitPrice // ignore: cast_nullable_to_non_nullable
              as double,
      discountPercentage: null == discountPercentage
          ? _self.discountPercentage
          : discountPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      discountAmount: null == discountAmount
          ? _self.discountAmount
          : discountAmount // ignore: cast_nullable_to_non_nullable
              as double,
      taxPercentage: null == taxPercentage
          ? _self.taxPercentage
          : taxPercentage // ignore: cast_nullable_to_non_nullable
              as double,
      taxAmount: null == taxAmount
          ? _self.taxAmount
          : taxAmount // ignore: cast_nullable_to_non_nullable
              as double,
      subtotal: null == subtotal
          ? _self.subtotal
          : subtotal // ignore: cast_nullable_to_non_nullable
              as double,
      totalAmount: null == totalAmount
          ? _self.totalAmount
          : totalAmount // ignore: cast_nullable_to_non_nullable
              as double,
      itemCondition: null == itemCondition
          ? _self.itemCondition
          : itemCondition // ignore: cast_nullable_to_non_nullable
              as String,
      inventoryDisposition: null == inventoryDisposition
          ? _self.inventoryDisposition
          : inventoryDisposition // ignore: cast_nullable_to_non_nullable
              as String,
      reason: freezed == reason
          ? _self.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String?,
      notes: freezed == notes
          ? _self.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class DeleteReturnItemEvent implements ReturnItemsEvent {
  const DeleteReturnItemEvent({required this.itemId});

  final int itemId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteReturnItemEventCopyWith<DeleteReturnItemEvent> get copyWith =>
      _$DeleteReturnItemEventCopyWithImpl<DeleteReturnItemEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteReturnItemEvent &&
            (identical(other.itemId, itemId) || other.itemId == itemId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, itemId);

  @override
  String toString() {
    return 'ReturnItemsEvent.delete(itemId: $itemId)';
  }
}

/// @nodoc
abstract mixin class $DeleteReturnItemEventCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $DeleteReturnItemEventCopyWith(DeleteReturnItemEvent value,
          $Res Function(DeleteReturnItemEvent) _then) =
      _$DeleteReturnItemEventCopyWithImpl;
  @useResult
  $Res call({int itemId});
}

/// @nodoc
class _$DeleteReturnItemEventCopyWithImpl<$Res>
    implements $DeleteReturnItemEventCopyWith<$Res> {
  _$DeleteReturnItemEventCopyWithImpl(this._self, this._then);

  final DeleteReturnItemEvent _self;
  final $Res Function(DeleteReturnItemEvent) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? itemId = null,
  }) {
    return _then(DeleteReturnItemEvent(
      itemId: null == itemId
          ? _self.itemId
          : itemId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class DeleteAllReturnItemsEvent implements ReturnItemsEvent {
  const DeleteAllReturnItemsEvent({required this.returnId});

  final int returnId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeleteAllReturnItemsEventCopyWith<DeleteAllReturnItemsEvent> get copyWith =>
      _$DeleteAllReturnItemsEventCopyWithImpl<DeleteAllReturnItemsEvent>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteAllReturnItemsEvent &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId);

  @override
  String toString() {
    return 'ReturnItemsEvent.deleteAll(returnId: $returnId)';
  }
}

/// @nodoc
abstract mixin class $DeleteAllReturnItemsEventCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $DeleteAllReturnItemsEventCopyWith(DeleteAllReturnItemsEvent value,
          $Res Function(DeleteAllReturnItemsEvent) _then) =
      _$DeleteAllReturnItemsEventCopyWithImpl;
  @useResult
  $Res call({int returnId});
}

/// @nodoc
class _$DeleteAllReturnItemsEventCopyWithImpl<$Res>
    implements $DeleteAllReturnItemsEventCopyWith<$Res> {
  _$DeleteAllReturnItemsEventCopyWithImpl(this._self, this._then);

  final DeleteAllReturnItemsEvent _self;
  final $Res Function(DeleteAllReturnItemsEvent) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
  }) {
    return _then(DeleteAllReturnItemsEvent(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadPreviouslyReturnedQuantity implements ReturnItemsEvent {
  const LoadPreviouslyReturnedQuantity(
      {required this.saleItemId, required this.saleId});

  final int saleItemId;
  final int saleId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadPreviouslyReturnedQuantityCopyWith<LoadPreviouslyReturnedQuantity>
      get copyWith => _$LoadPreviouslyReturnedQuantityCopyWithImpl<
          LoadPreviouslyReturnedQuantity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadPreviouslyReturnedQuantity &&
            (identical(other.saleItemId, saleItemId) ||
                other.saleItemId == saleItemId) &&
            (identical(other.saleId, saleId) || other.saleId == saleId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, saleItemId, saleId);

  @override
  String toString() {
    return 'ReturnItemsEvent.loadPreviouslyReturnedQuantity(saleItemId: $saleItemId, saleId: $saleId)';
  }
}

/// @nodoc
abstract mixin class $LoadPreviouslyReturnedQuantityCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $LoadPreviouslyReturnedQuantityCopyWith(
          LoadPreviouslyReturnedQuantity value,
          $Res Function(LoadPreviouslyReturnedQuantity) _then) =
      _$LoadPreviouslyReturnedQuantityCopyWithImpl;
  @useResult
  $Res call({int saleItemId, int saleId});
}

/// @nodoc
class _$LoadPreviouslyReturnedQuantityCopyWithImpl<$Res>
    implements $LoadPreviouslyReturnedQuantityCopyWith<$Res> {
  _$LoadPreviouslyReturnedQuantityCopyWithImpl(this._self, this._then);

  final LoadPreviouslyReturnedQuantity _self;
  final $Res Function(LoadPreviouslyReturnedQuantity) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleItemId = null,
    Object? saleId = null,
  }) {
    return _then(LoadPreviouslyReturnedQuantity(
      saleItemId: null == saleItemId
          ? _self.saleItemId
          : saleItemId // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class LoadAvailableReturnQuantity implements ReturnItemsEvent {
  const LoadAvailableReturnQuantity(
      {required this.saleItemId,
      required this.saleId,
      required this.originalQuantity});

  final int saleItemId;
  final int saleId;
  final double originalQuantity;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadAvailableReturnQuantityCopyWith<LoadAvailableReturnQuantity>
      get copyWith => _$LoadAvailableReturnQuantityCopyWithImpl<
          LoadAvailableReturnQuantity>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadAvailableReturnQuantity &&
            (identical(other.saleItemId, saleItemId) ||
                other.saleItemId == saleItemId) &&
            (identical(other.saleId, saleId) || other.saleId == saleId) &&
            (identical(other.originalQuantity, originalQuantity) ||
                other.originalQuantity == originalQuantity));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, saleItemId, saleId, originalQuantity);

  @override
  String toString() {
    return 'ReturnItemsEvent.loadAvailableQuantity(saleItemId: $saleItemId, saleId: $saleId, originalQuantity: $originalQuantity)';
  }
}

/// @nodoc
abstract mixin class $LoadAvailableReturnQuantityCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $LoadAvailableReturnQuantityCopyWith(
          LoadAvailableReturnQuantity value,
          $Res Function(LoadAvailableReturnQuantity) _then) =
      _$LoadAvailableReturnQuantityCopyWithImpl;
  @useResult
  $Res call({int saleItemId, int saleId, double originalQuantity});
}

/// @nodoc
class _$LoadAvailableReturnQuantityCopyWithImpl<$Res>
    implements $LoadAvailableReturnQuantityCopyWith<$Res> {
  _$LoadAvailableReturnQuantityCopyWithImpl(this._self, this._then);

  final LoadAvailableReturnQuantity _self;
  final $Res Function(LoadAvailableReturnQuantity) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saleItemId = null,
    Object? saleId = null,
    Object? originalQuantity = null,
  }) {
    return _then(LoadAvailableReturnQuantity(
      saleItemId: null == saleItemId
          ? _self.saleItemId
          : saleItemId // ignore: cast_nullable_to_non_nullable
              as int,
      saleId: null == saleId
          ? _self.saleId
          : saleId // ignore: cast_nullable_to_non_nullable
              as int,
      originalQuantity: null == originalQuantity
          ? _self.originalQuantity
          : originalQuantity // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc

class LoadReturnItemsStatistics implements ReturnItemsEvent {
  const LoadReturnItemsStatistics({required this.returnId});

  final int returnId;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LoadReturnItemsStatisticsCopyWith<LoadReturnItemsStatistics> get copyWith =>
      _$LoadReturnItemsStatisticsCopyWithImpl<LoadReturnItemsStatistics>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LoadReturnItemsStatistics &&
            (identical(other.returnId, returnId) ||
                other.returnId == returnId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, returnId);

  @override
  String toString() {
    return 'ReturnItemsEvent.loadStatistics(returnId: $returnId)';
  }
}

/// @nodoc
abstract mixin class $LoadReturnItemsStatisticsCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $LoadReturnItemsStatisticsCopyWith(LoadReturnItemsStatistics value,
          $Res Function(LoadReturnItemsStatistics) _then) =
      _$LoadReturnItemsStatisticsCopyWithImpl;
  @useResult
  $Res call({int returnId});
}

/// @nodoc
class _$LoadReturnItemsStatisticsCopyWithImpl<$Res>
    implements $LoadReturnItemsStatisticsCopyWith<$Res> {
  _$LoadReturnItemsStatisticsCopyWithImpl(this._self, this._then);

  final LoadReturnItemsStatistics _self;
  final $Res Function(LoadReturnItemsStatistics) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? returnId = null,
  }) {
    return _then(LoadReturnItemsStatistics(
      returnId: null == returnId
          ? _self.returnId
          : returnId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class ReturnItemsStreamUpdated implements ReturnItemsEvent {
  const ReturnItemsStreamUpdated({required final List<ReturnItemEntity> items})
      : _items = items;

  final List<ReturnItemEntity> _items;
  List<ReturnItemEntity> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnItemsStreamUpdatedCopyWith<ReturnItemsStreamUpdated> get copyWith =>
      _$ReturnItemsStreamUpdatedCopyWithImpl<ReturnItemsStreamUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnItemsStreamUpdated &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'ReturnItemsEvent.streamUpdated(items: $items)';
  }
}

/// @nodoc
abstract mixin class $ReturnItemsStreamUpdatedCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $ReturnItemsStreamUpdatedCopyWith(ReturnItemsStreamUpdated value,
          $Res Function(ReturnItemsStreamUpdated) _then) =
      _$ReturnItemsStreamUpdatedCopyWithImpl;
  @useResult
  $Res call({List<ReturnItemEntity> items});
}

/// @nodoc
class _$ReturnItemsStreamUpdatedCopyWithImpl<$Res>
    implements $ReturnItemsStreamUpdatedCopyWith<$Res> {
  _$ReturnItemsStreamUpdatedCopyWithImpl(this._self, this._then);

  final ReturnItemsStreamUpdated _self;
  final $Res Function(ReturnItemsStreamUpdated) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(ReturnItemsStreamUpdated(
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<ReturnItemEntity>,
    ));
  }
}

/// @nodoc

class ReturnItemsStreamFailed implements ReturnItemsEvent {
  const ReturnItemsStreamFailed({required this.message});

  final String message;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReturnItemsStreamFailedCopyWith<ReturnItemsStreamFailed> get copyWith =>
      _$ReturnItemsStreamFailedCopyWithImpl<ReturnItemsStreamFailed>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReturnItemsStreamFailed &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'ReturnItemsEvent.streamFailed(message: $message)';
  }
}

/// @nodoc
abstract mixin class $ReturnItemsStreamFailedCopyWith<$Res>
    implements $ReturnItemsEventCopyWith<$Res> {
  factory $ReturnItemsStreamFailedCopyWith(ReturnItemsStreamFailed value,
          $Res Function(ReturnItemsStreamFailed) _then) =
      _$ReturnItemsStreamFailedCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$ReturnItemsStreamFailedCopyWithImpl<$Res>
    implements $ReturnItemsStreamFailedCopyWith<$Res> {
  _$ReturnItemsStreamFailedCopyWithImpl(this._self, this._then);

  final ReturnItemsStreamFailed _self;
  final $Res Function(ReturnItemsStreamFailed) _then;

  /// Create a copy of ReturnItemsEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(ReturnItemsStreamFailed(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class ClearReturnItemsMessage implements ReturnItemsEvent {
  const ClearReturnItemsMessage();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is ClearReturnItemsMessage);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ReturnItemsEvent.clearMessage()';
  }
}

// dart format on
