import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_tax.dart';

part 'product_tax_model.freezed.dart';
part 'product_tax_model.g.dart';

@freezed
abstract class ProductTaxModel with _$ProductTaxModel {
  const ProductTaxModel._();

  const factory ProductTaxModel({
    required int id,
    required int productId,
    required int taxId,
    @Default(true) bool isActive,
    required DateTime createdAt,
  }) = _ProductTaxModel;

  factory ProductTaxModel.fromJson(
    Map<String, dynamic> json,
  ) =>
      _$ProductTaxModelFromJson(json);

  ProductTax toEntity() {
    return ProductTax(
      id: id,
      productId: productId,
      taxId: taxId,
      isActive: isActive,
      createdAt: createdAt,
    );
  }
}
