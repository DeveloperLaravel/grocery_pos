
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sale_tax.dart';

part 'sale_tax_model.freezed.dart';

@freezed
abstract class SaleTaxModel with _$SaleTaxModel {
  const SaleTaxModel._();

  const factory SaleTaxModel({
    required int id,
    required int saleId,
    int? taxId,
    int? productId,
    required String taxName,
    required double taxRate,
    @Default('percentage') String taxType,
    required double taxableAmount,
    required double taxAmount,
    @Default(false) bool isInclusive,
    required DateTime createdAt,
  }) = _SaleTaxModel;

  factory SaleTaxModel.fromEntity(SaleTax entity) {
    return SaleTaxModel(
      id: entity.id,
      saleId: entity.saleId,
      taxId: entity.taxId,
      productId: entity.productId,
      taxName: entity.taxName,
      taxRate: entity.taxRate,
      taxType: entity.taxType,
      taxableAmount: entity.taxableAmount,
      taxAmount: entity.taxAmount,
      isInclusive: entity.isInclusive,
      createdAt: entity.createdAt,
    );
  }

  SaleTax toEntity() {
    return SaleTax(
      id: id,
      saleId: saleId,
      taxId: taxId,
      productId: productId,
      taxName: taxName,
      taxRate: taxRate,
      taxType: taxType,
      taxableAmount: taxableAmount,
      taxAmount: taxAmount,
      isInclusive: isInclusive,
      createdAt: createdAt,
    );
  }
}
