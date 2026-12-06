
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/coupon.dart';

part 'coupons_state.freezed.dart';

@freezed
sealed class CouponsState with _$CouponsState {
  const factory CouponsState.initial() = CouponsInitial;

  const factory CouponsState.loading() = CouponsLoading;

  const factory CouponsState.loaded({
    required List<Coupon> coupons,
  }) = CouponsLoaded;

  const factory CouponsState.activeLoaded({
    required List<Coupon> coupons,
  }) = CouponsActiveLoaded;

  const factory CouponsState.searchLoaded({
    required List<Coupon> coupons,
    required String query,
  }) = CouponsSearchLoaded;

  const factory CouponsState.selected({
    required Coupon? coupon,
  }) = CouponSelected;

  const factory CouponsState.validationResult({
    required Coupon? coupon,
    required String code,
  }) = CouponValidationResult;

  const factory CouponsState.operationSuccess({
    required String message,
    int? id,
  }) = CouponsOperationSuccess;

  const factory CouponsState.deleted({
    required int id,
  }) = CouponDeleted;

  const factory CouponsState.error({
    required String message,
  }) = CouponsError;
}
