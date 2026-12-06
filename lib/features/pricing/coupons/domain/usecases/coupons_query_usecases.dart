
import 'package:injectable/injectable.dart';

import '../repositories/coupon_repository.dart';

// GET ALL

@lazySingleton
class GetAllCoupons {
  final CouponRepository _repository;

  GetAllCoupons(this._repository);

  Future call() => _repository.getAll();
}

// WATCH ALL

@lazySingleton
class WatchAllCoupons {
  final CouponRepository _repository;

  WatchAllCoupons(this._repository);

  Stream call() => _repository.watchAll();
}

// GET BY ID

@lazySingleton
class GetCouponById {
  final CouponRepository _repository;

  GetCouponById(this._repository);

  Future call(int id) => _repository.getById(id);
}

// GET BY CODE

@lazySingleton
class GetCouponByCode {
  final CouponRepository _repository;

  GetCouponByCode(this._repository);

  Future call(String code) => _repository.getByCode(code);
}

// GET ACTIVE

@lazySingleton
class GetActiveCoupons {
  final CouponRepository _repository;

  GetActiveCoupons(this._repository);

  Future call() => _repository.getActiveCoupons();
}

// VALIDATE COUPON

@lazySingleton
class ValidateCoupon {
  final CouponRepository _repository;

  ValidateCoupon(this._repository);

  Future call(String code) => _repository.validateCoupon(code);
}

// SEARCH

@lazySingleton
class SearchCoupons {
  final CouponRepository _repository;

  SearchCoupons(this._repository);

  Future call(String query) => _repository.search(query);
}
