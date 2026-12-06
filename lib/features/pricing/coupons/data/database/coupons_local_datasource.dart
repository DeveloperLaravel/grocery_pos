

import '../../../../../core/database/app_database.dart';
import '../model/coupon_model.dart';

abstract class CouponsLocalDataSource {
  Future<List<CouponModel>> getAll();

  Stream<List<CouponModel>> watchAll();

  Future<CouponModel?> getById(int id);

  Future<CouponModel?> getByCode(String code);

  Future<List<CouponModel>> getActiveCoupons();

  Future<CouponModel?> validateCoupon(String code);

  Future<List<CouponModel>> search(String query);

  Future<int> insertCoupon(CouponsCompanion entry);

  Future<bool> updateCoupon(int id, CouponsCompanion entry);

  Future<bool> setActive(int id, bool active);

  Future<int> deleteCoupon(int id);
}
