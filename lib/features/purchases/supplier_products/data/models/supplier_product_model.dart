
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/supplier_product.dart';

part 'supplier_product_model.freezed.dart';
part 'supplier_product_model.g.dart';

@freezed
abstract class SupplierProductModel with _$SupplierProductModel {
  const SupplierProductModel._();

  const factory SupplierProductModel({
    @Default(0) int id,

    required int supplierId,
    required int productId,
    int? productUnitId,

    String? supplierProductCode,
    String? supplierBarcode,

    @Default(0.0) double purchasePrice,
    @Default(1.0) double minimumOrderQuantity,
    @Default(0.0) double maximumOrderQuantity,

    @Default(0) int deliveryDays,

    @Default(false) bool isPreferred,
    @Default(true) bool isActive,

    DateTime? lastPurchaseAt,
    @Default(0.0) double lastPurchasedPrice,

    String? notes,

    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _SupplierProductModel;

  factory SupplierProductModel.fromJson(Map<String, dynamic> json) =>
      _$SupplierProductModelFromJson(json);

  // Model -> Entity
  SupplierProduct toEntity() {
    return SupplierProduct(
      id: id,
      supplierId: supplierId,
      productId: productId,
      productUnitId: productUnitId,
      supplierProductCode: supplierProductCode,
      supplierBarcode: supplierBarcode,
      purchasePrice: purchasePrice,
      minimumOrderQuantity: minimumOrderQuantity,
      maximumOrderQuantity: maximumOrderQuantity,
      deliveryDays: deliveryDays,
      isPreferred: isPreferred,
      isActive: isActive,
      lastPurchaseAt: lastPurchaseAt,
      lastPurchasedPrice: lastPurchasedPrice,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  // Entity -> Model
  factory SupplierProductModel.fromEntity(
    SupplierProduct entity,
  ) {
    return SupplierProductModel(
      id: entity.id,
      supplierId: entity.supplierId,
      productId: entity.productId,
      productUnitId: entity.productUnitId,
      supplierProductCode: entity.supplierProductCode,
      supplierBarcode: entity.supplierBarcode,
      purchasePrice: entity.purchasePrice,
      minimumOrderQuantity: entity.minimumOrderQuantity,
      maximumOrderQuantity: entity.maximumOrderQuantity,
      deliveryDays: entity.deliveryDays,
      isPreferred: entity.isPreferred,
      isActive: entity.isActive,
      lastPurchaseAt: entity.lastPurchaseAt,
      lastPurchasedPrice: entity.lastPurchasedPrice,
      notes: entity.notes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }
}
