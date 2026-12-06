
import 'package:fpdart/fpdart.dart';

import '../entities/coupon_usage.dart';
import '../entities/coupon_usage_input.dart';

abstract class CouponUsageRepository {
  Future<Either<String, List<CouponUsage>>> getAll();

  Future<Either<String, List<CouponUsage>>> getByCoupon(int couponId);

  Future<Either<String, List<CouponUsage>>> getBySale(int saleId);

  Future<Either<String, List<CouponUsage>>> getByCustomer(
    int customerId,
  );

  Stream<Either<String, List<CouponUsage>>> watchByCoupon(
    int couponId,
  );

  Future<Either<String, int>> getCustomerUsageCount({
    required int couponId,
    required int customerId,
  });

  Future<Either<String, int>> getTotalUsageCount(int couponId);

  TaskEither<String, int> registerUsage(CouponUsageInput input);

  TaskEither<String, bool> reverseUsage(int usageId);
}
