
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/supplier_product.dart';
import '../models/supplier_product_model.dart';

class SupplierProductMapper {
  // Drift -> Model
  static SupplierProductModel fromDb(SupplierProductDb db) {
    return SupplierProductModel(
      id: db.id,
      supplierId: db.supplierId,
      productId: db.productId,
      productUnitId: db.productUnitId,
      supplierProductCode: db.supplierProductCode,
      supplierBarcode: db.supplierBarcode,
      purchasePrice: db.purchasePrice,
      minimumOrderQuantity: db.minimumOrderQuantity,
      maximumOrderQuantity: db.maximumOrderQuantity,
      deliveryDays: db.deliveryDays,
      isPreferred: db.isPreferred,
      isActive: db.isActive,
      lastPurchaseAt: db.lastPurchaseAt,
      lastPurchasedPrice: db.lastPurchasedPrice,
      notes: db.notes,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  // Model -> Entity
  static SupplierProduct toEntity(SupplierProductModel model) {
    return model.toEntity();
  }

  // Entity -> Model
  static SupplierProductModel fromEntity(SupplierProduct entity) {
    return SupplierProductModel.fromEntity(entity);
  }

  // Entity -> Drift Companion
  static SupplierProductsCompanion toCompanion(
    SupplierProduct entity,
  ) {
    return SupplierProductsCompanion(
      id: entity.id > 0
          ? Value(entity.id)
          : const Value.absent(),

      supplierId: Value(entity.supplierId),
      productId: Value(entity.productId),
      productUnitId: Value(entity.productUnitId),

      supplierProductCode: Value(entity.supplierProductCode),
      supplierBarcode: Value(entity.supplierBarcode),

      purchasePrice: Value(entity.purchasePrice),
      minimumOrderQuantity: Value(entity.minimumOrderQuantity),
      maximumOrderQuantity: Value(entity.maximumOrderQuantity),

      deliveryDays: Value(entity.deliveryDays),

      isPreferred: Value(entity.isPreferred),
      isActive: Value(entity.isActive),

      lastPurchaseAt: Value(entity.lastPurchaseAt),
      lastPurchasedPrice: Value(entity.lastPurchasedPrice),

      notes: Value(entity.notes),

      createdAt: entity.createdAt != null
          ? Value(entity.createdAt!)
          : const Value.absent(),

      updatedAt: Value(DateTime.now()),
    );
  }

  static List<SupplierProductModel> fromDbList(
    List<SupplierProductDb> items,
  ) {
    return items.map(fromDb).toList();
  }

  static List<SupplierProduct> toEntityList(
    List<SupplierProductModel> items,
  ) {
    return items.map((e) => e.toEntity()).toList();
  }
}
