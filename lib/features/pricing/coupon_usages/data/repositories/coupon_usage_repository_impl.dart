import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../domain/entities/coupon_usage.dart';
import '../../domain/entities/coupon_usage_input.dart';
import '../../domain/repositories/coupon_usage_repository.dart';
import '../datasources/coupon_usages_local_datasource.dart';
import '../mappers/coupon_usage_mapper.dart';
import '../models/coupon_usage_model.dart';

@LazySingleton(as: CouponUsageRepository)
class CouponUsageRepositoryImpl implements CouponUsageRepository {
  final CouponUsagesLocalDataSource local;
  CouponUsageRepositoryImpl(this.local);

  TaskEither<String, T> _run<T>(Future<T> Function() action) =>
      TaskEither.tryCatch(action, (_, _) => 'تعذرت عملية الكوبون');
  List<CouponUsage> _map(List<CouponUsageModel> rows) =>
      rows.map(CouponUsageMapper.toEntity).toList(growable: false);

  @override
  Future<Either<String, List<CouponUsage>>> getAll() =>
      _run(() async => _map(await local.getAll())).run();
  @override
  Future<Either<String, List<CouponUsage>>> getByCoupon(int couponId) =>
      _run(() async => _map(await local.getByCoupon(couponId))).run();
  @override
  Future<Either<String, List<CouponUsage>>> getBySale(int saleId) =>
      _run(() async => _map(await local.getBySale(saleId))).run();
  @override
  Future<Either<String, List<CouponUsage>>> getByCustomer(int customerId) =>
      _run(() async => _map(await local.getByCustomer(customerId))).run();
  @override
  Stream<Either<String, List<CouponUsage>>> watchByCoupon(int couponId) async* {
    try {
      await for (final rows in local.watchByCoupon(couponId)) {
        yield Right(_map(rows));
      }
    } catch (_) {
      yield Left('تعذر تحديث استخدامات الكوبون');
    }
  }

  @override
  Future<Either<String, int>> getCustomerUsageCount({
    required int couponId,
    required int customerId,
  }) => _run(
    () =>
        local.getCustomerUsageCount(couponId: couponId, customerId: customerId),
  ).run();
  @override
  Future<Either<String, int>> getTotalUsageCount(int couponId) =>
      _run(() => local.getTotalUsageCount(couponId)).run();
  @override
  TaskEither<String, int> registerUsage(CouponUsageInput input) =>
      _run(() => local.registerUsage(CouponUsageMapper.toInsert(input)));
  @override
  TaskEither<String, bool> reverseUsage(int usageId) =>
      _run(() => local.reverseUsage(usageId));
}
