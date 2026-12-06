
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/returns_repository.dart';

@lazySingleton
class AddReturnItem {
  final ReturnsRepository repository;
  AddReturnItem(this.repository);

  TaskEither<String, int> call({
    required int returnId,
    required int saleItemId,
    required int productId,
    int? productUnitId,
    required String productName,
    required String unitName,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required String baseUnit,
    required double unitPrice,
    required double originalQuantity,
    required double originalBaseQuantity,
    double discountPercentage = 0,
    double discountAmount = 0,
    double taxPercentage = 0,
    double taxAmount = 0,
    required double subtotal,
    required double totalAmount,
    String itemCondition = 'good',
    String inventoryDisposition = 'restock',
    bool addedToStock = false,
    String? reason,
    String? notes,
  }) {
    return repository.addItem(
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
    );
  }
}

@lazySingleton
class UpdateReturnItem {
  final ReturnsRepository repository;
  UpdateReturnItem(this.repository);

  TaskEither<String, bool> call({
    required int itemId,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required double unitPrice,
    required double discountPercentage,
    required double discountAmount,
    required double taxPercentage,
    required double taxAmount,
    required double subtotal,
    required double totalAmount,
    required String itemCondition,
    required String inventoryDisposition,
    String? reason,
    String? notes,
  }) {
    return repository.updateItem(
      itemId: itemId,
      quantity: quantity,
      conversionFactor: conversionFactor,
      baseQuantity: baseQuantity,
      unitPrice: unitPrice,
      discountPercentage: discountPercentage,
      discountAmount: discountAmount,
      taxPercentage: taxPercentage,
      taxAmount: taxAmount,
      subtotal: subtotal,
      totalAmount: totalAmount,
      itemCondition: itemCondition,
      inventoryDisposition: inventoryDisposition,
      reason: reason,
      notes: notes,
    );
  }
}

@lazySingleton
class DeleteReturnItem {
  final ReturnsRepository repository;
  DeleteReturnItem(this.repository);

  TaskEither<String, bool> call(int itemId) {
    return repository.deleteItem(itemId);
  }
}

@lazySingleton
class DeleteReturnItems {
  final ReturnsRepository repository;
  DeleteReturnItems(this.repository);

  TaskEither<String, int> call(int returnId) {
    return repository.deleteItemsByReturnId(returnId);
  }
}
