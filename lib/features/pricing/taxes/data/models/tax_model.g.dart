// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tax_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaxModel _$TaxModelFromJson(Map<String, dynamic> json) => _TaxModel(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      code: json['code'] as String?,
      taxType: json['taxType'] as String? ?? 'percentage',
      rate: (json['rate'] as num).toDouble(),
      isInclusive: json['isInclusive'] as bool? ?? false,
      isCompound: json['isCompound'] as bool? ?? false,
      isDefault: json['isDefault'] as bool? ?? false,
      isActive: json['isActive'] as bool? ?? true,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$TaxModelToJson(_TaxModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'taxType': instance.taxType,
      'rate': instance.rate,
      'isInclusive': instance.isInclusive,
      'isCompound': instance.isCompound,
      'isDefault': instance.isDefault,
      'isActive': instance.isActive,
      'description': instance.description,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
