import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/sale_item.dart';
import '../models/sale_item_model.dart';

class SaleItemMapper {
  const SaleItemMapper._();

  static SaleItemModel fromDb(SaleItemDb db) {
    return SaleItemModel(
      id: db.id,
      saleId: db.saleId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      productName: db.productName,
      unitName: db.unitName,
      quantity: db.quantity,
      conversionFactor: db.conversionFactor,
      baseQuantity: db.baseQuantity,
      unitPrice: db.unitPrice,
      costPrice: db.costPrice,
      subtotal: db.subtotal,
      discountAmount: db.discountAmount,
      taxAmount: db.taxAmount,
      total: db.total,
    );
  }

  static SaleItem toEntity(SaleItemDb db) {
    return fromDb(db).toEntity();
  }

  static SaleItemsCompanion toCompanion(
    SaleItem entity, {
    int? saleId,
  }) {
    return SaleItemsCompanion(
      saleId: Value(saleId ?? entity.saleId),
      productId: Value(entity.productId),
      productUnitId: Value(entity.productUnitId),
      productName: Value(entity.productName),
      unitName: Value(entity.unitName ?? ''),
      quantity: Value(entity.quantity),
      conversionFactor: Value(entity.conversionFactor),
      baseQuantity: Value(entity.quantity * entity.conversionFactor),
      unitPrice: Value(entity.unitPrice),
      costPrice: Value(entity.costPrice),
      subtotal: Value(entity.subtotal),
      discountAmount: Value(entity.discountAmount),
      taxAmount: Value(entity.taxAmount),
      total: Value(entity.total),
    );
  }
}
