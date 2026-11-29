
import 'package:drift/drift.dart';

import '../../../../core/database/tables/purchases/purchase_items_table.dart';
import '../../domain/entities/purchase_item.dart';
import '../models/purchase_item_model.dart';

class PurchaseItemMapper {
  PurchaseItemMapper._();

  // =========================================================
  // DATABASE -> MODEL
  // =========================================================

  static PurchaseItemModel fromDb(PurchaseItemDb db) {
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

  // =========================================================
  // ENTITY -> MODEL
  // =========================================================

  static PurchaseItemModel fromEntity(PurchaseItem entity) {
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

  // =========================================================
  // MODEL -> ENTITY
  // =========================================================

  static PurchaseItem toEntity(PurchaseItemModel model) {
    return model;
  }

  // =========================================================
  // DATABASE LIST -> MODEL LIST
  // =========================================================

  static List<PurchaseItemModel> fromDbList(
    List<PurchaseItemDb> items,
  ) {
    return items.map(fromDb).toList();
  }

  // =========================================================
  // ENTITY LIST -> MODEL LIST
  // =========================================================

  static List<PurchaseItemModel> fromEntityList(
    List<PurchaseItem> items,
  ) {
    return items.map(fromEntity).toList();
  }

  // =========================================================
  // MODEL -> INSERT COMPANION
  // لا نرسل id لأنه AutoIncrement
  // =========================================================

  static PurchaseItemsCompanion toInsertCompanion(
    PurchaseItem item,
  ) {
    return PurchaseItemsCompanion.insert(
      purchaseOrderId: item.purchaseOrderId,
      productId: item.productId,
      productUnitId: Value(item.productUnitId),

      productName: item.productName,
      unitName: Value(item.unitName),

      quantity: item.quantity,
      conversionFactor: Value(item.conversionFactor),
      baseQuantity: item.baseQuantity,

      unitPrice: item.unitPrice,
      baseUnitCost: item.baseUnitCost,
      total: item.total,

      notes: Value(item.notes),
    );
  }

  // =========================================================
  // MODEL -> UPDATE COMPANION
  // =========================================================

  static PurchaseItemsCompanion toUpdateCompanion(
    PurchaseItem item,
  ) {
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
}
