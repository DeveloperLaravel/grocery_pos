import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/product/product_unit.dart';
import '../models/product/product_unit_model.dart';

class ProductUnitMapper {
  const ProductUnitMapper._();

  // Drift -> Model
  static ProductUnitModel fromDb(ProductUnitDb db) {
    return ProductUnitModel(
      id: db.id,
      productId: db.productId,
      unitName: db.unitName,
      conversionFactor: db.conversionFactor,
      costPrice: db.costPrice,
      salePrice: db.salePrice,
      isBaseUnit: db.isBaseUnit,
      isDefault: db.isDefault,
      isActive: db.isActive,
      sortOrder: db.sortOrder,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Entity
  static ProductUnit toEntity(ProductUnitModel model) {
    return model;
  }

  // Entity -> Drift Companion
  static ProductUnitsCompanion toCompanion(ProductUnit entity) {
    return ProductUnitsCompanion(
      productId: Value(entity.productId),
      unitName: Value(entity.unitName),
      conversionFactor: Value(entity.conversionFactor),
      costPrice: Value(entity.costPrice),
      salePrice: Value(entity.salePrice),
      isBaseUnit: Value(entity.isBaseUnit),
      isDefault: Value(entity.isDefault),
      isActive: Value(entity.isActive),
      sortOrder: Value(entity.sortOrder),
    );
  }
}