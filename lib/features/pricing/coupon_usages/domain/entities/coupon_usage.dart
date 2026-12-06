
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_usage.freezed.dart';

@freezed
abstract class CouponUsage with _$CouponUsage {
  const factory CouponUsage({
    required int id,
    required int couponId,
    required int saleId,
    int? customerId,
    required String couponCode,
    required double discountAmount,
    required DateTime usedAt,
    @Default('used') String status,
  }) = _CouponUsage;

  const CouponUsage._();

  bool get isUsed => status == 'used';

  bool get isReversed => status == 'reversed';
}
