

import '../../../../../core/database/app_database.dart';
import '../models/coupon_usage_model.dart';

abstract class CouponUsagesLocalDataSource {
  Future<List<CouponUsageModel>> getAll();

  Future<List<CouponUsageModel>> getByCoupon(int couponId);

  Future<List<CouponUsageModel>> getBySale(int saleId);

  Future<List<CouponUsageModel>> getByCustomer(int customerId);

  Stream<List<CouponUsageModel>> watchByCoupon(int couponId);

  Future<int> getCustomerUsageCount({
    required int couponId,
    required int customerId,
  });

  Future<int> getTotalUsageCount(int couponId);

  Future<int> registerUsage(CouponUsagesCompanion entry);

  Future<bool> reverseUsage(int usageId);
}
