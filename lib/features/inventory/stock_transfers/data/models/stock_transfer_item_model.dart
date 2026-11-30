
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_transfer_item_model.freezed.dart';

@freezed
abstract class StockTransferItemModel
    with _$StockTransferItemModel {
  const factory StockTransferItemModel({
    required int id,
    required int transferId,
    required int productId,
    int? productUnitId,

    required String unitName,

    required double enteredQuantity,
    required double conversionFactor,
    required double baseQuantity,

    required double shippedQuantity,
    required double receivedQuantity,

    required double unitCost,
    required double totalCost,

    String? note,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StockTransferItemModel;
}
