
import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_order.freezed.dart';

@freezed
abstract class PurchaseItem with _$PurchaseItem {
  const factory PurchaseItem({
    required int id,
    required int purchaseOrderId,
    required int productId,
    int? productUnitId,

    required String productName,
    required String unitName,

    required double quantity,
    required double conversionFactor,
    required double baseQuantity,

    required double unitPrice,
    required double baseUnitCost,
    required double total,

    String? notes,
  }) = _PurchaseItem;

  const PurchaseItem._();

  double get calculatedBaseQuantity =>
      quantity * conversionFactor;

  double get calculatedBaseUnitCost =>
      conversionFactor > 0
          ? unitPrice / conversionFactor
          : 0;

  double get calculatedTotal =>
      quantity * unitPrice;
}
