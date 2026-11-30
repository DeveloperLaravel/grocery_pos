
import '../../domain/entities/purchase_receipt.dart';
import '../../domain/entities/purchase_receipt_item.dart';
import '../models/purchase_receipt_model.dart';
import '../models/purchase_receipt_item_model.dart';

class PurchaseReceiptMapper {
  const PurchaseReceiptMapper();

  // RECEIPT

  PurchaseReceipt toEntity(PurchaseReceiptModel model) {
    return model.toEntity();
  }

  PurchaseReceiptModel fromEntity(PurchaseReceipt entity) {
    return PurchaseReceiptModel.fromEntity(entity);
  }

  // RECEIPT ITEM

  PurchaseReceiptItem itemToEntity(
    PurchaseReceiptItemModel model,
  ) {
    return model.toEntity();
  }

  PurchaseReceiptItemModel itemFromEntity(
    PurchaseReceiptItem entity,
  ) {
    return PurchaseReceiptItemModel.fromEntity(entity);
  }

  // LISTS

  List<PurchaseReceipt> toEntities(
    List<PurchaseReceiptModel> models,
  ) {
    return models.map(toEntity).toList();
  }

  List<PurchaseReceiptModel> fromEntities(
    List<PurchaseReceipt> entities,
  ) {
    return entities.map(fromEntity).toList();
  }

  List<PurchaseReceiptItem> itemsToEntities(
    List<PurchaseReceiptItemModel> models,
  ) {
    return models.map(itemToEntity).toList();
  }

  List<PurchaseReceiptItemModel> itemsFromEntities(
    List<PurchaseReceiptItem> entities,
  ) {
    return entities.map(itemFromEntity).toList();
  }
}
