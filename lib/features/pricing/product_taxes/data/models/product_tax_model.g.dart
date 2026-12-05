// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_tax_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductTaxModel _$ProductTaxModelFromJson(Map<String, dynamic> json) =>
    _ProductTaxModel(
      id: (json['id'] as num).toInt(),
      productId: (json['productId'] as num).toInt(),
      taxId: (json['taxId'] as num).toInt(),
      isActive: json['isActive'] as bool? ?? true,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$ProductTaxModelToJson(_ProductTaxModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'taxId': instance.taxId,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
    };
