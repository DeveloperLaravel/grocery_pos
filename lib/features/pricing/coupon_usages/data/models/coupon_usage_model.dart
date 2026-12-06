
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_usage_model.freezed.dart';

@freezed
abstract class CouponUsageModel with _$CouponUsageModel {
  const factory CouponUsageModel({
    required int id,
    required int couponId,
    required int saleId,
    int? customerId,
    required String couponCode,
    required double discountAmount,
    required DateTime usedAt,
    required String status,
  }) = _CouponUsageModel;
}
