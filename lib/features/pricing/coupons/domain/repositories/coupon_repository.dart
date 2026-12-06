
import 'package:fpdart/fpdart.dart';

import '../entities/coupon.dart';
import '../entities/coupon_input.dart';

abstract class CouponRepository {
  Future<Either<String, List<Coupon>>> getAll();

  Stream<Either<String, List<Coupon>>> watchAll();

  Future<Either<String, Coupon?>> getById(int id);

  Future<Either<String, Coupon?>> getByCode(String code);

  Future<Either<String, List<Coupon>>> getActiveCoupons();

  Future<Either<String, Coupon?>> validateCoupon(String code);

  Future<Either<String, List<Coupon>>> search(String query);

  TaskEither<String, int> create(CouponInput input);

  TaskEither<String, bool> update(Coupon coupon);

  TaskEither<String, bool> setActive(int id, bool active);

  TaskEither<String, int> delete(int id);
}
