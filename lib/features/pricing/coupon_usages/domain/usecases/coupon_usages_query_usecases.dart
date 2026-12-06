
import 'package:injectable/injectable.dart';

import '../repositories/coupon_usage_repository.dart';

// GET ALL

@lazySingleton
class GetAllCouponUsages {
  final CouponUsageRepository _repository;

  GetAllCouponUsages(this._repository);

  Future call() => _repository.getAll();
}

// GET BY COUPON

@lazySingleton
class GetCouponUsagesByCoupon {
  final CouponUsageRepository _repository;

  GetCouponUsagesByCoupon(this._repository);

  Future call(int couponId) {
    return _repository.getByCoupon(couponId);
  }
}

// GET BY SALE

@lazySingleton
class GetCouponUsagesBySale {
  final CouponUsageRepository _repository;

  GetCouponUsagesBySale(this._repository);

  Future call(int saleId) {
    return _repository.getBySale(saleId);
  }
}

// GET BY CUSTOMER

@lazySingleton
class GetCouponUsagesByCustomer {
  final CouponUsageRepository _repository;

  GetCouponUsagesByCustomer(this._repository);

  Future call(int customerId) {
    return _repository.getByCustomer(customerId);
  }
}

// WATCH BY COUPON

@lazySingleton
class WatchCouponUsages {
  final CouponUsageRepository _repository;

  WatchCouponUsages(this._repository);

  Stream call(int couponId) {
    return _repository.watchByCoupon(couponId);
  }
}

// CUSTOMER USAGE COUNT

@lazySingleton
class GetCustomerCouponUsageCount {
  final CouponUsageRepository _repository;

  GetCustomerCouponUsageCount(this._repository);

  Future call({
    required int couponId,
    required int customerId,
  }) {
    return _repository.getCustomerUsageCount(
      couponId: couponId,
      customerId: customerId,
    );
  }
}

// TOTAL USAGE COUNT

@lazySingleton
class GetTotalCouponUsageCount {
  final CouponUsageRepository _repository;

  GetTotalCouponUsageCount(this._repository);

  Future call(int couponId) {
    return _repository.getTotalUsageCount(couponId);
  }
}
