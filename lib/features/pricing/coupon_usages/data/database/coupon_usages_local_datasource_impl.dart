import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/pricing/coupon_usages_dao.dart';
import '../mappers/coupon_usage_mapper.dart';
import '../models/coupon_usage_model.dart';
import 'coupon_usages_local_datasource.dart';

@LazySingleton(as: CouponUsagesLocalDataSource)
class CouponUsagesLocalDataSourceImpl implements CouponUsagesLocalDataSource {
  final CouponUsagesDao _dao;

  CouponUsagesLocalDataSourceImpl(this._dao);

  @override
  Future<List<CouponUsageModel>> getAll() async {
    final result = await _dao.getAll();
    return result.map(CouponUsageMapper.fromDb).toList();
  }

  @override
  Future<List<CouponUsageModel>> getByCoupon(int couponId) async {
    final result = await _dao.getByCoupon(couponId);
    return result.map(CouponUsageMapper.fromDb).toList();
  }

  @override
  Future<List<CouponUsageModel>> getBySale(int saleId) async {
    final result = await _dao.getBySale(saleId);
    return result.map(CouponUsageMapper.fromDb).toList();
  }

  @override
  Future<List<CouponUsageModel>> getByCustomer(int customerId) async {
    final result = await _dao.getByCustomer(customerId);
    return result.map(CouponUsageMapper.fromDb).toList();
  }

  @override
  Stream<List<CouponUsageModel>> watchByCoupon(int couponId) {
    return _dao.watchByCoupon(couponId).map(
          (items) => items.map(CouponUsageMapper.fromDb).toList(),
        );
  }

  @override
  Future<int> getCustomerUsageCount({
    required int couponId,
    required int customerId,
  }) {
    return _dao.getCustomerUsageCount(
      couponId: couponId,
      customerId: customerId,
    );
  }

  @override
  Future<int> getTotalUsageCount(int couponId) {
    return _dao.getTotalUsageCount(couponId);
  }

  @override
  Future<int> registerUsage(entry) {
    return _dao.registerUsage(entry);
  }

  @override
  Future<bool> reverseUsage(int usageId) {
    return _dao.reverseUsage(usageId);
  }
}
