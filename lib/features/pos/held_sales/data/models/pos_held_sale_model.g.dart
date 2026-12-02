// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pos_held_sale_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PosHeldSaleModel _$PosHeldSaleModelFromJson(Map<String, dynamic> json) =>
    _PosHeldSaleModel(
      id: (json['id'] as num).toInt(),
      terminalId: (json['terminalId'] as num).toInt(),
      registerId: (json['registerId'] as num).toInt(),
      shiftId: (json['shiftId'] as num?)?.toInt(),
      customerId: (json['customerId'] as num?)?.toInt(),
      cashierId: (json['cashierId'] as num).toInt(),
      heldNumber: json['heldNumber'] as String,
      title: json['title'] as String?,
      subtotal: (json['subtotal'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num).toDouble(),
      taxAmount: (json['taxAmount'] as num).toDouble(),
      total: (json['total'] as num).toDouble(),
      customerName: json['customerName'] as String?,
      customerPhone: json['customerPhone'] as String?,
      status: json['status'] as String,
      heldAt: DateTime.parse(json['heldAt'] as String),
      resumedAt: json['resumedAt'] == null
          ? null
          : DateTime.parse(json['resumedAt'] as String),
      cancelledAt: json['cancelledAt'] == null
          ? null
          : DateTime.parse(json['cancelledAt'] as String),
      notes: json['notes'] as String?,
      cancellationReason: json['cancellationReason'] as String?,
      createdBy: (json['createdBy'] as num?)?.toInt(),
      updatedBy: (json['updatedBy'] as num?)?.toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$PosHeldSaleModelToJson(_PosHeldSaleModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'terminalId': instance.terminalId,
      'registerId': instance.registerId,
      'shiftId': instance.shiftId,
      'customerId': instance.customerId,
      'cashierId': instance.cashierId,
      'heldNumber': instance.heldNumber,
      'title': instance.title,
      'subtotal': instance.subtotal,
      'discountAmount': instance.discountAmount,
      'taxAmount': instance.taxAmount,
      'total': instance.total,
      'customerName': instance.customerName,
      'customerPhone': instance.customerPhone,
      'status': instance.status,
      'heldAt': instance.heldAt.toIso8601String(),
      'resumedAt': instance.resumedAt?.toIso8601String(),
      'cancelledAt': instance.cancelledAt?.toIso8601String(),
      'notes': instance.notes,
      'cancellationReason': instance.cancellationReason,
      'createdBy': instance.createdBy,
      'updatedBy': instance.updatedBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
