
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/coupon_usage.dart';
import '../../domain/entities/coupon_usage_input.dart';
import '../models/coupon_usage_model.dart';

class CouponUsageMapper {
  static CouponUsageModel fromDb(CouponUsageDb db) {
    return CouponUsageModel(
      id: db.id,
      couponId: db.couponId,
      saleId: db.saleId,
      customerId: db.customerId,
      couponCode: db.couponCode,
      discountAmount: db.discountAmount,
      usedAt: db.usedAt,
      status: db.status,
    );
  }

  static CouponUsage toEntity(CouponUsageModel model) {
    return CouponUsage(
      id: model.id,
      couponId: model.couponId,
      saleId: model.saleId,
      customerId: model.customerId,
      couponCode: model.couponCode,
      discountAmount: model.discountAmount,
      usedAt: model.usedAt,
      status: model.status,
    );
  }

  static CouponUsagesCompanion toInsert(
    CouponUsageInput input,
  ) {
    return CouponUsagesCompanion.insert(
      couponId: input.couponId,
      saleId: input.saleId,
      customerId: Value(input.customerId),
      couponCode: input.couponCode.trim().toUpperCase(),
      discountAmount: input.discountAmount,
    );
  }
}
