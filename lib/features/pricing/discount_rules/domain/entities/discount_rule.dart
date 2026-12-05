
import 'package:freezed_annotation/freezed_annotation.dart';

part 'discount_rule.freezed.dart';

enum DiscountType {
  percentage,
  fixed,
}

enum DiscountAppliesTo {
  invoice,
  product,
  category,
}

@freezed
abstract class DiscountRule with _$DiscountRule {
  const factory DiscountRule({
    required int id,
    required String name,
    String? code,
    @Default(DiscountType.percentage)
    DiscountType discountType,
    @Default(DiscountAppliesTo.invoice)
    DiscountAppliesTo appliesTo,
    int? productId,
    required double discountValue,
    @Default(0) double minimumAmount,
    double? maximumDiscount,
    @Default(0) double minimumQuantity,
    @Default(false) bool allowWithOtherDiscounts,
    DateTime? startsAt,
    DateTime? endsAt,
    @Default(0) int priority,
    @Default(true) bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _DiscountRule;
}
