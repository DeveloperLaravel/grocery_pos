
import 'package:freezed_annotation/freezed_annotation.dart';

part 'coupon.freezed.dart';

@freezed
abstract class Coupon with _$Coupon {
  const factory Coupon({
    required int id,
    int? discountRuleId,
    required String code,
    required String name,
    @Default('percentage') String discountType,
    required double discountValue,
    @Default(0.0) double minimumPurchase,
    double? maximumDiscount,
    int? usageLimit,
    int? usageLimitPerCustomer,
    @Default(0) int usageCount,
    DateTime? startsAt,
    DateTime? expiresAt,
    @Default(true) bool isActive,
    String? description,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Coupon;

  const Coupon._();

  bool get isPercentage => discountType == 'percentage';

  bool get isFixed => discountType == 'fixed';

  bool get isExpired {
    return expiresAt != null &&
        DateTime.now().isAfter(expiresAt!);
  }

  bool get isNotStarted {
    return startsAt != null &&
        DateTime.now().isBefore(startsAt!);
  }

  bool get hasUsageLimit {
    return usageLimit != null &&
        usageCount >= usageLimit!;
  }

  bool get isAvailable {
    return isActive &&
        !isExpired &&
        !isNotStarted &&
        !hasUsageLimit;
  }
}
