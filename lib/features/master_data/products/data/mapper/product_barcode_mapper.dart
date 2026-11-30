import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../../barcodes/data/models/product_barcode_model.dart';
import '../../../barcodes/domain/entities/product_barcode.dart';

class ProductBarcodeMapper {
  const ProductBarcodeMapper._();

  // Drift -> Model
  static ProductBarcodeModel fromDb(ProductBarcodeDb db) {
    return ProductBarcodeModel(
      id: db.id,
      productId: db.productId,
      productUnitId: db.productUnitId,
      barcode: db.barcode,
      barcodeType: db.barcodeType,
      source: db.source,
      isDefault: db.isDefault,
      isActive: db.isActive,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Entity
  static ProductBarcode toEntity(ProductBarcodeModel model) {
    return model;
  }

  // Entity -> Drift Companion
  static ProductBarcodesCompanion toCompanion(
    ProductBarcode entity,
  ) {
    return ProductBarcodesCompanion(
      productId: Value(entity.productId),
      productUnitId: Value(entity.productUnitId),
      barcode: Value(entity.barcode),
      barcodeType: Value(entity.barcodeType),
      source: Value(entity.source),
      isDefault: Value(entity.isDefault),
      isActive: Value(entity.isActive),
    );
  }
}