
import 'package:drift/drift.dart';


import '../../../../../../core/database/app_database.dart';
import '../../domain/entities/product_unit.dart';
import '../models/product_unit_model.dart';

class ProductUnitMapper {
  const ProductUnitMapper._();

  // Database -> Model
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

  // Entity -> Model
  static ProductUnitModel fromEntity(ProductUnit unit) {
    return ProductUnitModel(
      id: unit.id,
      productId: unit.productId,
      unitName: unit.unitName,
      conversionFactor: unit.conversionFactor,
      costPrice: unit.costPrice,
      salePrice: unit.salePrice,
      isBaseUnit: unit.isBaseUnit,
      isDefault: unit.isDefault,
      isActive: unit.isActive,
      sortOrder: unit.sortOrder,
      createdAt: unit.createdAt,
      updatedAt: unit.updatedAt,
    );
  }

  // Database List -> Model List
  static List<ProductUnitModel> fromDbList(
    List<ProductUnitDb> list,
  ) {
    return list.map(fromDb).toList();
  }

  // Entity List -> Model List
  static List<ProductUnitModel> fromEntityList(
    List<ProductUnit> list,
  ) {
    return list.map(fromEntity).toList();
  }

  // Entity -> Insert Companion
  static ProductUnitsCompanion toInsertCompanion(
    ProductUnit unit,
  ) {
    return ProductUnitsCompanion.insert(
      productId: unit.productId,
      unitName: unit.unitName.trim(),
      conversionFactor: Value(unit.conversionFactor),
      costPrice: Value(unit.costPrice),
      salePrice: Value(unit.salePrice),
      isBaseUnit: Value(unit.isBaseUnit),
      isDefault: Value(unit.isDefault),
      isActive: Value(unit.isActive),
      sortOrder: Value(unit.sortOrder),
      createdAt: Value(unit.createdAt),
      updatedAt: Value(unit.updatedAt),
    );
  }

  // Entity -> Update Companion
  static ProductUnitsCompanion toUpdateCompanion(
    ProductUnit unit,
  ) {
    return ProductUnitsCompanion(
      unitName: Value(unit.unitName.trim()),
      conversionFactor: Value(unit.conversionFactor),
      costPrice: Value(unit.costPrice),
      salePrice: Value(unit.salePrice),
      isDefault: Value(unit.isDefault),
      isActive: Value(unit.isActive),
      sortOrder: Value(unit.sortOrder),
      updatedAt: Value(DateTime.now()),
    );
  }
}
