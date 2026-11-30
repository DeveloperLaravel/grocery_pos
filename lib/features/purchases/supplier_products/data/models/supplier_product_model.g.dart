// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SupplierProductModel _$SupplierProductModelFromJson(
        Map<String, dynamic> json) =>
    _SupplierProductModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      supplierId: (json['supplierId'] as num).toInt(),
      productId: (json['productId'] as num).toInt(),
      productUnitId: (json['productUnitId'] as num?)?.toInt(),
      supplierProductCode: json['supplierProductCode'] as String?,
      supplierBarcode: json['supplierBarcode'] as String?,
      purchasePrice: (json['purchasePrice'] as num?)?.toDouble() ?? 0.0,
      minimumOrderQuantity:
          (json['minimumOrderQuantity'] as num?)?.toDouble() ?? 1.0,
      maximumOrderQuantity:
          (json['maximumOrderQuantity'] as num?)?.toDouble() ?? 0.0,
      deliveryDays: (json['deliveryDays'] as num?)?.toInt() ?? 0,
      isPreferred: json['isPreferred'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
      lastPurchaseAt: json['lastPurchaseAt'] == null
          ? null
          : DateTime.parse(json['lastPurchaseAt'] as String),
      lastPurchasedPrice:
          (json['lastPurchasedPrice'] as num?)?.toDouble() ?? 0.0,
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$SupplierProductModelToJson(
        _SupplierProductModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'supplierId': instance.supplierId,
      'productId': instance.productId,
      'productUnitId': instance.productUnitId,
      'supplierProductCode': instance.supplierProductCode,
      'supplierBarcode': instance.supplierBarcode,
      'purchasePrice': instance.purchasePrice,
      'minimumOrderQuantity': instance.minimumOrderQuantity,
      'maximumOrderQuantity': instance.maximumOrderQuantity,
      'deliveryDays': instance.deliveryDays,
      'isPreferred': instance.isPreferred,
      'isActive': instance.isActive,
      'lastPurchaseAt': instance.lastPurchaseAt?.toIso8601String(),
      'lastPurchasedPrice': instance.lastPurchasedPrice,
      'notes': instance.notes,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
