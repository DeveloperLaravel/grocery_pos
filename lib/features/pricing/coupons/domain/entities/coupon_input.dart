
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_input.freezed.dart';

@freezed
abstract class CouponInput with _$CouponInput {
  const factory CouponInput({
    int? discountRuleId,
    required String code,
    required String name,
    @Default('percentage') String discountType,
    required double discountValue,
    @Default(0.0) double minimumPurchase,
    double? maximumDiscount,
    int? usageLimit,
    int? usageLimitPerCustomer,
    DateTime? startsAt,
    DateTime? expiresAt,
    @Default(true) bool isActive,
    String? description,
  }) = _CouponInput;
}
