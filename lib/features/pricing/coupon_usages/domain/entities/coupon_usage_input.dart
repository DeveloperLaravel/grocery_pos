
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_usage_input.freezed.dart';

@freezed
abstract class CouponUsageInput with _$CouponUsageInput {
  const factory CouponUsageInput({
    required int couponId,
    required int saleId,
    int? customerId,
    required String couponCode,
    required double discountAmount,
  }) = _CouponUsageInput;
}
