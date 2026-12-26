import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/coupon.dart';
import '../../domain/entities/coupon_input.dart';

part 'coupons_event.freezed.dart';

@freezed
sealed class CouponsEvent with _$CouponsEvent {
  // Load all coupons
  const factory CouponsEvent.loadAll() = LoadAllCouponsEvent;

  // Watch all coupons
  const factory CouponsEvent.watchAll() = WatchAllCouponsEvent;

  // Get coupon by ID
  const factory CouponsEvent.getById(int id) = GetCouponByIdEvent;

  // Get coupon by code
  const factory CouponsEvent.getByCode(String code) = GetCouponByCodeEvent;

  // Get active coupons
  const factory CouponsEvent.loadActive() = LoadActiveCouponsEvent;

  // Validate coupon
  const factory CouponsEvent.validate(String code) = ValidateCouponEvent;

  // Search coupons
  const factory CouponsEvent.search(String query) = SearchCouponsEvent;

  // Create coupon
  const factory CouponsEvent.create(CouponInput input) = CreateCouponEvent;

  // Update coupon
  const factory CouponsEvent.update(Coupon coupon) = UpdateCouponEvent;
  const factory CouponsEvent.watchUpdated(
    List<Coupon> coupons,
  ) = WatchUpdatedCouponsEvent;
  // Activate / Deactivate
  const factory CouponsEvent.setActive({
    required int id,
    required bool active,
  }) = SetCouponActiveEvent;

  const factory CouponsEvent.watchFailed(
    String message,
  ) = WatchFailedCouponsEvent;
  // Delete coupon
  const factory CouponsEvent.delete(int id) = DeleteCouponEvent;

  // Clear selected coupon
  const factory CouponsEvent.clearSelected() = ClearSelectedCouponEvent;

  // Clear message
  const factory CouponsEvent.clearMessage() = ClearCouponsMessageEvent;
}
