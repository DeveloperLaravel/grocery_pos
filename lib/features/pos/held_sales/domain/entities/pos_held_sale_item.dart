
import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_held_sale_item.freezed.dart';

@freezed
abstract class PosHeldSaleItem with _$PosHeldSaleItem {
  const factory PosHeldSaleItem({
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
  }) = _PosHeldSaleItem;
}
