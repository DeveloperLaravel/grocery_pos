// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_order_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseOrderEvent {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is PurchaseOrderEvent);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseOrderEvent()';
  }
}

/// @nodoc
class $PurchaseOrderEventCopyWith<$Res> {
  $PurchaseOrderEventCopyWith(
      PurchaseOrderEvent _, $Res Function(PurchaseOrderEvent) __);
}

/// Adds pattern-matching-related methods to [PurchaseOrderEvent].
extension PurchaseOrderEventPatterns on PurchaseOrderEvent {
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
    TResult Function(PurchaseOrderLoadRequested value)? loadRequested,
    TResult Function(PurchaseOrderWatchRequested value)? watchRequested,
    TResult Function(PurchaseOrderGetByIdRequested value)? getByIdRequested,
    TResult Function(PurchaseOrderInsertRequested value)? insertRequested,
    TResult Function(PurchaseOrderUpdateRequested value)? updateRequested,
    TResult Function(PurchaseOrderDeleteRequested value)? deleteRequested,
    TResult Function(PurchaseOrderGetBySupplierRequested value)?
        getBySupplierRequested,
    TResult Function(PurchaseOrderWatchBySupplierRequested value)?
        watchBySupplierRequested,
    TResult Function(PurchaseOrderGetByStatusRequested value)?
        getByStatusRequested,
    TResult Function(PurchaseOrderLoadItemsRequested value)? loadItemsRequested,
    TResult Function(PurchaseOrderWatchItemsRequested value)?
        watchItemsRequested,
    TResult Function(PurchaseOrderUpdateItemRequested value)?
        updateItemRequested,
    TResult Function(PurchaseOrderDeleteItemRequested value)?
        deleteItemRequested,
    TResult Function(PurchaseOrderDeleteItemsRequested value)?
        deleteItemsRequested,
    TResult Function(PurchaseOrderLoadItemsCountRequested value)?
        loadItemsCountRequested,
    TResult Function(PurchaseOrderLoadItemsTotalRequested value)?
        loadItemsTotalRequested,
    TResult Function(PurchaseOrderOrdersUpdated value)? ordersUpdated,
    TResult Function(PurchaseOrderItemsUpdated value)? itemsUpdated,
    TResult Function(PurchaseOrderStreamError value)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PurchaseOrderLoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case PurchaseOrderWatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case PurchaseOrderGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case PurchaseOrderInsertRequested() when insertRequested != null:
        return insertRequested(_that);
      case PurchaseOrderUpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case PurchaseOrderDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case PurchaseOrderGetBySupplierRequested()
          when getBySupplierRequested != null:
        return getBySupplierRequested(_that);
      case PurchaseOrderWatchBySupplierRequested()
          when watchBySupplierRequested != null:
        return watchBySupplierRequested(_that);
      case PurchaseOrderGetByStatusRequested()
          when getByStatusRequested != null:
        return getByStatusRequested(_that);
      case PurchaseOrderLoadItemsRequested() when loadItemsRequested != null:
        return loadItemsRequested(_that);
      case PurchaseOrderWatchItemsRequested() when watchItemsRequested != null:
        return watchItemsRequested(_that);
      case PurchaseOrderUpdateItemRequested() when updateItemRequested != null:
        return updateItemRequested(_that);
      case PurchaseOrderDeleteItemRequested() when deleteItemRequested != null:
        return deleteItemRequested(_that);
      case PurchaseOrderDeleteItemsRequested()
          when deleteItemsRequested != null:
        return deleteItemsRequested(_that);
      case PurchaseOrderLoadItemsCountRequested()
          when loadItemsCountRequested != null:
        return loadItemsCountRequested(_that);
      case PurchaseOrderLoadItemsTotalRequested()
          when loadItemsTotalRequested != null:
        return loadItemsTotalRequested(_that);
      case PurchaseOrderOrdersUpdated() when ordersUpdated != null:
        return ordersUpdated(_that);
      case PurchaseOrderItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that);
      case PurchaseOrderStreamError() when streamError != null:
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
    required TResult Function(PurchaseOrderLoadRequested value) loadRequested,
    required TResult Function(PurchaseOrderWatchRequested value) watchRequested,
    required TResult Function(PurchaseOrderGetByIdRequested value)
        getByIdRequested,
    required TResult Function(PurchaseOrderInsertRequested value)
        insertRequested,
    required TResult Function(PurchaseOrderUpdateRequested value)
        updateRequested,
    required TResult Function(PurchaseOrderDeleteRequested value)
        deleteRequested,
    required TResult Function(PurchaseOrderGetBySupplierRequested value)
        getBySupplierRequested,
    required TResult Function(PurchaseOrderWatchBySupplierRequested value)
        watchBySupplierRequested,
    required TResult Function(PurchaseOrderGetByStatusRequested value)
        getByStatusRequested,
    required TResult Function(PurchaseOrderLoadItemsRequested value)
        loadItemsRequested,
    required TResult Function(PurchaseOrderWatchItemsRequested value)
        watchItemsRequested,
    required TResult Function(PurchaseOrderUpdateItemRequested value)
        updateItemRequested,
    required TResult Function(PurchaseOrderDeleteItemRequested value)
        deleteItemRequested,
    required TResult Function(PurchaseOrderDeleteItemsRequested value)
        deleteItemsRequested,
    required TResult Function(PurchaseOrderLoadItemsCountRequested value)
        loadItemsCountRequested,
    required TResult Function(PurchaseOrderLoadItemsTotalRequested value)
        loadItemsTotalRequested,
    required TResult Function(PurchaseOrderOrdersUpdated value) ordersUpdated,
    required TResult Function(PurchaseOrderItemsUpdated value) itemsUpdated,
    required TResult Function(PurchaseOrderStreamError value) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case PurchaseOrderLoadRequested():
        return loadRequested(_that);
      case PurchaseOrderWatchRequested():
        return watchRequested(_that);
      case PurchaseOrderGetByIdRequested():
        return getByIdRequested(_that);
      case PurchaseOrderInsertRequested():
        return insertRequested(_that);
      case PurchaseOrderUpdateRequested():
        return updateRequested(_that);
      case PurchaseOrderDeleteRequested():
        return deleteRequested(_that);
      case PurchaseOrderGetBySupplierRequested():
        return getBySupplierRequested(_that);
      case PurchaseOrderWatchBySupplierRequested():
        return watchBySupplierRequested(_that);
      case PurchaseOrderGetByStatusRequested():
        return getByStatusRequested(_that);
      case PurchaseOrderLoadItemsRequested():
        return loadItemsRequested(_that);
      case PurchaseOrderWatchItemsRequested():
        return watchItemsRequested(_that);
      case PurchaseOrderUpdateItemRequested():
        return updateItemRequested(_that);
      case PurchaseOrderDeleteItemRequested():
        return deleteItemRequested(_that);
      case PurchaseOrderDeleteItemsRequested():
        return deleteItemsRequested(_that);
      case PurchaseOrderLoadItemsCountRequested():
        return loadItemsCountRequested(_that);
      case PurchaseOrderLoadItemsTotalRequested():
        return loadItemsTotalRequested(_that);
      case PurchaseOrderOrdersUpdated():
        return ordersUpdated(_that);
      case PurchaseOrderItemsUpdated():
        return itemsUpdated(_that);
      case PurchaseOrderStreamError():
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
    TResult? Function(PurchaseOrderLoadRequested value)? loadRequested,
    TResult? Function(PurchaseOrderWatchRequested value)? watchRequested,
    TResult? Function(PurchaseOrderGetByIdRequested value)? getByIdRequested,
    TResult? Function(PurchaseOrderInsertRequested value)? insertRequested,
    TResult? Function(PurchaseOrderUpdateRequested value)? updateRequested,
    TResult? Function(PurchaseOrderDeleteRequested value)? deleteRequested,
    TResult? Function(PurchaseOrderGetBySupplierRequested value)?
        getBySupplierRequested,
    TResult? Function(PurchaseOrderWatchBySupplierRequested value)?
        watchBySupplierRequested,
    TResult? Function(PurchaseOrderGetByStatusRequested value)?
        getByStatusRequested,
    TResult? Function(PurchaseOrderLoadItemsRequested value)?
        loadItemsRequested,
    TResult? Function(PurchaseOrderWatchItemsRequested value)?
        watchItemsRequested,
    TResult? Function(PurchaseOrderUpdateItemRequested value)?
        updateItemRequested,
    TResult? Function(PurchaseOrderDeleteItemRequested value)?
        deleteItemRequested,
    TResult? Function(PurchaseOrderDeleteItemsRequested value)?
        deleteItemsRequested,
    TResult? Function(PurchaseOrderLoadItemsCountRequested value)?
        loadItemsCountRequested,
    TResult? Function(PurchaseOrderLoadItemsTotalRequested value)?
        loadItemsTotalRequested,
    TResult? Function(PurchaseOrderOrdersUpdated value)? ordersUpdated,
    TResult? Function(PurchaseOrderItemsUpdated value)? itemsUpdated,
    TResult? Function(PurchaseOrderStreamError value)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case PurchaseOrderLoadRequested() when loadRequested != null:
        return loadRequested(_that);
      case PurchaseOrderWatchRequested() when watchRequested != null:
        return watchRequested(_that);
      case PurchaseOrderGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that);
      case PurchaseOrderInsertRequested() when insertRequested != null:
        return insertRequested(_that);
      case PurchaseOrderUpdateRequested() when updateRequested != null:
        return updateRequested(_that);
      case PurchaseOrderDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that);
      case PurchaseOrderGetBySupplierRequested()
          when getBySupplierRequested != null:
        return getBySupplierRequested(_that);
      case PurchaseOrderWatchBySupplierRequested()
          when watchBySupplierRequested != null:
        return watchBySupplierRequested(_that);
      case PurchaseOrderGetByStatusRequested()
          when getByStatusRequested != null:
        return getByStatusRequested(_that);
      case PurchaseOrderLoadItemsRequested() when loadItemsRequested != null:
        return loadItemsRequested(_that);
      case PurchaseOrderWatchItemsRequested() when watchItemsRequested != null:
        return watchItemsRequested(_that);
      case PurchaseOrderUpdateItemRequested() when updateItemRequested != null:
        return updateItemRequested(_that);
      case PurchaseOrderDeleteItemRequested() when deleteItemRequested != null:
        return deleteItemRequested(_that);
      case PurchaseOrderDeleteItemsRequested()
          when deleteItemsRequested != null:
        return deleteItemsRequested(_that);
      case PurchaseOrderLoadItemsCountRequested()
          when loadItemsCountRequested != null:
        return loadItemsCountRequested(_that);
      case PurchaseOrderLoadItemsTotalRequested()
          when loadItemsTotalRequested != null:
        return loadItemsTotalRequested(_that);
      case PurchaseOrderOrdersUpdated() when ordersUpdated != null:
        return ordersUpdated(_that);
      case PurchaseOrderItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that);
      case PurchaseOrderStreamError() when streamError != null:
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
    TResult Function()? loadRequested,
    TResult Function()? watchRequested,
    TResult Function(int id)? getByIdRequested,
    TResult Function(PurchaseOrder order)? insertRequested,
    TResult Function(PurchaseOrder order)? updateRequested,
    TResult Function(int id)? deleteRequested,
    TResult Function(int supplierId)? getBySupplierRequested,
    TResult Function(int supplierId)? watchBySupplierRequested,
    TResult Function(PurchaseOrderStatus status)? getByStatusRequested,
    TResult Function(int orderId)? loadItemsRequested,
    TResult Function(int orderId)? watchItemsRequested,
    TResult Function(int id, PurchaseItem item)? updateItemRequested,
    TResult Function(int id)? deleteItemRequested,
    TResult Function(int orderId)? deleteItemsRequested,
    TResult Function(int orderId)? loadItemsCountRequested,
    TResult Function(int orderId)? loadItemsTotalRequested,
    TResult Function(List<PurchaseOrder> orders)? ordersUpdated,
    TResult Function(List<PurchaseItem> items)? itemsUpdated,
    TResult Function(String message)? streamError,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case PurchaseOrderLoadRequested() when loadRequested != null:
        return loadRequested();
      case PurchaseOrderWatchRequested() when watchRequested != null:
        return watchRequested();
      case PurchaseOrderGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case PurchaseOrderInsertRequested() when insertRequested != null:
        return insertRequested(_that.order);
      case PurchaseOrderUpdateRequested() when updateRequested != null:
        return updateRequested(_that.order);
      case PurchaseOrderDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case PurchaseOrderGetBySupplierRequested()
          when getBySupplierRequested != null:
        return getBySupplierRequested(_that.supplierId);
      case PurchaseOrderWatchBySupplierRequested()
          when watchBySupplierRequested != null:
        return watchBySupplierRequested(_that.supplierId);
      case PurchaseOrderGetByStatusRequested()
          when getByStatusRequested != null:
        return getByStatusRequested(_that.status);
      case PurchaseOrderLoadItemsRequested() when loadItemsRequested != null:
        return loadItemsRequested(_that.orderId);
      case PurchaseOrderWatchItemsRequested() when watchItemsRequested != null:
        return watchItemsRequested(_that.orderId);
      case PurchaseOrderUpdateItemRequested() when updateItemRequested != null:
        return updateItemRequested(_that.id, _that.item);
      case PurchaseOrderDeleteItemRequested() when deleteItemRequested != null:
        return deleteItemRequested(_that.id);
      case PurchaseOrderDeleteItemsRequested()
          when deleteItemsRequested != null:
        return deleteItemsRequested(_that.orderId);
      case PurchaseOrderLoadItemsCountRequested()
          when loadItemsCountRequested != null:
        return loadItemsCountRequested(_that.orderId);
      case PurchaseOrderLoadItemsTotalRequested()
          when loadItemsTotalRequested != null:
        return loadItemsTotalRequested(_that.orderId);
      case PurchaseOrderOrdersUpdated() when ordersUpdated != null:
        return ordersUpdated(_that.orders);
      case PurchaseOrderItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that.items);
      case PurchaseOrderStreamError() when streamError != null:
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
    required TResult Function() loadRequested,
    required TResult Function() watchRequested,
    required TResult Function(int id) getByIdRequested,
    required TResult Function(PurchaseOrder order) insertRequested,
    required TResult Function(PurchaseOrder order) updateRequested,
    required TResult Function(int id) deleteRequested,
    required TResult Function(int supplierId) getBySupplierRequested,
    required TResult Function(int supplierId) watchBySupplierRequested,
    required TResult Function(PurchaseOrderStatus status) getByStatusRequested,
    required TResult Function(int orderId) loadItemsRequested,
    required TResult Function(int orderId) watchItemsRequested,
    required TResult Function(int id, PurchaseItem item) updateItemRequested,
    required TResult Function(int id) deleteItemRequested,
    required TResult Function(int orderId) deleteItemsRequested,
    required TResult Function(int orderId) loadItemsCountRequested,
    required TResult Function(int orderId) loadItemsTotalRequested,
    required TResult Function(List<PurchaseOrder> orders) ordersUpdated,
    required TResult Function(List<PurchaseItem> items) itemsUpdated,
    required TResult Function(String message) streamError,
  }) {
    final _that = this;
    switch (_that) {
      case PurchaseOrderLoadRequested():
        return loadRequested();
      case PurchaseOrderWatchRequested():
        return watchRequested();
      case PurchaseOrderGetByIdRequested():
        return getByIdRequested(_that.id);
      case PurchaseOrderInsertRequested():
        return insertRequested(_that.order);
      case PurchaseOrderUpdateRequested():
        return updateRequested(_that.order);
      case PurchaseOrderDeleteRequested():
        return deleteRequested(_that.id);
      case PurchaseOrderGetBySupplierRequested():
        return getBySupplierRequested(_that.supplierId);
      case PurchaseOrderWatchBySupplierRequested():
        return watchBySupplierRequested(_that.supplierId);
      case PurchaseOrderGetByStatusRequested():
        return getByStatusRequested(_that.status);
      case PurchaseOrderLoadItemsRequested():
        return loadItemsRequested(_that.orderId);
      case PurchaseOrderWatchItemsRequested():
        return watchItemsRequested(_that.orderId);
      case PurchaseOrderUpdateItemRequested():
        return updateItemRequested(_that.id, _that.item);
      case PurchaseOrderDeleteItemRequested():
        return deleteItemRequested(_that.id);
      case PurchaseOrderDeleteItemsRequested():
        return deleteItemsRequested(_that.orderId);
      case PurchaseOrderLoadItemsCountRequested():
        return loadItemsCountRequested(_that.orderId);
      case PurchaseOrderLoadItemsTotalRequested():
        return loadItemsTotalRequested(_that.orderId);
      case PurchaseOrderOrdersUpdated():
        return ordersUpdated(_that.orders);
      case PurchaseOrderItemsUpdated():
        return itemsUpdated(_that.items);
      case PurchaseOrderStreamError():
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
    TResult? Function()? loadRequested,
    TResult? Function()? watchRequested,
    TResult? Function(int id)? getByIdRequested,
    TResult? Function(PurchaseOrder order)? insertRequested,
    TResult? Function(PurchaseOrder order)? updateRequested,
    TResult? Function(int id)? deleteRequested,
    TResult? Function(int supplierId)? getBySupplierRequested,
    TResult? Function(int supplierId)? watchBySupplierRequested,
    TResult? Function(PurchaseOrderStatus status)? getByStatusRequested,
    TResult? Function(int orderId)? loadItemsRequested,
    TResult? Function(int orderId)? watchItemsRequested,
    TResult? Function(int id, PurchaseItem item)? updateItemRequested,
    TResult? Function(int id)? deleteItemRequested,
    TResult? Function(int orderId)? deleteItemsRequested,
    TResult? Function(int orderId)? loadItemsCountRequested,
    TResult? Function(int orderId)? loadItemsTotalRequested,
    TResult? Function(List<PurchaseOrder> orders)? ordersUpdated,
    TResult? Function(List<PurchaseItem> items)? itemsUpdated,
    TResult? Function(String message)? streamError,
  }) {
    final _that = this;
    switch (_that) {
      case PurchaseOrderLoadRequested() when loadRequested != null:
        return loadRequested();
      case PurchaseOrderWatchRequested() when watchRequested != null:
        return watchRequested();
      case PurchaseOrderGetByIdRequested() when getByIdRequested != null:
        return getByIdRequested(_that.id);
      case PurchaseOrderInsertRequested() when insertRequested != null:
        return insertRequested(_that.order);
      case PurchaseOrderUpdateRequested() when updateRequested != null:
        return updateRequested(_that.order);
      case PurchaseOrderDeleteRequested() when deleteRequested != null:
        return deleteRequested(_that.id);
      case PurchaseOrderGetBySupplierRequested()
          when getBySupplierRequested != null:
        return getBySupplierRequested(_that.supplierId);
      case PurchaseOrderWatchBySupplierRequested()
          when watchBySupplierRequested != null:
        return watchBySupplierRequested(_that.supplierId);
      case PurchaseOrderGetByStatusRequested()
          when getByStatusRequested != null:
        return getByStatusRequested(_that.status);
      case PurchaseOrderLoadItemsRequested() when loadItemsRequested != null:
        return loadItemsRequested(_that.orderId);
      case PurchaseOrderWatchItemsRequested() when watchItemsRequested != null:
        return watchItemsRequested(_that.orderId);
      case PurchaseOrderUpdateItemRequested() when updateItemRequested != null:
        return updateItemRequested(_that.id, _that.item);
      case PurchaseOrderDeleteItemRequested() when deleteItemRequested != null:
        return deleteItemRequested(_that.id);
      case PurchaseOrderDeleteItemsRequested()
          when deleteItemsRequested != null:
        return deleteItemsRequested(_that.orderId);
      case PurchaseOrderLoadItemsCountRequested()
          when loadItemsCountRequested != null:
        return loadItemsCountRequested(_that.orderId);
      case PurchaseOrderLoadItemsTotalRequested()
          when loadItemsTotalRequested != null:
        return loadItemsTotalRequested(_that.orderId);
      case PurchaseOrderOrdersUpdated() when ordersUpdated != null:
        return ordersUpdated(_that.orders);
      case PurchaseOrderItemsUpdated() when itemsUpdated != null:
        return itemsUpdated(_that.items);
      case PurchaseOrderStreamError() when streamError != null:
        return streamError(_that.message);
      case _:
        return null;
    }
  }
}

/// @nodoc

class PurchaseOrderLoadRequested implements PurchaseOrderEvent {
  const PurchaseOrderLoadRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderLoadRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseOrderEvent.loadRequested()';
  }
}

/// @nodoc

class PurchaseOrderWatchRequested implements PurchaseOrderEvent {
  const PurchaseOrderWatchRequested();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderWatchRequested);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'PurchaseOrderEvent.watchRequested()';
  }
}

/// @nodoc

class PurchaseOrderGetByIdRequested implements PurchaseOrderEvent {
  const PurchaseOrderGetByIdRequested({required this.id});

  final int id;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderGetByIdRequestedCopyWith<PurchaseOrderGetByIdRequested>
      get copyWith => _$PurchaseOrderGetByIdRequestedCopyWithImpl<
          PurchaseOrderGetByIdRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderGetByIdRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PurchaseOrderEvent.getByIdRequested(id: $id)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderGetByIdRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderGetByIdRequestedCopyWith(
          PurchaseOrderGetByIdRequested value,
          $Res Function(PurchaseOrderGetByIdRequested) _then) =
      _$PurchaseOrderGetByIdRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$PurchaseOrderGetByIdRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderGetByIdRequestedCopyWith<$Res> {
  _$PurchaseOrderGetByIdRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderGetByIdRequested _self;
  final $Res Function(PurchaseOrderGetByIdRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(PurchaseOrderGetByIdRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderInsertRequested implements PurchaseOrderEvent {
  const PurchaseOrderInsertRequested({required this.order});

  final PurchaseOrder order;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderInsertRequestedCopyWith<PurchaseOrderInsertRequested>
      get copyWith => _$PurchaseOrderInsertRequestedCopyWithImpl<
          PurchaseOrderInsertRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderInsertRequested &&
            (identical(other.order, order) || other.order == order));
  }

  @override
  int get hashCode => Object.hash(runtimeType, order);

  @override
  String toString() {
    return 'PurchaseOrderEvent.insertRequested(order: $order)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderInsertRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderInsertRequestedCopyWith(
          PurchaseOrderInsertRequested value,
          $Res Function(PurchaseOrderInsertRequested) _then) =
      _$PurchaseOrderInsertRequestedCopyWithImpl;
  @useResult
  $Res call({PurchaseOrder order});

  $PurchaseOrderCopyWith<$Res> get order;
}

/// @nodoc
class _$PurchaseOrderInsertRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderInsertRequestedCopyWith<$Res> {
  _$PurchaseOrderInsertRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderInsertRequested _self;
  final $Res Function(PurchaseOrderInsertRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? order = null,
  }) {
    return _then(PurchaseOrderInsertRequested(
      order: null == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as PurchaseOrder,
    ));
  }

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseOrderCopyWith<$Res> get order {
    return $PurchaseOrderCopyWith<$Res>(_self.order, (value) {
      return _then(_self.copyWith(order: value));
    });
  }
}

/// @nodoc

class PurchaseOrderUpdateRequested implements PurchaseOrderEvent {
  const PurchaseOrderUpdateRequested({required this.order});

  final PurchaseOrder order;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderUpdateRequestedCopyWith<PurchaseOrderUpdateRequested>
      get copyWith => _$PurchaseOrderUpdateRequestedCopyWithImpl<
          PurchaseOrderUpdateRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderUpdateRequested &&
            (identical(other.order, order) || other.order == order));
  }

  @override
  int get hashCode => Object.hash(runtimeType, order);

  @override
  String toString() {
    return 'PurchaseOrderEvent.updateRequested(order: $order)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderUpdateRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderUpdateRequestedCopyWith(
          PurchaseOrderUpdateRequested value,
          $Res Function(PurchaseOrderUpdateRequested) _then) =
      _$PurchaseOrderUpdateRequestedCopyWithImpl;
  @useResult
  $Res call({PurchaseOrder order});

  $PurchaseOrderCopyWith<$Res> get order;
}

/// @nodoc
class _$PurchaseOrderUpdateRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderUpdateRequestedCopyWith<$Res> {
  _$PurchaseOrderUpdateRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderUpdateRequested _self;
  final $Res Function(PurchaseOrderUpdateRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? order = null,
  }) {
    return _then(PurchaseOrderUpdateRequested(
      order: null == order
          ? _self.order
          : order // ignore: cast_nullable_to_non_nullable
              as PurchaseOrder,
    ));
  }

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseOrderCopyWith<$Res> get order {
    return $PurchaseOrderCopyWith<$Res>(_self.order, (value) {
      return _then(_self.copyWith(order: value));
    });
  }
}

/// @nodoc

class PurchaseOrderDeleteRequested implements PurchaseOrderEvent {
  const PurchaseOrderDeleteRequested({required this.id});

  final int id;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderDeleteRequestedCopyWith<PurchaseOrderDeleteRequested>
      get copyWith => _$PurchaseOrderDeleteRequestedCopyWithImpl<
          PurchaseOrderDeleteRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderDeleteRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PurchaseOrderEvent.deleteRequested(id: $id)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderDeleteRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderDeleteRequestedCopyWith(
          PurchaseOrderDeleteRequested value,
          $Res Function(PurchaseOrderDeleteRequested) _then) =
      _$PurchaseOrderDeleteRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$PurchaseOrderDeleteRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderDeleteRequestedCopyWith<$Res> {
  _$PurchaseOrderDeleteRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderDeleteRequested _self;
  final $Res Function(PurchaseOrderDeleteRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(PurchaseOrderDeleteRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderGetBySupplierRequested implements PurchaseOrderEvent {
  const PurchaseOrderGetBySupplierRequested({required this.supplierId});

  final int supplierId;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderGetBySupplierRequestedCopyWith<
          PurchaseOrderGetBySupplierRequested>
      get copyWith => _$PurchaseOrderGetBySupplierRequestedCopyWithImpl<
          PurchaseOrderGetBySupplierRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderGetBySupplierRequested &&
            (identical(other.supplierId, supplierId) ||
                other.supplierId == supplierId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, supplierId);

  @override
  String toString() {
    return 'PurchaseOrderEvent.getBySupplierRequested(supplierId: $supplierId)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderGetBySupplierRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderGetBySupplierRequestedCopyWith(
          PurchaseOrderGetBySupplierRequested value,
          $Res Function(PurchaseOrderGetBySupplierRequested) _then) =
      _$PurchaseOrderGetBySupplierRequestedCopyWithImpl;
  @useResult
  $Res call({int supplierId});
}

/// @nodoc
class _$PurchaseOrderGetBySupplierRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderGetBySupplierRequestedCopyWith<$Res> {
  _$PurchaseOrderGetBySupplierRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderGetBySupplierRequested _self;
  final $Res Function(PurchaseOrderGetBySupplierRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? supplierId = null,
  }) {
    return _then(PurchaseOrderGetBySupplierRequested(
      supplierId: null == supplierId
          ? _self.supplierId
          : supplierId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderWatchBySupplierRequested implements PurchaseOrderEvent {
  const PurchaseOrderWatchBySupplierRequested({required this.supplierId});

  final int supplierId;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderWatchBySupplierRequestedCopyWith<
          PurchaseOrderWatchBySupplierRequested>
      get copyWith => _$PurchaseOrderWatchBySupplierRequestedCopyWithImpl<
          PurchaseOrderWatchBySupplierRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderWatchBySupplierRequested &&
            (identical(other.supplierId, supplierId) ||
                other.supplierId == supplierId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, supplierId);

  @override
  String toString() {
    return 'PurchaseOrderEvent.watchBySupplierRequested(supplierId: $supplierId)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderWatchBySupplierRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderWatchBySupplierRequestedCopyWith(
          PurchaseOrderWatchBySupplierRequested value,
          $Res Function(PurchaseOrderWatchBySupplierRequested) _then) =
      _$PurchaseOrderWatchBySupplierRequestedCopyWithImpl;
  @useResult
  $Res call({int supplierId});
}

/// @nodoc
class _$PurchaseOrderWatchBySupplierRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderWatchBySupplierRequestedCopyWith<$Res> {
  _$PurchaseOrderWatchBySupplierRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderWatchBySupplierRequested _self;
  final $Res Function(PurchaseOrderWatchBySupplierRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? supplierId = null,
  }) {
    return _then(PurchaseOrderWatchBySupplierRequested(
      supplierId: null == supplierId
          ? _self.supplierId
          : supplierId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderGetByStatusRequested implements PurchaseOrderEvent {
  const PurchaseOrderGetByStatusRequested({required this.status});

  final PurchaseOrderStatus status;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderGetByStatusRequestedCopyWith<PurchaseOrderGetByStatusRequested>
      get copyWith => _$PurchaseOrderGetByStatusRequestedCopyWithImpl<
          PurchaseOrderGetByStatusRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderGetByStatusRequested &&
            (identical(other.status, status) || other.status == status));
  }

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  String toString() {
    return 'PurchaseOrderEvent.getByStatusRequested(status: $status)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderGetByStatusRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderGetByStatusRequestedCopyWith(
          PurchaseOrderGetByStatusRequested value,
          $Res Function(PurchaseOrderGetByStatusRequested) _then) =
      _$PurchaseOrderGetByStatusRequestedCopyWithImpl;
  @useResult
  $Res call({PurchaseOrderStatus status});
}

/// @nodoc
class _$PurchaseOrderGetByStatusRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderGetByStatusRequestedCopyWith<$Res> {
  _$PurchaseOrderGetByStatusRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderGetByStatusRequested _self;
  final $Res Function(PurchaseOrderGetByStatusRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? status = null,
  }) {
    return _then(PurchaseOrderGetByStatusRequested(
      status: null == status
          ? _self.status
          : status // ignore: cast_nullable_to_non_nullable
              as PurchaseOrderStatus,
    ));
  }
}

/// @nodoc

class PurchaseOrderLoadItemsRequested implements PurchaseOrderEvent {
  const PurchaseOrderLoadItemsRequested({required this.orderId});

  final int orderId;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderLoadItemsRequestedCopyWith<PurchaseOrderLoadItemsRequested>
      get copyWith => _$PurchaseOrderLoadItemsRequestedCopyWithImpl<
          PurchaseOrderLoadItemsRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderLoadItemsRequested &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderId);

  @override
  String toString() {
    return 'PurchaseOrderEvent.loadItemsRequested(orderId: $orderId)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderLoadItemsRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderLoadItemsRequestedCopyWith(
          PurchaseOrderLoadItemsRequested value,
          $Res Function(PurchaseOrderLoadItemsRequested) _then) =
      _$PurchaseOrderLoadItemsRequestedCopyWithImpl;
  @useResult
  $Res call({int orderId});
}

/// @nodoc
class _$PurchaseOrderLoadItemsRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderLoadItemsRequestedCopyWith<$Res> {
  _$PurchaseOrderLoadItemsRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderLoadItemsRequested _self;
  final $Res Function(PurchaseOrderLoadItemsRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderId = null,
  }) {
    return _then(PurchaseOrderLoadItemsRequested(
      orderId: null == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderWatchItemsRequested implements PurchaseOrderEvent {
  const PurchaseOrderWatchItemsRequested({required this.orderId});

  final int orderId;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderWatchItemsRequestedCopyWith<PurchaseOrderWatchItemsRequested>
      get copyWith => _$PurchaseOrderWatchItemsRequestedCopyWithImpl<
          PurchaseOrderWatchItemsRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderWatchItemsRequested &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderId);

  @override
  String toString() {
    return 'PurchaseOrderEvent.watchItemsRequested(orderId: $orderId)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderWatchItemsRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderWatchItemsRequestedCopyWith(
          PurchaseOrderWatchItemsRequested value,
          $Res Function(PurchaseOrderWatchItemsRequested) _then) =
      _$PurchaseOrderWatchItemsRequestedCopyWithImpl;
  @useResult
  $Res call({int orderId});
}

/// @nodoc
class _$PurchaseOrderWatchItemsRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderWatchItemsRequestedCopyWith<$Res> {
  _$PurchaseOrderWatchItemsRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderWatchItemsRequested _self;
  final $Res Function(PurchaseOrderWatchItemsRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderId = null,
  }) {
    return _then(PurchaseOrderWatchItemsRequested(
      orderId: null == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderUpdateItemRequested implements PurchaseOrderEvent {
  const PurchaseOrderUpdateItemRequested(
      {required this.id, required this.item});

  final int id;
  final PurchaseItem item;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderUpdateItemRequestedCopyWith<PurchaseOrderUpdateItemRequested>
      get copyWith => _$PurchaseOrderUpdateItemRequestedCopyWithImpl<
          PurchaseOrderUpdateItemRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderUpdateItemRequested &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.item, item) || other.item == item));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, item);

  @override
  String toString() {
    return 'PurchaseOrderEvent.updateItemRequested(id: $id, item: $item)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderUpdateItemRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderUpdateItemRequestedCopyWith(
          PurchaseOrderUpdateItemRequested value,
          $Res Function(PurchaseOrderUpdateItemRequested) _then) =
      _$PurchaseOrderUpdateItemRequestedCopyWithImpl;
  @useResult
  $Res call({int id, PurchaseItem item});

  $PurchaseItemCopyWith<$Res> get item;
}

/// @nodoc
class _$PurchaseOrderUpdateItemRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderUpdateItemRequestedCopyWith<$Res> {
  _$PurchaseOrderUpdateItemRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderUpdateItemRequested _self;
  final $Res Function(PurchaseOrderUpdateItemRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? item = null,
  }) {
    return _then(PurchaseOrderUpdateItemRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      item: null == item
          ? _self.item
          : item // ignore: cast_nullable_to_non_nullable
              as PurchaseItem,
    ));
  }

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PurchaseItemCopyWith<$Res> get item {
    return $PurchaseItemCopyWith<$Res>(_self.item, (value) {
      return _then(_self.copyWith(item: value));
    });
  }
}

/// @nodoc

class PurchaseOrderDeleteItemRequested implements PurchaseOrderEvent {
  const PurchaseOrderDeleteItemRequested({required this.id});

  final int id;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderDeleteItemRequestedCopyWith<PurchaseOrderDeleteItemRequested>
      get copyWith => _$PurchaseOrderDeleteItemRequestedCopyWithImpl<
          PurchaseOrderDeleteItemRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderDeleteItemRequested &&
            (identical(other.id, id) || other.id == id));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id);

  @override
  String toString() {
    return 'PurchaseOrderEvent.deleteItemRequested(id: $id)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderDeleteItemRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderDeleteItemRequestedCopyWith(
          PurchaseOrderDeleteItemRequested value,
          $Res Function(PurchaseOrderDeleteItemRequested) _then) =
      _$PurchaseOrderDeleteItemRequestedCopyWithImpl;
  @useResult
  $Res call({int id});
}

/// @nodoc
class _$PurchaseOrderDeleteItemRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderDeleteItemRequestedCopyWith<$Res> {
  _$PurchaseOrderDeleteItemRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderDeleteItemRequested _self;
  final $Res Function(PurchaseOrderDeleteItemRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
  }) {
    return _then(PurchaseOrderDeleteItemRequested(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderDeleteItemsRequested implements PurchaseOrderEvent {
  const PurchaseOrderDeleteItemsRequested({required this.orderId});

  final int orderId;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderDeleteItemsRequestedCopyWith<PurchaseOrderDeleteItemsRequested>
      get copyWith => _$PurchaseOrderDeleteItemsRequestedCopyWithImpl<
          PurchaseOrderDeleteItemsRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderDeleteItemsRequested &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderId);

  @override
  String toString() {
    return 'PurchaseOrderEvent.deleteItemsRequested(orderId: $orderId)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderDeleteItemsRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderDeleteItemsRequestedCopyWith(
          PurchaseOrderDeleteItemsRequested value,
          $Res Function(PurchaseOrderDeleteItemsRequested) _then) =
      _$PurchaseOrderDeleteItemsRequestedCopyWithImpl;
  @useResult
  $Res call({int orderId});
}

/// @nodoc
class _$PurchaseOrderDeleteItemsRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderDeleteItemsRequestedCopyWith<$Res> {
  _$PurchaseOrderDeleteItemsRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderDeleteItemsRequested _self;
  final $Res Function(PurchaseOrderDeleteItemsRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderId = null,
  }) {
    return _then(PurchaseOrderDeleteItemsRequested(
      orderId: null == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderLoadItemsCountRequested implements PurchaseOrderEvent {
  const PurchaseOrderLoadItemsCountRequested({required this.orderId});

  final int orderId;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderLoadItemsCountRequestedCopyWith<
          PurchaseOrderLoadItemsCountRequested>
      get copyWith => _$PurchaseOrderLoadItemsCountRequestedCopyWithImpl<
          PurchaseOrderLoadItemsCountRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderLoadItemsCountRequested &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderId);

  @override
  String toString() {
    return 'PurchaseOrderEvent.loadItemsCountRequested(orderId: $orderId)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderLoadItemsCountRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderLoadItemsCountRequestedCopyWith(
          PurchaseOrderLoadItemsCountRequested value,
          $Res Function(PurchaseOrderLoadItemsCountRequested) _then) =
      _$PurchaseOrderLoadItemsCountRequestedCopyWithImpl;
  @useResult
  $Res call({int orderId});
}

/// @nodoc
class _$PurchaseOrderLoadItemsCountRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderLoadItemsCountRequestedCopyWith<$Res> {
  _$PurchaseOrderLoadItemsCountRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderLoadItemsCountRequested _self;
  final $Res Function(PurchaseOrderLoadItemsCountRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderId = null,
  }) {
    return _then(PurchaseOrderLoadItemsCountRequested(
      orderId: null == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderLoadItemsTotalRequested implements PurchaseOrderEvent {
  const PurchaseOrderLoadItemsTotalRequested({required this.orderId});

  final int orderId;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderLoadItemsTotalRequestedCopyWith<
          PurchaseOrderLoadItemsTotalRequested>
      get copyWith => _$PurchaseOrderLoadItemsTotalRequestedCopyWithImpl<
          PurchaseOrderLoadItemsTotalRequested>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderLoadItemsTotalRequested &&
            (identical(other.orderId, orderId) || other.orderId == orderId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, orderId);

  @override
  String toString() {
    return 'PurchaseOrderEvent.loadItemsTotalRequested(orderId: $orderId)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderLoadItemsTotalRequestedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderLoadItemsTotalRequestedCopyWith(
          PurchaseOrderLoadItemsTotalRequested value,
          $Res Function(PurchaseOrderLoadItemsTotalRequested) _then) =
      _$PurchaseOrderLoadItemsTotalRequestedCopyWithImpl;
  @useResult
  $Res call({int orderId});
}

/// @nodoc
class _$PurchaseOrderLoadItemsTotalRequestedCopyWithImpl<$Res>
    implements $PurchaseOrderLoadItemsTotalRequestedCopyWith<$Res> {
  _$PurchaseOrderLoadItemsTotalRequestedCopyWithImpl(this._self, this._then);

  final PurchaseOrderLoadItemsTotalRequested _self;
  final $Res Function(PurchaseOrderLoadItemsTotalRequested) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orderId = null,
  }) {
    return _then(PurchaseOrderLoadItemsTotalRequested(
      orderId: null == orderId
          ? _self.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class PurchaseOrderOrdersUpdated implements PurchaseOrderEvent {
  const PurchaseOrderOrdersUpdated({required final List<PurchaseOrder> orders})
      : _orders = orders;

  final List<PurchaseOrder> _orders;
  List<PurchaseOrder> get orders {
    if (_orders is EqualUnmodifiableListView) return _orders;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_orders);
  }

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderOrdersUpdatedCopyWith<PurchaseOrderOrdersUpdated>
      get copyWith =>
          _$PurchaseOrderOrdersUpdatedCopyWithImpl<PurchaseOrderOrdersUpdated>(
              this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderOrdersUpdated &&
            const DeepCollectionEquality().equals(other._orders, _orders));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_orders));

  @override
  String toString() {
    return 'PurchaseOrderEvent.ordersUpdated(orders: $orders)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderOrdersUpdatedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderOrdersUpdatedCopyWith(PurchaseOrderOrdersUpdated value,
          $Res Function(PurchaseOrderOrdersUpdated) _then) =
      _$PurchaseOrderOrdersUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PurchaseOrder> orders});
}

/// @nodoc
class _$PurchaseOrderOrdersUpdatedCopyWithImpl<$Res>
    implements $PurchaseOrderOrdersUpdatedCopyWith<$Res> {
  _$PurchaseOrderOrdersUpdatedCopyWithImpl(this._self, this._then);

  final PurchaseOrderOrdersUpdated _self;
  final $Res Function(PurchaseOrderOrdersUpdated) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? orders = null,
  }) {
    return _then(PurchaseOrderOrdersUpdated(
      orders: null == orders
          ? _self._orders
          : orders // ignore: cast_nullable_to_non_nullable
              as List<PurchaseOrder>,
    ));
  }
}

/// @nodoc

class PurchaseOrderItemsUpdated implements PurchaseOrderEvent {
  const PurchaseOrderItemsUpdated({required final List<PurchaseItem> items})
      : _items = items;

  final List<PurchaseItem> _items;
  List<PurchaseItem> get items {
    if (_items is EqualUnmodifiableListView) return _items;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_items);
  }

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderItemsUpdatedCopyWith<PurchaseOrderItemsUpdated> get copyWith =>
      _$PurchaseOrderItemsUpdatedCopyWithImpl<PurchaseOrderItemsUpdated>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderItemsUpdated &&
            const DeepCollectionEquality().equals(other._items, _items));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_items));

  @override
  String toString() {
    return 'PurchaseOrderEvent.itemsUpdated(items: $items)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderItemsUpdatedCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderItemsUpdatedCopyWith(PurchaseOrderItemsUpdated value,
          $Res Function(PurchaseOrderItemsUpdated) _then) =
      _$PurchaseOrderItemsUpdatedCopyWithImpl;
  @useResult
  $Res call({List<PurchaseItem> items});
}

/// @nodoc
class _$PurchaseOrderItemsUpdatedCopyWithImpl<$Res>
    implements $PurchaseOrderItemsUpdatedCopyWith<$Res> {
  _$PurchaseOrderItemsUpdatedCopyWithImpl(this._self, this._then);

  final PurchaseOrderItemsUpdated _self;
  final $Res Function(PurchaseOrderItemsUpdated) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? items = null,
  }) {
    return _then(PurchaseOrderItemsUpdated(
      items: null == items
          ? _self._items
          : items // ignore: cast_nullable_to_non_nullable
              as List<PurchaseItem>,
    ));
  }
}

/// @nodoc

class PurchaseOrderStreamError implements PurchaseOrderEvent {
  const PurchaseOrderStreamError({required this.message});

  final String message;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PurchaseOrderStreamErrorCopyWith<PurchaseOrderStreamError> get copyWith =>
      _$PurchaseOrderStreamErrorCopyWithImpl<PurchaseOrderStreamError>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PurchaseOrderStreamError &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, message);

  @override
  String toString() {
    return 'PurchaseOrderEvent.streamError(message: $message)';
  }
}

/// @nodoc
abstract mixin class $PurchaseOrderStreamErrorCopyWith<$Res>
    implements $PurchaseOrderEventCopyWith<$Res> {
  factory $PurchaseOrderStreamErrorCopyWith(PurchaseOrderStreamError value,
          $Res Function(PurchaseOrderStreamError) _then) =
      _$PurchaseOrderStreamErrorCopyWithImpl;
  @useResult
  $Res call({String message});
}

/// @nodoc
class _$PurchaseOrderStreamErrorCopyWithImpl<$Res>
    implements $PurchaseOrderStreamErrorCopyWith<$Res> {
  _$PurchaseOrderStreamErrorCopyWithImpl(this._self, this._then);

  final PurchaseOrderStreamError _self;
  final $Res Function(PurchaseOrderStreamError) _then;

  /// Create a copy of PurchaseOrderEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? message = null,
  }) {
    return _then(PurchaseOrderStreamError(
      message: null == message
          ? _self.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

// dart format on
