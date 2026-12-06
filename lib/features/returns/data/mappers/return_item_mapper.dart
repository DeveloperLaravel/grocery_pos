
import '../../../../core/database/app_database.dart';
import '../../domain/entities/return_item_entity.dart';
import '../models/return_item_model.dart';

extension ReturnItemDbMapper on ReturnItemDb {
  ReturnItemModel toModel() {
    return ReturnItemModel(
      id: id,
      returnId: returnId,
      saleItemId: saleItemId,
      productId: productId,
      productUnitId: productUnitId,
      productName: productName,
      unitName: unitName,
      quantity: quantity,
      conversionFactor: conversionFactor,
      baseQuantity: baseQuantity,
      baseUnit: baseUnit,
      unitPrice: unitPrice,
      originalQuantity: originalQuantity,
      originalBaseQuantity: originalBaseQuantity,
      discountPercentage: discountPercentage,
      discountAmount: discountAmount,
      taxPercentage: taxPercentage,
      taxAmount: taxAmount,
      subtotal: subtotal,
      totalAmount: totalAmount,
      itemCondition: itemCondition,
      inventoryDisposition: inventoryDisposition,
      addedToStock: addedToStock,
      reason: reason,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension ReturnItemModelMapper on ReturnItemModel {
  ReturnItemEntity toEntity() {
    return ReturnItemEntity(
      id: id,
      returnId: returnId,
      saleItemId: saleItemId,
      productId: productId,
      productUnitId: productUnitId,
      productName: productName,
      unitName: unitName,
      quantity: quantity,
      conversionFactor: conversionFactor,
      baseQuantity: baseQuantity,
      baseUnit: baseUnit,
      unitPrice: unitPrice,
      originalQuantity: originalQuantity,
      originalBaseQuantity: originalBaseQuantity,
      discountPercentage: discountPercentage,
      discountAmount: discountAmount,
      taxPercentage: taxPercentage,
      taxAmount: taxAmount,
      subtotal: subtotal,
      totalAmount: totalAmount,
      itemCondition: itemCondition,
      inventoryDisposition: inventoryDisposition,
      addedToStock: addedToStock,
      reason: reason,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
