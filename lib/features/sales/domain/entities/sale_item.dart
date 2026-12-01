
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sale_item.freezed.dart';

@freezed
abstract class SaleItem with _$SaleItem {
  const factory SaleItem({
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
  }) = _SaleItem;
}
