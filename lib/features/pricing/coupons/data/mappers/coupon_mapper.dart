
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/coupon.dart';
import '../../domain/entities/coupon_input.dart';
import '../model/coupon_model.dart';

class CouponMapper {
  static CouponModel fromDb(CouponDb db) {
    return CouponModel(
      id: db.id,
      discountRuleId: db.discountRuleId,
      code: db.code,
      name: db.name,
      discountType: db.discountType,
      discountValue: db.discountValue,
      minimumPurchase: db.minimumPurchase,
      maximumDiscount: db.maximumDiscount,
      usageLimit: db.usageLimit,
      usageLimitPerCustomer: db.usageLimitPerCustomer,
      usageCount: db.usageCount,
      startsAt: db.startsAt,
      expiresAt: db.expiresAt,
      isActive: db.isActive,
      description: db.description,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static Coupon toEntity(CouponModel model) {
    return Coupon(
      id: model.id,
      discountRuleId: model.discountRuleId,
      code: model.code,
      name: model.name,
      discountType: model.discountType,
      discountValue: model.discountValue,
      minimumPurchase: model.minimumPurchase,
      maximumDiscount: model.maximumDiscount,
      usageLimit: model.usageLimit,
      usageLimitPerCustomer: model.usageLimitPerCustomer,
      usageCount: model.usageCount,
      startsAt: model.startsAt,
      expiresAt: model.expiresAt,
      isActive: model.isActive,
      description: model.description,
      createdAt: model.createdAt,
      updatedAt: model.updatedAt,
    );
  }

  static CouponsCompanion toInsert(CouponInput input) {
    return CouponsCompanion.insert(
      discountRuleId: Value(input.discountRuleId),
      code: input.code.trim().toUpperCase(),
      name: input.name.trim(),
      discountType: Value(input.discountType),
      discountValue: input.discountValue,
      minimumPurchase: Value(input.minimumPurchase),
      maximumDiscount: Value(input.maximumDiscount),
      usageLimit: Value(input.usageLimit),
      usageLimitPerCustomer: Value(input.usageLimitPerCustomer),
      startsAt: Value(input.startsAt),
      expiresAt: Value(input.expiresAt),
      isActive: Value(input.isActive),
      description: Value(input.description),
    );
  }

  static CouponsCompanion toUpdate(Coupon coupon) {
    return CouponsCompanion(
      discountRuleId: Value(coupon.discountRuleId),
      code: Value(coupon.code.trim().toUpperCase()),
      name: Value(coupon.name.trim()),
      discountType: Value(coupon.discountType),
      discountValue: Value(coupon.discountValue),
      minimumPurchase: Value(coupon.minimumPurchase),
      maximumDiscount: Value(coupon.maximumDiscount),
      usageLimit: Value(coupon.usageLimit),
      usageLimitPerCustomer: Value(coupon.usageLimitPerCustomer),
      startsAt: Value(coupon.startsAt),
      expiresAt: Value(coupon.expiresAt),
      isActive: Value(coupon.isActive),
      description: Value(coupon.description),
      updatedAt: Value(DateTime.now()),
    );
  }
}
