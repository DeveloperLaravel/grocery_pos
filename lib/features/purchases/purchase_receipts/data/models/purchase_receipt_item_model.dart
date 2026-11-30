
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/purchase_receipt_item.dart';

part 'purchase_receipt_item_model.freezed.dart';

@freezed
abstract class PurchaseReceiptItemModel
    with _$PurchaseReceiptItemModel {
  const PurchaseReceiptItemModel._();

  const factory PurchaseReceiptItemModel({
    required int id,
    required int purchaseReceiptId,
    required int purchaseItemId,
    required double quantity,
    @Default(0.0) double rejectedQuantity,
    String? notes,
  }) = _PurchaseReceiptItemModel;

  factory PurchaseReceiptItemModel.fromDb(
    PurchaseReceiptItemDb db,
  ) {
    return PurchaseReceiptItemModel(
      id: db.id,
      purchaseReceiptId: db.purchaseReceiptId,
      purchaseItemId: db.purchaseItemId,
      quantity: db.quantity,
      rejectedQuantity: db.rejectedQuantity,
      notes: db.notes,
    );
  }

  factory PurchaseReceiptItemModel.fromEntity(
    PurchaseReceiptItem entity,
  ) {
    return PurchaseReceiptItemModel(
      id: entity.id,
      purchaseReceiptId: entity.purchaseReceiptId,
      purchaseItemId: entity.purchaseItemId,
      quantity: entity.quantity,
      rejectedQuantity: entity.rejectedQuantity,
      notes: entity.notes,
    );
  }

  PurchaseReceiptItem toEntity() {
    return PurchaseReceiptItem(
      id: id,
      purchaseReceiptId: purchaseReceiptId,
      purchaseItemId: purchaseItemId,
      quantity: quantity,
      rejectedQuantity: rejectedQuantity,
      notes: notes,
    );
  }
}
