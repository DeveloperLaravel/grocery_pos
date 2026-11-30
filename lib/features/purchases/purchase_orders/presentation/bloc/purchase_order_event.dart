
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_order.dart';
import '../../domain/enums/purchase_order.dart';

part 'purchase_order_event.freezed.dart';

@freezed
sealed class PurchaseOrderEvent with _$PurchaseOrderEvent {

  // =========================
  // Orders CRUD
  // =========================

  const factory PurchaseOrderEvent.loadRequested() =
      PurchaseOrderLoadRequested;

  const factory PurchaseOrderEvent.watchRequested() =
      PurchaseOrderWatchRequested;

  const factory PurchaseOrderEvent.getByIdRequested({
    required int id,
  }) = PurchaseOrderGetByIdRequested;

  const factory PurchaseOrderEvent.insertRequested({
    required PurchaseOrder order,
  }) = PurchaseOrderInsertRequested;

  const factory PurchaseOrderEvent.updateRequested({
    required PurchaseOrder order,
  }) = PurchaseOrderUpdateRequested;

  const factory PurchaseOrderEvent.deleteRequested({
    required int id,
  }) = PurchaseOrderDeleteRequested;

  // =========================
  // Supplier
  // =========================

  const factory PurchaseOrderEvent.getBySupplierRequested({
    required int supplierId,
  }) = PurchaseOrderGetBySupplierRequested;

  const factory PurchaseOrderEvent.watchBySupplierRequested({
    required int supplierId,
  }) = PurchaseOrderWatchBySupplierRequested;

  // =========================
  // Status
  // =========================

  const factory PurchaseOrderEvent.getByStatusRequested({
    required PurchaseOrderStatus status,
  }) = PurchaseOrderGetByStatusRequested;

  // =========================
  // Items
  // =========================

  const factory PurchaseOrderEvent.loadItemsRequested({
    required int orderId,
  }) = PurchaseOrderLoadItemsRequested;

  const factory PurchaseOrderEvent.watchItemsRequested({
    required int orderId,
  }) = PurchaseOrderWatchItemsRequested;

  const factory PurchaseOrderEvent.updateItemRequested({
    required int id,
    required PurchaseItem item,
  }) = PurchaseOrderUpdateItemRequested;

  const factory PurchaseOrderEvent.deleteItemRequested({
    required int id,
  }) = PurchaseOrderDeleteItemRequested;

  const factory PurchaseOrderEvent.deleteItemsRequested({
    required int orderId,
  }) = PurchaseOrderDeleteItemsRequested;

  // =========================
  // Statistics
  // =========================

  const factory PurchaseOrderEvent.loadItemsCountRequested({
    required int orderId,
  }) = PurchaseOrderLoadItemsCountRequested;

  const factory PurchaseOrderEvent.loadItemsTotalRequested({
    required int orderId,
  }) = PurchaseOrderLoadItemsTotalRequested;

  // =========================
  // Internal stream events
  // =========================

  const factory PurchaseOrderEvent.ordersUpdated({
    required List<PurchaseOrder> orders,
  }) = PurchaseOrderOrdersUpdated;

  const factory PurchaseOrderEvent.itemsUpdated({
    required List<PurchaseItem> items,
  }) = PurchaseOrderItemsUpdated;

  const factory PurchaseOrderEvent.streamError({
    required String message,
  }) = PurchaseOrderStreamError;
}
