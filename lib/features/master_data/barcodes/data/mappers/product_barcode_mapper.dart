
import 'package:drift/drift.dart';


import '../../../../../core/database/app_database.dart';
import '../../domain/entities/product_barcode.dart';
import '../models/product_barcode_model.dart';

class ProductBarcodeMapper {
  const ProductBarcodeMapper._();

  // Database -> Model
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

  // Entity -> Model
  static ProductBarcodeModel fromEntity(
    ProductBarcode barcode,
  ) {
    return ProductBarcodeModel(
      id: barcode.id,
      productId: barcode.productId,
      productUnitId: barcode.productUnitId,
      barcode: barcode.barcode,
      barcodeType: barcode.barcodeType,
      source: barcode.source,
      isDefault: barcode.isDefault,
      isActive: barcode.isActive,
      createdAt: barcode.createdAt,
      updatedAt: barcode.updatedAt,
    );
  }

  // Database List -> Model List
  static List<ProductBarcodeModel> fromDbList(
    List<ProductBarcodeDb> list,
  ) {
    return list.map(fromDb).toList();
  }

  // Entity List -> Model List
  static List<ProductBarcodeModel> fromEntityList(
    List<ProductBarcode> list,
  ) {
    return list.map(fromEntity).toList();
  }

  // Entity -> Insert Companion
  static ProductBarcodesCompanion toInsertCompanion(
    ProductBarcode barcode,
  ) {
    return ProductBarcodesCompanion.insert(
      productId: barcode.productId,
      productUnitId: Value(barcode.productUnitId),
      barcode: barcode.barcode,
      barcodeType: Value(barcode.barcodeType),
      source: Value(barcode.source),
      isDefault: Value(barcode.isDefault),
      isActive: Value(barcode.isActive),
      createdAt: Value(barcode.createdAt),
      updatedAt: Value(barcode.updatedAt),
    );
  }

  // Entity -> Update Companion
  static ProductBarcodesCompanion toUpdateCompanion(
    ProductBarcode barcode,
  ) {
    return ProductBarcodesCompanion(
      productId: Value(barcode.productId),
      productUnitId: Value(barcode.productUnitId),
      barcode: Value(barcode.barcode),
      barcodeType: Value(barcode.barcodeType),
      source: Value(barcode.source),
      isDefault: Value(barcode.isDefault),
      isActive: Value(barcode.isActive),
      updatedAt: Value(DateTime.now()),
    );
  }
}