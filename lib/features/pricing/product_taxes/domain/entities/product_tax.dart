import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_tax.freezed.dart';

@freezed
abstract class ProductTax with _$ProductTax {
  const factory ProductTax({
    required int id,
    required int productId,
    required int taxId,
    @Default(true) bool isActive,
    required DateTime createdAt,
  }) = _ProductTax;
}
