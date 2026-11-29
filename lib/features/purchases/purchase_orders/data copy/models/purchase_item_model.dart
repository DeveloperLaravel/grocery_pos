
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/purchase_item.dart';

part 'purchase_item_model.freezed.dart';

@freezed
class PurchaseItemModel with _$PurchaseItemModel implements PurchaseItem {
  const factory PurchaseItemModel({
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
  }) = _PurchaseItemModel;
}
