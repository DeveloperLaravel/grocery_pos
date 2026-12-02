
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/pos_held_sale_item.dart';
import '../models/pos_held_sale_item_model.dart';

class PosHeldSaleItemMapper {
  static PosHeldSaleItemModel fromDb(PosHeldSaleItemDb db) {
    return PosHeldSaleItemModel(
      id: db.id,
      heldSaleId: db.heldSaleId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      productName: db.productName,
      productCode: db.productCode,
      barcode: db.barcode,
      unitName: db.unitName,
      quantity: db.quantity,
      conversionFactor: db.conversionFactor,
      baseQuantity: db.baseQuantity,
      unitPrice: db.unitPrice,
      baseUnitPrice: db.baseUnitPrice,
      discountPercent: db.discountPercent,
      discountAmount: db.discountAmount,
      taxPercent: db.taxPercent,
      taxAmount: db.taxAmount,
      subtotal: db.subtotal,
      total: db.total,
      sortOrder: db.sortOrder,
      notes: db.notes,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static PosHeldSaleItem toEntity(PosHeldSaleItemDb db) {
    return fromDb(db).toEntity();
  }
}
