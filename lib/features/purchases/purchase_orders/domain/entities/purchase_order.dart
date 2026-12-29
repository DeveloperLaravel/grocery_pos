import 'package:freezed_annotation/freezed_annotation.dart';

import 'purchase_item.dart';

part 'purchase_order.freezed.dart';

enum PurchaseOrderStatus {
  draft,
  confirmed,
  partiallyReceived,
  received,
  cancelled,
}

enum PurchasePaymentStatus { unpaid, partiallyPaid, paid }

@freezed
abstract class PurchaseOrder with _$PurchaseOrder {
  const factory PurchaseOrder({
    required int id,
    required int supplierId,
    required String invoiceNumber,
    String? supplierInvoiceNumber,
    required DateTime purchaseDate,
    DateTime? expectedDeliveryDate,
    DateTime? completedAt,
    required double subtotal,
    required double discount,
    required double tax,
    required double shippingCost,
    required double additionalCost,
    required double total,
    required double paidAmount,
    required double remainingAmount,
    @Default(PurchaseOrderStatus.draft) PurchaseOrderStatus status,
    @Default(PurchasePaymentStatus.unpaid) PurchasePaymentStatus paymentStatus,
    String? notes,
    String? internalNotes,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default([]) List<PurchaseItem> items,
  }) = _PurchaseOrder;

  const PurchaseOrder._();

  int get itemsCount => items.length;

  double get calculatedTotal =>
      subtotal - discount + tax + shippingCost + additionalCost;

  bool get isDraft => status == PurchaseOrderStatus.draft;

  bool get isCancelled => status == PurchaseOrderStatus.cancelled;

  bool get canPost => !isDraft && !isCancelled;
  bool get canReceive =>
      status == PurchaseOrderStatus.confirmed ||
      status == PurchaseOrderStatus.partiallyReceived;
  bool get canEdit => status == PurchaseOrderStatus.draft;

  bool get isPaid => paymentStatus == PurchasePaymentStatus.paid;

  bool get hasRemainingAmount => remainingAmount > 0;
}
