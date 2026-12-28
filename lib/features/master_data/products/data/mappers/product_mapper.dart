import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/product/product.dart';
import '../models/product/product_model.dart';

class ProductMapper {
  const ProductMapper._();

  // =========================================================
  // Drift -> Model
  // =========================================================

  static ProductModel fromDb(ProductDb db) {
    return ProductModel(
      id: db.id,
      name: db.name,
      description: db.description,
      categoryId: db.categoryId,
      brandId: db.brandId,
      productType: db.productType,
      baseUnit: db.baseUnit,
      allowDecimalQuantity: db.allowDecimalQuantity,
      costPrice: db.costPrice,
      salePrice: db.salePrice,
      quantity: 0.0,
      minStock: 5.0,
      isActive: db.isActive,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // =========================================================
  // Model -> Entity
  // =========================================================

  static Product toEntity(ProductModel model) {
    return model;
  }

  // =========================================================
  // Entity -> Model
  // =========================================================

  static ProductModel fromEntity(Product entity) {
    return ProductModel(
      id: entity.id,
      name: entity.name,
      description: entity.description,
      categoryId: entity.categoryId,
      brandId: entity.brandId,
      productType: entity.productType,
      baseUnit: entity.baseUnit,
      allowDecimalQuantity: entity.allowDecimalQuantity,
      costPrice: entity.costPrice,
      salePrice: entity.salePrice,
      quantity: entity.quantity,
      minStock: entity.minStock,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  // =========================================================
  // Entity -> Drift Companion
  // =========================================================

  static ProductsCompanion toCompanion(Product entity) {
    return ProductsCompanion(
      name: Value(entity.name),
      description: Value(entity.description),
      categoryId: Value(entity.categoryId),
      brandId: Value(entity.brandId),
      productType: Value(entity.productType),
      baseUnit: Value(entity.baseUnit),
      allowDecimalQuantity: Value(entity.allowDecimalQuantity),
      costPrice: Value(entity.costPrice),
      salePrice: Value(entity.salePrice),
      isActive: Value(entity.isActive),
    );
  }
}
