
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/payment_method.dart';
import '../../domain/repositories/payment_method_repository.dart';
import '../database/payment_methods_local_data_source.dart';
import '../mappers/payment_method_mapper.dart';

@LazySingleton(as: PaymentMethodsRepository)
class PaymentMethodsRepositoryImpl
    implements PaymentMethodsRepository {
  final PaymentMethodsLocalDataSource _localDataSource;

  PaymentMethodsRepositoryImpl(this._localDataSource);

  // =====================================================
  // CREATE
  // =====================================================

  @override
  Future<Either<String, int>> createPaymentMethod(
    PaymentMethod paymentMethod,
  ) async {
    try {
      final model = PaymentMethodMapper.toModel(paymentMethod);

      final id = await _localDataSource.createPaymentMethod(model);

      return Right(id);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // UPDATE
  // =====================================================

  @override
  Future<Either<String, bool>> updatePaymentMethod(
    PaymentMethod paymentMethod,
  ) async {
    try {
      final model = PaymentMethodMapper.toModel(paymentMethod);

      final result = await _localDataSource.updatePaymentMethod(model);

      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // READ
  // =====================================================

  @override
  Future<Either<String, List<PaymentMethod>>> getAllPaymentMethods() async {
    try {
      final models = await _localDataSource.getAllPaymentMethods();

      final entities = models
          .map(PaymentMethodMapper.toEntity)
          .toList();

      return Right(entities);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, PaymentMethod?>> getPaymentMethodById(
    int id,
  ) async {
    try {
      final model = await _localDataSource.getPaymentMethodById(id);

      if (model == null) {
        return const Right(null);
      }

      return Right(PaymentMethodMapper.toEntity(model));
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, PaymentMethod?>> getDefaultPaymentMethod() async {
    try {
      final model = await _localDataSource.getDefaultPaymentMethod();

      if (model == null) {
        return const Right(null);
      }

      return Right(PaymentMethodMapper.toEntity(model));
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // WATCH
  // =====================================================

  @override
  Stream<Either<String, List<PaymentMethod>>> watchAllPaymentMethods() async* {
    try {
      await for (final models
          in _localDataSource.watchAllPaymentMethods()) {
        final entities = models
            .map(PaymentMethodMapper.toEntity)
            .toList();

        yield Right(entities);
      }
    } catch (e) {
      yield Left(e.toString());
    }
  }

  @override
  Stream<Either<String, List<PaymentMethod>>>
      watchActivePaymentMethods() async* {
    try {
      await for (final models
          in _localDataSource.watchActivePaymentMethods()) {
        final entities = models
            .map(PaymentMethodMapper.toEntity)
            .toList();

        yield Right(entities);
      }
    } catch (e) {
      yield Left(e.toString());
    }
  }

  // =====================================================
  // SEARCH
  // =====================================================

  @override
  Future<Either<String, List<PaymentMethod>>> searchPaymentMethods(
    String query,
  ) async {
    try {
      final models = await _localDataSource.searchPaymentMethods(query);

      final entities = models
          .map(PaymentMethodMapper.toEntity)
          .toList();

      return Right(entities);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // DEFAULT
  // =====================================================

  @override
  Future<Either<String, Unit>> setDefaultPaymentMethod(int id) async {
    try {
      await _localDataSource.setDefaultPaymentMethod(id);

      return const Right(unit);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // ACTIVATE
  // =====================================================

  @override
  Future<Either<String, Unit>> activatePaymentMethod(int id) async {
    try {
      final affected = await _localDataSource.activatePaymentMethod(id);

      if (affected == 0) {
        return Left('Payment method not found.');
      }

      return const Right(unit);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // DEACTIVATE
  // =====================================================

  @override
  Future<Either<String, Unit>> deactivatePaymentMethod(int id) async {
    try {
      final affected = await _localDataSource.deactivatePaymentMethod(id);

      if (affected == 0) {
        return Left('Payment method not found.');
      }

      return const Right(unit);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // DELETE
  // =====================================================

  @override
  Future<Either<String, Unit>> deletePaymentMethod(int id) async {
    try {
      final affected = await _localDataSource.deletePaymentMethod(id);

      if (affected == 0) {
        return Left('Payment method not found.');
      }

      return const Right(unit);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // VALIDATION
  // =====================================================

  @override
  Future<Either<String, bool>> isCodeExists(
    String code, {
    int? excludeId,
  }) async {
    try {
      final exists = await _localDataSource.isCodeExists(
        code,
        excludeId: excludeId,
      );

      return Right(exists);
    } catch (e) {
      return Left(e.toString());
    }
  }

  // =====================================================
  // COUNT
  // =====================================================

  @override
  Future<Either<String, int>> countPaymentMethods() async {
    try {
      final count = await _localDataSource.countPaymentMethods();

      return Right(count);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
