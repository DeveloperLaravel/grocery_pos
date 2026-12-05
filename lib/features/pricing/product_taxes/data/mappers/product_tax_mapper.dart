import 'package:drift/drift.dart';


import '../../../../../core/database/app_database.dart';
import '../../domain/entities/product_tax.dart';
import '../models/product_tax_model.dart';

class ProductTaxMapper {
  const ProductTaxMapper._();

  static ProductTaxModel fromDb(ProductTaxDb db) {
    return ProductTaxModel(
      id: db.id,
      productId: db.productId,
      taxId: db.taxId,
      isActive: db.isActive,
      createdAt: db.createdAt,
    );
  }

  static ProductTax toEntity(ProductTaxDb db) {
    return fromDb(db).toEntity();
  }

  static List<ProductTax> toEntities(
    List<ProductTaxDb> rows,
  ) {
    return rows.map(toEntity).toList();
  }

  static ProductTaxesCompanion toCompanion(
    ProductTaxModel model,
  ) {
    return ProductTaxesCompanion(
      id: Value(model.id),
      productId: Value(model.productId),
      taxId: Value(model.taxId),
      isActive: Value(model.isActive),
      createdAt: Value(model.createdAt),
    );
  }

  static ProductTaxModel fromEntity(ProductTax entity) {
    return ProductTaxModel(
      id: entity.id,
      productId: entity.productId,
      taxId: entity.taxId,
      isActive: entity.isActive,
      createdAt: entity.createdAt,
    );
  }
}