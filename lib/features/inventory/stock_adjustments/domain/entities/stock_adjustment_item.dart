
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_adjustment_item.freezed.dart';

@freezed
abstract class StockAdjustmentItem with _$StockAdjustmentItem {
  const factory StockAdjustmentItem({
    required int id,
    required int adjustmentId,
    required int productId,
    int? productUnitId,

    required String unitName,

    required double enteredQuantity,
    required double conversionFactor,
    required double baseQuantity,

    required double unitCost,
    required double totalCost,

    String? reason,
    String? note,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StockAdjustmentItem;
}