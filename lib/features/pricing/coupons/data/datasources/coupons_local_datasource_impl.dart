import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/pricing/coupons_dao.dart';
import '../mappers/coupon_mapper.dart';
import '../models/coupon_model.dart';
import 'coupons_local_datasource.dart';

@LazySingleton(as: CouponsLocalDataSource)
class CouponsLocalDataSourceImpl implements CouponsLocalDataSource {
  final CouponsDao _dao;

  CouponsLocalDataSourceImpl(this._dao);

  @override
  Future<List<CouponModel>> getAll() async {
    final result = await _dao.getAll();
    return result.map(CouponMapper.fromDb).toList();
  }

  @override
  Stream<List<CouponModel>> watchAll() {
    return _dao.watchAll().map(
          (items) => items.map(CouponMapper.fromDb).toList(),
        );
  }

  @override
  Future<CouponModel?> getById(int id) async {
    final result = await _dao.getById(id);
    return result == null ? null : CouponMapper.fromDb(result);
  }

  @override
  Future<CouponModel?> getByCode(String code) async {
    final result = await _dao.getByCode(code);
    return result == null ? null : CouponMapper.fromDb(result);
  }

  @override
  Future<List<CouponModel>> getActiveCoupons() async {
    final result = await _dao.getActiveCoupons();
    return result.map(CouponMapper.fromDb).toList();
  }

  @override
  Future<CouponModel?> validateCoupon(String code) async {
    final result = await _dao.validateCoupon(code);
    return result == null ? null : CouponMapper.fromDb(result);
  }

  @override
  Future<List<CouponModel>> search(String query) async {
    final result = await _dao.search(query);
    return result.map(CouponMapper.fromDb).toList();
  }

  @override
  Future<int> insertCoupon(entry) {
    return _dao.insertCoupon(entry);
  }

  @override
  Future<bool> updateCoupon(int id, entry) {
    return _dao.updateCoupon(id, entry);
  }

  @override
  Future<bool> setActive(int id, bool active) {
    return _dao.setActive(id, active);
  }

  @override
  Future<int> deleteCoupon(int id) {
    return _dao.deleteCoupon(id);
  }
}
