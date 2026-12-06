
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon_model.freezed.dart';

@freezed
abstract class CouponModel with _$CouponModel {
  const factory CouponModel({
    required int id,
    int? discountRuleId,
    required String code,
    required String name,
    required String discountType,
    required double discountValue,
    required double minimumPurchase,
    double? maximumDiscount,
    int? usageLimit,
    int? usageLimitPerCustomer,
    required int usageCount,
    DateTime? startsAt,
    DateTime? expiresAt,
    required bool isActive,
    String? description,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _CouponModel;
}
