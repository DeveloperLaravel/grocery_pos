
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_unit.dart';

part 'product_unit_model.freezed.dart';

@freezed
abstract class ProductUnitModel
    with _$ProductUnitModel
    implements ProductUnit {
  const factory ProductUnitModel({
    required int id,
    required int productId,
    required String unitName,
    @Default(1.0) double conversionFactor,
    @Default(0.0) double costPrice,
    @Default(0.0) double salePrice,
    @Default(false) bool isBaseUnit,
    @Default(false) bool isDefault,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProductUnitModel;
}
