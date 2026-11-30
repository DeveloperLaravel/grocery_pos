
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/purchase_receipt.dart';
import 'purchase_receipt_item_model.dart';

part 'purchase_receipt_model.freezed.dart';

@freezed
abstract class PurchaseReceiptModel with _$PurchaseReceiptModel {
  const PurchaseReceiptModel._();

  const factory PurchaseReceiptModel({
    required int id,
    required int purchaseOrderId,
    required String receiptNumber,
    required DateTime receivedAt,
    @Default('draft') String status,
    String? notes,
    String? internalNotes,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default([]) List<PurchaseReceiptItemModel> items,
  }) = _PurchaseReceiptModel;

  factory PurchaseReceiptModel.fromDb(
    PurchaseReceiptDb db, {
    List<PurchaseReceiptItemModel> items = const [],
  }) {
    return PurchaseReceiptModel(
      id: db.id,
      purchaseOrderId: db.purchaseOrderId,
      receiptNumber: db.receiptNumber,
      receivedAt: db.receivedAt,
      status: db.status,
      notes: db.notes,
      internalNotes: db.internalNotes,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
      items: items,
    );
  }

  factory PurchaseReceiptModel.fromEntity(
    PurchaseReceipt entity,
  ) {
    return PurchaseReceiptModel(
      id: entity.id,
      purchaseOrderId: entity.purchaseOrderId,
      receiptNumber: entity.receiptNumber,
      receivedAt: entity.receivedAt,
      status: entity.status,
      notes: entity.notes,
      internalNotes: entity.internalNotes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
      items: entity.items
          .map(PurchaseReceiptItemModel.fromEntity)
          .toList(),
    );
  }

  PurchaseReceipt toEntity() {
    return PurchaseReceipt(
      id: id,
      purchaseOrderId: purchaseOrderId,
      receiptNumber: receiptNumber,
      receivedAt: receivedAt,
      status: status,
      notes: notes,
      internalNotes: internalNotes,
      createdAt: createdAt,
      updatedAt: updatedAt,
      items: items.map((item) => item.toEntity()).toList(),
    );
  }
}
