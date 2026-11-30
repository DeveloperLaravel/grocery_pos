// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_movement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockMovementModel _$StockMovementModelFromJson(Map<String, dynamic> json) =>
    _StockMovementModel(
      id: (json['id'] as num).toInt(),
      storeId: (json['storeId'] as num).toInt(),
      productId: (json['productId'] as num).toInt(),
      productUnitId: (json['productUnitId'] as num?)?.toInt(),
      movementNumber: json['movementNumber'] as String?,
      movementType: json['movementType'] as String,
      referenceType: json['referenceType'] as String?,
      referenceId: (json['referenceId'] as num?)?.toInt(),
      enteredQuantity: (json['enteredQuantity'] as num).toDouble(),
      conversionFactor: (json['conversionFactor'] as num).toDouble(),
      quantity: (json['quantity'] as num).toDouble(),
      unitName: json['unitName'] as String,
      previousQuantity: (json['previousQuantity'] as num).toDouble(),
      newQuantity: (json['newQuantity'] as num).toDouble(),
      unitCost: (json['unitCost'] as num).toDouble(),
      totalCost: (json['totalCost'] as num).toDouble(),
      note: json['note'] as String?,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      movementDate: DateTime.parse(json['movementDate'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$StockMovementModelToJson(_StockMovementModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'storeId': instance.storeId,
      'productId': instance.productId,
      'productUnitId': instance.productUnitId,
      'movementNumber': instance.movementNumber,
      'movementType': instance.movementType,
      'referenceType': instance.referenceType,
      'referenceId': instance.referenceId,
      'enteredQuantity': instance.enteredQuantity,
      'conversionFactor': instance.conversionFactor,
      'quantity': instance.quantity,
      'unitName': instance.unitName,
      'previousQuantity': instance.previousQuantity,
      'newQuantity': instance.newQuantity,
      'unitCost': instance.unitCost,
      'totalCost': instance.totalCost,
      'note': instance.note,
      'createdBy': instance.createdBy,
      'movementDate': instance.movementDate.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
