
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_count_item.freezed.dart';

@freezed
abstract class StockCountItem with _$StockCountItem {
  const factory StockCountItem({
    required int id,
    required int countId,
    required int productId,
    int? productUnitId,

    required String unitName,
    required double conversionFactor,

    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,

    required double unitCost,

    String? note,
    DateTime? countedAt,
    String? countedBy,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StockCountItem;

  const StockCountItem._();

  bool get isCounted => countedQuantity != null;

  bool get isPending => countedQuantity == null;

  bool get hasDifference =>
      difference != null && difference != 0;

  bool get isSurplus =>
      difference != null && difference! > 0;

  bool get isShortage =>
      difference != null && difference! < 0;

  double get differenceValue => difference ?? 0;

  double get differenceCost =>
      differenceValue * unitCost;
}
