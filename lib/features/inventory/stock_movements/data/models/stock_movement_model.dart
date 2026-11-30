
import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_movement_model.freezed.dart';
part 'stock_movement_model.g.dart';

@freezed
abstract class StockMovementModel with _$StockMovementModel {
  const factory StockMovementModel({
    required int id,
    required int storeId,
    required int productId,
    int? productUnitId,
    String? movementNumber,
    required String movementType,
    String? referenceType,
    int? referenceId,
    required double enteredQuantity,
    required double conversionFactor,
    required double quantity,
    required String unitName,
    required double previousQuantity,
    required double newQuantity,
    required double unitCost,
    required double totalCost,
    String? note,
    int? createdBy,
    required DateTime movementDate,
    required DateTime createdAt,
  }) = _StockMovementModel;

  factory StockMovementModel.fromJson(Map<String, dynamic> json) =>
      _$StockMovementModelFromJson(json);
}
