
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/coupon_usage.dart';
import '../../domain/entities/coupon_usage_input.dart';

part 'coupon_usages_event.freezed.dart';

@freezed
sealed class CouponUsagesEvent with _$CouponUsagesEvent {
  // Load all
  const factory CouponUsagesEvent.loadAll() = LoadAllCouponUsagesEvent;

  // Load by coupon
  const factory CouponUsagesEvent.loadByCoupon(int couponId) =
      LoadCouponUsagesByCouponEvent;

  // Load by sale
  const factory CouponUsagesEvent.loadBySale(int saleId) =
      LoadCouponUsagesBySaleEvent;

  // Load by customer
  const factory CouponUsagesEvent.loadByCustomer(int customerId) =
      LoadCouponUsagesByCustomerEvent;

  // Watch by coupon
  const factory CouponUsagesEvent.watchByCoupon(int couponId) =
      WatchCouponUsagesEvent;

  // Receive stream updates
  const factory CouponUsagesEvent.watchUpdated(
    List<CouponUsage> usages,
  ) = WatchUpdatedCouponUsagesEvent;

  // Get customer usage count
  const factory CouponUsagesEvent.getCustomerUsageCount({
    required int couponId,
    required int customerId,
  }) = GetCustomerCouponUsageCountEvent;

  // Get total usage count
  const factory CouponUsagesEvent.getTotalUsageCount(int couponId) =
      GetTotalCouponUsageCountEvent;

  // Register usage
  const factory CouponUsagesEvent.register(
    CouponUsageInput input,
  ) = RegisterCouponUsageEvent;

  // Reverse usage
  const factory CouponUsagesEvent.reverse(int usageId) =
      ReverseCouponUsageEvent;
      const factory CouponUsagesEvent.watchFailed(
  String message,
) = WatchFailedCouponUsagesEvent;

  // Clear
  const factory CouponUsagesEvent.clear() = ClearCouponUsagesEvent;
}
