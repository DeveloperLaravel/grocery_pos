
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/product_stock.dart';
import '../models/product_stock_model.dart';


class ProductStockMapper {
  const ProductStockMapper._();

  // Model -> Entity

  static ProductStock toEntity(ProductStockModel model) {
    return ProductStock(
      id: model.id,
      storeId: model.storeId,
      productId: model.productId,
      quantity: model.quantity,
      reservedQuantity: model.reservedQuantity,
      availableQuantity: model.availableQuantity,
      minStock: model.minStock,
      maxStock: model.maxStock,
      averageCost: model.averageCost,
      totalCost: model.totalCost,
      isActive: model.isActive,
      lastMovementAt: model.lastMovementAt,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  // Entity -> Model

  static ProductStockModel fromEntity(ProductStock entity) {
    return ProductStockModel(
      id: entity.id,
      storeId: entity.storeId,
      productId: entity.productId,
      quantity: entity.quantity,
      reservedQuantity: entity.reservedQuantity,
      availableQuantity: entity.availableQuantity,
      minStock: entity.minStock,
      maxStock: entity.maxStock,
      averageCost: entity.averageCost,
      totalCost: entity.totalCost,
      isActive: entity.isActive,
      lastMovementAt: entity.lastMovementAt,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  // Drift -> Model

  static ProductStockModel fromDb(ProductStockDb db) {
    return ProductStockModel(
      id: db.id,
      storeId: db.storeId,
      productId: db.productId,
      quantity: db.quantity,
      reservedQuantity: db.reservedQuantity,
      availableQuantity: db.availableQuantity,
      minStock: db.minStock,
      maxStock: db.maxStock,
      averageCost: db.averageCost,
      totalCost: db.totalCost,
      isActive: db.isActive,
      lastMovementAt: db.lastMovementAt,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Drift Companion

  static ProductStocksCompanion toCompanion(
    ProductStockModel model,
  ) {
    return ProductStocksCompanion(
      storeId: Value(model.storeId),
      productId: Value(model.productId),
      quantity: Value(model.quantity),
      reservedQuantity: Value(model.reservedQuantity),
      availableQuantity: Value(model.availableQuantity),
      minStock: Value(model.minStock),
      maxStock: Value(model.maxStock),
      averageCost: Value(model.averageCost),
      totalCost: Value(model.totalCost),
      isActive: Value(model.isActive),
      lastMovementAt: Value(model.lastMovementAt),
      createdAt: Value(model.createdAt),
      updatedAt: Value(model.updatedAt),
    );
  }
}
