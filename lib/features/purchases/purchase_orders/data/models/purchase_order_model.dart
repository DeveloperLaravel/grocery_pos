
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_order.dart';
import 'purchase_item_model.dart';

part 'purchase_order_model.freezed.dart';

@freezed
abstract class PurchaseOrderModel with _$PurchaseOrderModel {
  const factory PurchaseOrderModel({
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

    required String status,
    required String paymentStatus,

    String? notes,
    String? internalNotes,

    required DateTime createdAt,
    required DateTime updatedAt,

    @Default([])
    List<PurchaseItemModel> items,
  }) = _PurchaseOrderModel;
}
