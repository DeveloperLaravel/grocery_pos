
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/coupon.dart';
import '../entities/coupon_input.dart';
import '../repositories/coupon_repository.dart';

// CREATE

@lazySingleton
class CreateCoupon {
  final CouponRepository _repository;

  CreateCoupon(this._repository);

  TaskEither<String, int> call(CouponInput input) {
    return _repository.create(input);
  }
}

// UPDATE

@lazySingleton
class UpdateCoupon {
  final CouponRepository _repository;

  UpdateCoupon(this._repository);

  TaskEither<String, bool> call(Coupon coupon) {
    return _repository.update(coupon);
  }
}

// ACTIVATE / DEACTIVATE

@lazySingleton
class SetCouponActive {
  final CouponRepository _repository;

  SetCouponActive(this._repository);

  TaskEither<String, bool> call({
    required int id,
    required bool active,
  }) {
    return _repository.setActive(id, active);
  }
}

// DELETE

@lazySingleton
class DeleteCoupon {
  final CouponRepository _repository;

  DeleteCoupon(this._repository);

  TaskEither<String, int> call(int id) {
    return _repository.delete(id);
  }
}
