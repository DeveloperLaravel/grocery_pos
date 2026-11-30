import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../domain/entities/product/product.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
abstract class ProductModel with _$ProductModel implements Product {
  const factory ProductModel({
    @Default(0) int id,
    required String name,
    String? description,
    int? categoryId,
    int? brandId,
    @Default('piece') String productType,
    @Default('piece') String baseUnit,
    @Default(false) bool allowDecimalQuantity,
    @Default(0.0) double costPrice,
    @Default(0.0) double salePrice,
    @Default(5.0) double minStock,
    @Default(0.0) double quantity,
    @Default(true) bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);
}
