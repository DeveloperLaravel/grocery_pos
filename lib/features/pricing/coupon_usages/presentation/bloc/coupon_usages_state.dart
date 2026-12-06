
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/coupon_usage.dart';

part 'coupon_usages_state.freezed.dart';

@freezed
sealed class CouponUsagesState with _$CouponUsagesState {
  const factory CouponUsagesState.initial() = CouponUsagesInitial;

  const factory CouponUsagesState.loading() = CouponUsagesLoading;

  const factory CouponUsagesState.loaded({
    required List<CouponUsage> usages,
  }) = CouponUsagesLoaded;

  const factory CouponUsagesState.countLoaded({
    required int count,
    required int couponId,
    int? customerId,
  }) = CouponUsageCountLoaded;

  const factory CouponUsagesState.operationSuccess({
    required String message,
    int? id,
  }) = CouponUsagesOperationSuccess;

  const factory CouponUsagesState.reversed({
    required int usageId,
  }) = CouponUsageReversed;

  const factory CouponUsagesState.error({
    required String message,
  }) = CouponUsagesError;
}
