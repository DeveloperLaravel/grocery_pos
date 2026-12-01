// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_stock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductStockModel _$ProductStockModelFromJson(Map<String, dynamic> json) =>
    _ProductStockModel(
      id: (json['id'] as num).toInt(),
      storeId: (json['storeId'] as num).toInt(),
      productId: (json['productId'] as num).toInt(),
      quantity: (json['quantity'] as num?)?.toDouble() ?? 0.0,
      reservedQuantity: (json['reservedQuantity'] as num?)?.toDouble() ?? 0.0,
      availableQuantity: (json['availableQuantity'] as num?)?.toDouble() ?? 0.0,
      minStock: (json['minStock'] as num?)?.toDouble() ?? 0.0,
      maxStock: (json['maxStock'] as num?)?.toDouble(),
      averageCost: (json['averageCost'] as num?)?.toDouble() ?? 0.0,
      totalCost: (json['totalCost'] as num?)?.toDouble() ?? 0.0,
      isActive: json['isActive'] as bool? ?? true,
      lastMovementAt: json['lastMovementAt'] == null
          ? null
          : DateTime.parse(json['lastMovementAt'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$ProductStockModelToJson(_ProductStockModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeId': instance.storeId,
      'productId': instance.productId,
      'quantity': instance.quantity,
      'reservedQuantity': instance.reservedQuantity,
      'availableQuantity': instance.availableQuantity,
      'minStock': instance.minStock,
      'maxStock': instance.maxStock,
      'averageCost': instance.averageCost,
      'totalCost': instance.totalCost,
      'isActive': instance.isActive,
      'lastMovementAt': instance.lastMovementAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
