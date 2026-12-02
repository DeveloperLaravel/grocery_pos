
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/pos_held_sale_item.dart';

part 'pos_held_sale_item_model.freezed.dart';
part 'pos_held_sale_item_model.g.dart';

@freezed
abstract class PosHeldSaleItemModel with _$PosHeldSaleItemModel {
  const PosHeldSaleItemModel._();

  const factory PosHeldSaleItemModel({
    required int id,
    required int heldSaleId,
    required int productId,
    int? productUnitId,
    required String productName,
    String? productCode,
    String? barcode,
    required String unitName,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required double unitPrice,
    required double baseUnitPrice,
    required double discountPercent,
    required double discountAmount,
    required double taxPercent,
    required double taxAmount,
    required double subtotal,
    required double total,
    required int sortOrder,
    String? notes,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PosHeldSaleItemModel;

  factory PosHeldSaleItemModel.fromJson(Map<String, dynamic> json) =>
      _$PosHeldSaleItemModelFromJson(json);

  factory PosHeldSaleItemModel.fromEntity(PosHeldSaleItem entity) {
    return PosHeldSaleItemModel(
      id: entity.id,
      heldSaleId: entity.heldSaleId,
      productId: entity.productId,
      productUnitId: entity.productUnitId,
      productName: entity.productName,
      productCode: entity.productCode,
      barcode: entity.barcode,
      unitName: entity.unitName,
      quantity: entity.quantity,
      conversionFactor: entity.conversionFactor,
      baseQuantity: entity.baseQuantity,
      unitPrice: entity.unitPrice,
      baseUnitPrice: entity.baseUnitPrice,
      discountPercent: entity.discountPercent,
      discountAmount: entity.discountAmount,
      taxPercent: entity.taxPercent,
      taxAmount: entity.taxAmount,
      subtotal: entity.subtotal,
      total: entity.total,
      sortOrder: entity.sortOrder,
      notes: entity.notes,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  PosHeldSaleItem toEntity() {
    return PosHeldSaleItem(
      id: id,
      heldSaleId: heldSaleId,
      productId: productId,
      productUnitId: productUnitId,
      productName: productName,
      productCode: productCode,
      barcode: barcode,
      unitName: unitName,
      quantity: quantity,
      conversionFactor: conversionFactor,
      baseQuantity: baseQuantity,
      unitPrice: unitPrice,
      baseUnitPrice: baseUnitPrice,
      discountPercent: discountPercent,
      discountAmount: discountAmount,
      taxPercent: taxPercent,
      taxAmount: taxAmount,
      subtotal: subtotal,
      total: total,
      sortOrder: sortOrder,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
