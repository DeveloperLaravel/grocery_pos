
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_stock_model.freezed.dart';
part 'product_stock_model.g.dart';

@freezed
abstract class ProductStockModel with _$ProductStockModel {
  const factory ProductStockModel({
    required int id,
    required int storeId,
    required int productId,

    @Default(0.0) double quantity,
    @Default(0.0) double reservedQuantity,
    @Default(0.0) double availableQuantity,

    @Default(0.0) double minStock,
    double? maxStock,

    @Default(0.0) double averageCost,
    @Default(0.0) double totalCost,

    @Default(true) bool isActive,

    DateTime? lastMovementAt,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _ProductStockModel;

  factory ProductStockModel.fromJson(Map<String, dynamic> json) =>
      _$ProductStockModelFromJson(json);
}
