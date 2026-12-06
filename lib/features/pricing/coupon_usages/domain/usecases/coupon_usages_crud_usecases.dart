
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/coupon_usage_input.dart';
import '../repositories/coupon_usage_repository.dart';

// REGISTER USAGE

@lazySingleton
class RegisterCouponUsage {
  final CouponUsageRepository _repository;

  RegisterCouponUsage(this._repository);

  TaskEither<String, int> call(CouponUsageInput input) {
    return _repository.registerUsage(input);
  }
}

// REVERSE USAGE

@lazySingleton
class ReverseCouponUsage {
  final CouponUsageRepository _repository;

  ReverseCouponUsage(this._repository);

  TaskEither<String, bool> call(int usageId) {
    return _repository.reverseUsage(usageId);
  }
}
