
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_count_item.dart';

part 'stock_count_item_model.freezed.dart';
part 'stock_count_item_model.g.dart';

@freezed
abstract class StockCountItemModel with _$StockCountItemModel {
  const factory StockCountItemModel({
    required int id,
    required int countId,
    required int productId,
    int? productUnitId,

    required String unitName,
    @Default(1.0) double conversionFactor,

    required double systemQuantity,
    double? countedEnteredQuantity,
    double? countedQuantity,
    double? difference,

    @Default(0.0) double unitCost,

    String? note,
    DateTime? countedAt,
    String? countedBy,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _StockCountItemModel;

  factory StockCountItemModel.fromJson(
    Map<String, dynamic> json,
  ) => _$StockCountItemModelFromJson(json);
}

extension StockCountItemModelMapper on StockCountItemModel {
  StockCountItem toEntity() {
    return StockCountItem(
      id: id,
      countId: countId,
      productId: productId,
      productUnitId: productUnitId,
      unitName: unitName,
      conversionFactor: conversionFactor,
      systemQuantity: systemQuantity,
      countedEnteredQuantity: countedEnteredQuantity,
      countedQuantity: countedQuantity,
      difference: difference,
      unitCost: unitCost,
      note: note,
      countedAt: countedAt,
      countedBy: countedBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
