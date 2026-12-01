
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sale_item.dart';

part 'sale_item_model.freezed.dart';

@freezed
abstract class SaleItemModel with _$SaleItemModel {
  const SaleItemModel._();

  const factory SaleItemModel({
    required int id,
    required int saleId,
    required int productId,
    int? productUnitId,
    required String productName,
    String? unitName,
    required double quantity,
    @Default(1.0) double conversionFactor,
    @Default(0.0) double baseQuantity,
    @Default(0.0) double unitPrice,
    @Default(0.0) double costPrice,
    @Default(0.0) double subtotal,
    @Default(0.0) double discountAmount,
    @Default(0.0) double taxAmount,
    @Default(0.0) double total,
  }) = _SaleItemModel;

  factory SaleItemModel.fromEntity(SaleItem entity) {
    return SaleItemModel(
      id: entity.id,
      saleId: entity.saleId,
      productId: entity.productId,
      productUnitId: entity.productUnitId,
      productName: entity.productName,
      unitName: entity.unitName,
      quantity: entity.quantity,
      conversionFactor: entity.conversionFactor,
      baseQuantity: entity.baseQuantity,
      unitPrice: entity.unitPrice,
      costPrice: entity.costPrice,
      subtotal: entity.subtotal,
      discountAmount: entity.discountAmount,
      taxAmount: entity.taxAmount,
      total: entity.total,
    );
  }

  SaleItem toEntity() {
    return SaleItem(
      id: id,
      saleId: saleId,
      productId: productId,
      productUnitId: productUnitId,
      productName: productName,
      unitName: unitName,
      quantity: quantity,
      conversionFactor: conversionFactor,
      baseQuantity: baseQuantity,
      unitPrice: unitPrice,
      costPrice: costPrice,
      subtotal: subtotal,
      discountAmount: discountAmount,
      taxAmount: taxAmount,
      total: total,
    );
  }
}
