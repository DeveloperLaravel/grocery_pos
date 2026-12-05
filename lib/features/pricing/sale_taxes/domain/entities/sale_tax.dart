
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sale_tax.freezed.dart';

@freezed
abstract class SaleTax with _$SaleTax {
  const factory SaleTax({
    required int id,
    required int saleId,
    int? taxId,
    int? productId,
    required String taxName,
    required double taxRate,
    @Default('percentage') String taxType,
    required double taxableAmount,
    required double taxAmount,
    @Default(false) bool isInclusive,
    required DateTime createdAt,
  }) = _SaleTax;
}
