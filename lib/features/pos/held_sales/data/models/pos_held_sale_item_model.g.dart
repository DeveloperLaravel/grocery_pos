// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_held_sale_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PosHeldSaleItemModel _$PosHeldSaleItemModelFromJson(
        Map<String, dynamic> json) =>
    _PosHeldSaleItemModel(
      id: (json['id'] as num).toInt(),
      heldSaleId: (json['heldSaleId'] as num).toInt(),
      productId: (json['productId'] as num).toInt(),
      productUnitId: (json['productUnitId'] as num?)?.toInt(),
      productName: json['productName'] as String,
      productCode: json['productCode'] as String?,
      barcode: json['barcode'] as String?,
      unitName: json['unitName'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      conversionFactor: (json['conversionFactor'] as num).toDouble(),
      baseQuantity: (json['baseQuantity'] as num).toDouble(),
      unitPrice: (json['unitPrice'] as num).toDouble(),
      baseUnitPrice: (json['baseUnitPrice'] as num).toDouble(),
      discountPercent: (json['discountPercent'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num).toDouble(),
      taxPercent: (json['taxPercent'] as num).toDouble(),
      taxAmount: (json['taxAmount'] as num).toDouble(),
      subtotal: (json['subtotal'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      sortOrder: (json['sortOrder'] as num).toInt(),
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PosHeldSaleItemModelToJson(
        _PosHeldSaleItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'heldSaleId': instance.heldSaleId,
      'productId': instance.productId,
      'productUnitId': instance.productUnitId,
      'productName': instance.productName,
      'productCode': instance.productCode,
      'barcode': instance.barcode,
      'unitName': instance.unitName,
      'quantity': instance.quantity,
      'conversionFactor': instance.conversionFactor,
      'baseQuantity': instance.baseQuantity,
      'unitPrice': instance.unitPrice,
      'baseUnitPrice': instance.baseUnitPrice,
      'discountPercent': instance.discountPercent,
      'discountAmount': instance.discountAmount,
      'taxPercent': instance.taxPercent,
      'taxAmount': instance.taxAmount,
      'subtotal': instance.subtotal,
      'total': instance.total,
      'sortOrder': instance.sortOrder,
      'notes': instance.notes,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
