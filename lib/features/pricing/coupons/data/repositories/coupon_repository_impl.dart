import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/coupon.dart';
import '../../domain/entities/coupon_input.dart';
import '../../domain/repositories/coupon_repository.dart';
import '../datasources/coupons_local_datasource.dart';
import '../mappers/coupon_mapper.dart';

@LazySingleton(as: CouponRepository)
class CouponRepositoryImpl implements CouponRepository {
  final CouponsLocalDataSource _local;

  CouponRepositoryImpl(this._local);

  @override
  Future<Either<String, List<Coupon>>> getAll() async {
    try {
      final result = await _local.getAll();
      return Right(result.map(CouponMapper.toEntity).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Stream<Either<String, List<Coupon>>> watchAll() {
    return _local
        .watchAll()
        .map(
          (items) => Right<String, List<Coupon>>(
            items.map(CouponMapper.toEntity).toList(),
          ),
        )
        .transform(
      StreamTransformer.fromHandlers(
        handleError: (error, stack, sink) {
          sink.add(Left(error.toString()));
        },
      ),
    );
  }

  @override
  Future<Either<String, Coupon?>> getById(int id) async {
    try {
      final result = await _local.getById(id);
      return Right(
        result == null ? null : CouponMapper.toEntity(result),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Coupon?>> getByCode(String code) async {
    try {
      final result = await _local.getByCode(code);
      return Right(
        result == null ? null : CouponMapper.toEntity(result),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Coupon>>> getActiveCoupons() async {
    try {
      final result = await _local.getActiveCoupons();
      return Right(result.map(CouponMapper.toEntity).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Coupon?>> validateCoupon(String code) async {
    try {
      final result = await _local.validateCoupon(code);
      return Right(
        result == null ? null : CouponMapper.toEntity(result),
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<Coupon>>> search(String query) async {
    try {
      final result = await _local.search(query);
      return Right(result.map(CouponMapper.toEntity).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  TaskEither<String, int> create(CouponInput input) {
    return TaskEither.tryCatch(
      () => _local.insertCoupon(CouponMapper.toInsert(input)),
      (error, stack) => error.toString(),
    );
  }

  @override
  TaskEither<String, bool> update(Coupon coupon) {
    return TaskEither.tryCatch(
      () => _local.updateCoupon(
        coupon.id,
        CouponMapper.toUpdate(coupon),
      ),
      (error, stack) => error.toString(),
    );
  }

  @override
  TaskEither<String, bool> setActive(int id, bool active) {
    return TaskEither.tryCatch(
      () => _local.setActive(id, active),
      (error, stack) => error.toString(),
    );
  }

  @override
  TaskEither<String, int> delete(int id) {
    return TaskEither.tryCatch(
      () => _local.deleteCoupon(id),
      (error, stack) => error.toString(),
    );
  }
}
