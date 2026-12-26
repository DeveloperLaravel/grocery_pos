// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_count_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockCountModel _$StockCountModelFromJson(Map<String, dynamic> json) =>
    _StockCountModel(
      id: (json['id'] as num).toInt(),
      countNumber: json['countNumber'] as String,
      storeId: (json['storeId'] as num).toInt(),
      status: json['status'] as String? ?? 'draft',
      countDate: DateTime.parse(json['countDate'] as String),
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      approvedAt: json['approvedAt'] == null
          ? null
          : DateTime.parse(json['approvedAt'] as String),
      appliedAt: json['appliedAt'] == null
          ? null
          : DateTime.parse(json['appliedAt'] as String),
      isBlindCount: json['isBlindCount'] as bool? ?? false,
      freezeStock: json['freezeStock'] as bool? ?? false,
      note: json['note'] as String?,
      createdBy: json['createdBy'] as String?,
      countedBy: json['countedBy'] as String?,
      approvedBy: json['approvedBy'] as String?,
      appliedBy: json['appliedBy'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => StockCountItemModel.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$StockCountModelToJson(_StockCountModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'countNumber': instance.countNumber,
      'storeId': instance.storeId,
      'status': instance.status,
      'countDate': instance.countDate.toIso8601String(),
      'startedAt': instance.startedAt?.toIso8601String(),
      'completedAt': instance.completedAt?.toIso8601String(),
      'approvedAt': instance.approvedAt?.toIso8601String(),
      'appliedAt': instance.appliedAt?.toIso8601String(),
      'isBlindCount': instance.isBlindCount,
      'freezeStock': instance.freezeStock,
      'note': instance.note,
      'createdBy': instance.createdBy,
      'countedBy': instance.countedBy,
      'approvedBy': instance.approvedBy,
      'appliedBy': instance.appliedBy,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'items': instance.items,
    };
