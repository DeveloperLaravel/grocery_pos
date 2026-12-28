import 'package:drift/drift.dart' show Value;
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/purchase_item.dart';

import '../../domain/entities/purchase_order.dart';
import '../models/purchase_order_model.dart';
import '../models/purchase_item_model.dart';

class PurchaseOrderMapper {
  PurchaseOrderMapper._();
  static PurchaseItemsCompanion itemToCompanion(PurchaseItem item) {
    return PurchaseItemsCompanion(
      purchaseOrderId: Value(item.purchaseOrderId),
      productId: Value(item.productId),
      productUnitId: Value(item.productUnitId),
      productName: Value(item.productName),
      unitName: Value(item.unitName),
      quantity: Value(item.quantity),
      conversionFactor: Value(item.conversionFactor),
      baseQuantity: Value(item.baseQuantity),
      unitPrice: Value(item.unitPrice),
      baseUnitCost: Value(item.baseUnitCost),
      total: Value(item.total),
      notes: Value(item.notes),
    );
  }

  // =====================================================
  // STATUS MAPPING
  // =====================================================

  static PurchaseOrderStatus statusFromDb(String value) {
    switch (value) {
      case 'confirmed':
        return PurchaseOrderStatus.confirmed;

      case 'partially_received':
        return PurchaseOrderStatus.partiallyReceived;

      case 'received':
        return PurchaseOrderStatus.received;

      case 'cancelled':
        return PurchaseOrderStatus.cancelled;

      case 'draft':
      default:
        return PurchaseOrderStatus.draft;
    }
  }

  static String statusToDb(PurchaseOrderStatus status) {
    switch (status) {
      case PurchaseOrderStatus.draft:
        return 'draft';

      case PurchaseOrderStatus.confirmed:
        return 'confirmed';

      case PurchaseOrderStatus.partiallyReceived:
        return 'partially_received';

      case PurchaseOrderStatus.received:
        return 'received';

      case PurchaseOrderStatus.cancelled:
        return 'cancelled';
    }
  }

  static PurchasePaymentStatus paymentStatusFromDb(String value) {
    switch (value) {
      case 'partially_paid':
        return PurchasePaymentStatus.partiallyPaid;

      case 'paid':
        return PurchasePaymentStatus.paid;

      case 'unpaid':
      default:
        return PurchasePaymentStatus.unpaid;
    }
  }

  static String paymentStatusToDb(PurchasePaymentStatus status) {
    switch (status) {
      case PurchasePaymentStatus.unpaid:
        return 'unpaid';

      case PurchasePaymentStatus.partiallyPaid:
        return 'partially_paid';

      case PurchasePaymentStatus.paid:
        return 'paid';
    }
  }

  // =====================================================
  // PURCHASE ITEM
  // =====================================================

  static PurchaseItemModel itemFromDb(PurchaseItemDb db) {
    return PurchaseItemModel(
      id: db.id,
      purchaseOrderId: db.purchaseOrderId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      productName: db.productName,
      unitName: db.unitName,
      quantity: db.quantity,
      conversionFactor: db.conversionFactor,
      baseQuantity: db.baseQuantity,
      unitPrice: db.unitPrice,
      baseUnitCost: db.baseUnitCost,
      total: db.total,
      notes: db.notes,
    );
  }

  static PurchaseItem itemToEntity(PurchaseItemModel model) {
    return PurchaseItem(
      id: model.id,
      purchaseOrderId: model.purchaseOrderId,
      productId: model.productId,
      productUnitId: model.productUnitId,
      productName: model.productName,
      unitName: model.unitName,
      quantity: model.quantity,
      conversionFactor: model.conversionFactor,
      baseQuantity: model.baseQuantity,
      unitPrice: model.unitPrice,
      baseUnitCost: model.baseUnitCost,
      total: model.total,
      notes: model.notes,
    );
  }

  static PurchaseItemModel itemFromEntity(PurchaseItem entity) {
    return PurchaseItemModel(
      id: entity.id,
      purchaseOrderId: entity.purchaseOrderId,
      productId: entity.productId,
      productUnitId: entity.productUnitId,
      productName: entity.productName,
      unitName: entity.unitName,
      quantity: entity.quantity,
      conversionFactor: entity.conversionFactor,
      baseQuantity: entity.baseQuantity,
      unitPrice: entity.unitPrice,
      baseUnitCost: entity.baseUnitCost,
      total: entity.total,
      notes: entity.notes,
    );
  }

  static List<PurchaseItemModel> itemsFromDb(List<PurchaseItemDb> items) {
    return items.map(itemFromDb).toList();
  }

  static List<PurchaseItem> itemsToEntities(List<PurchaseItemModel> items) {
    return items.map(itemToEntity).toList();
  }

  // =====================================================
  // PURCHASE ORDER
  // =====================================================

  static PurchaseOrderModel orderFromDb(
    PurchaseOrderDb db, {
    List<PurchaseItemModel> items = const [],
  }) {
    return PurchaseOrderModel(
      id: db.id,
      supplierId: db.supplierId,
      invoiceNumber: db.invoiceNumber,
      supplierInvoiceNumber: db.supplierInvoiceNumber,
      purchaseDate: db.purchaseDate,
      expectedDeliveryDate: db.expectedDeliveryDate,
      completedAt: db.completedAt,
      subtotal: db.subtotal,
      discount: db.discount,
      tax: db.tax,
      shippingCost: db.shippingCost,
      additionalCost: db.additionalCost,
      total: db.total,
      paidAmount: db.paidAmount,
      remainingAmount: db.remainingAmount,
      status: db.status,
      paymentStatus: db.paymentStatus,
      notes: db.notes,
      internalNotes: db.internalNotes,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
      items: items,
    );
  }

  static PurchaseOrder orderToEntity(PurchaseOrderModel model) {
    return PurchaseOrder(
      id: model.id,
      supplierId: model.supplierId,
      invoiceNumber: model.invoiceNumber,
      supplierInvoiceNumber: model.supplierInvoiceNumber,
      purchaseDate: model.purchaseDate,
      expectedDeliveryDate: model.expectedDeliveryDate,
      completedAt: model.completedAt,
      subtotal: model.subtotal,
      discount: model.discount,
      tax: model.tax,
      shippingCost: model.shippingCost,
      additionalCost: model.additionalCost,
      total: model.total,
      paidAmount: model.paidAmount,
      remainingAmount: model.remainingAmount,
      status: statusFromDb(model.status),
      paymentStatus: paymentStatusFromDb(model.paymentStatus),
      notes: model.notes,
      internalNotes: model.internalNotes,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
      items: itemsToEntities(model.items),
    );
  }

  static PurchaseOrderModel orderFromEntity(PurchaseOrder entity) {
    return PurchaseOrderModel(
      id: entity.id,
      supplierId: entity.supplierId,
      invoiceNumber: entity.invoiceNumber,
      supplierInvoiceNumber: entity.supplierInvoiceNumber,
      purchaseDate: entity.purchaseDate,
      expectedDeliveryDate: entity.expectedDeliveryDate,
      completedAt: entity.completedAt,
      subtotal: entity.subtotal,
      discount: entity.discount,
      tax: entity.tax,
      shippingCost: entity.shippingCost,
      additionalCost: entity.additionalCost,
      total: entity.total,
      paidAmount: entity.paidAmount,
      remainingAmount: entity.remainingAmount,
      status: statusToDb(entity.status),
      paymentStatus: paymentStatusToDb(entity.paymentStatus),
      notes: entity.notes,
      internalNotes: entity.internalNotes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      items: entity.items.map(itemFromEntity).toList(),
    );
  }

  static List<PurchaseOrderModel> ordersFromDb(List<PurchaseOrderDb> orders) {
    return orders.map((order) => orderFromDb(order)).toList();
  }

  static List<PurchaseOrder> ordersToEntities(List<PurchaseOrderModel> orders) {
    return orders.map(orderToEntity).toList();
  }
}
