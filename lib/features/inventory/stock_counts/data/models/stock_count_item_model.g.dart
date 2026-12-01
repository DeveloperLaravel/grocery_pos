// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_count_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockCountItemModel _$StockCountItemModelFromJson(Map<String, dynamic> json) =>
    _StockCountItemModel(
      id: (json['id'] as num).toInt(),
      countId: (json['countId'] as num).toInt(),
      productId: (json['productId'] as num).toInt(),
      productUnitId: (json['productUnitId'] as num?)?.toInt(),
      unitName: json['unitName'] as String,
      conversionFactor: (json['conversionFactor'] as num?)?.toDouble() ?? 1.0,
      systemQuantity: (json['systemQuantity'] as num).toDouble(),
      countedEnteredQuantity:
          (json['countedEnteredQuantity'] as num?)?.toDouble(),
      countedQuantity: (json['countedQuantity'] as num?)?.toDouble(),
      difference: (json['difference'] as num?)?.toDouble(),
      unitCost: (json['unitCost'] as num?)?.toDouble() ?? 0.0,
      note: json['note'] as String?,
      countedAt: json['countedAt'] == null
          ? null
          : DateTime.parse(json['countedAt'] as String),
      countedBy: json['countedBy'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$StockCountItemModelToJson(
        _StockCountItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'countId': instance.countId,
      'productId': instance.productId,
      'productUnitId': instance.productUnitId,
      'unitName': instance.unitName,
      'conversionFactor': instance.conversionFactor,
      'systemQuantity': instance.systemQuantity,
      'countedEnteredQuantity': instance.countedEnteredQuantity,
      'countedQuantity': instance.countedQuantity,
      'difference': instance.difference,
      'unitCost': instance.unitCost,
      'note': instance.note,
      'countedAt': instance.countedAt?.toIso8601String(),
      'countedBy': instance.countedBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
