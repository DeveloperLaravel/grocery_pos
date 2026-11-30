import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/purchase_payment.dart';
import '../../domain/repositories/purchase_payment_repository.dart';
import '../database/purchase_payments_local_data_source.dart';
import '../models/purchase_payment_model.dart.dart';

@LazySingleton(as: PurchasePaymentRepository)
class PurchasePaymentRepositoryImpl implements PurchasePaymentRepository {
  final PurchasePaymentLocalDataSource localDataSource;

  PurchasePaymentRepositoryImpl(this.localDataSource);

  @override
  Future<Either<String, PurchasePayment>> createPayment(
    PurchasePayment payment,
  ) async {
    try {
      final model = PurchasePaymentModel.fromEntity(payment);

      final result = await localDataSource.createPayment(model);

      return Right(result.toEntity());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, PurchasePayment>> updatePayment(
    PurchasePayment payment,
  ) async {
    try {
      final model = PurchasePaymentModel.fromEntity(payment);

      final result = await localDataSource.updatePayment(model);

      return Right(result.toEntity());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, Unit>> deletePayment(int id) async {
    try {
      final deleted = await localDataSource.deletePayment(id);

      if (!deleted) {
        return Left('Purchase payment not found');
      }

      return Right(unit);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, PurchasePayment?>> getPaymentById(
    int id,
  ) async {
    try {
      final result = await localDataSource.getPaymentById(id);

      return Right(result?.toEntity());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<PurchasePayment>>> getAllPayments() async {
    try {
      final result = await localDataSource.getAllPayments();

      return Right(result.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Stream<List<PurchasePayment>> watchAllPayments() {
    return localDataSource.watchAllPayments().map(
          (payments) => payments.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<Either<String, List<PurchasePayment>>> getPaymentsByOrder(
    int orderId,
  ) async {
    try {
      final result = await localDataSource.getPaymentsByOrder(orderId);

      return Right(result.map((e) => e.toEntity()).toList());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Stream<List<PurchasePayment>> watchPaymentsByOrder(
    int orderId,
  ) {
    return localDataSource.watchPaymentsByOrder(orderId).map(
          (payments) => payments.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  Future<Either<String, double>> getTotalPaid(int orderId) async {
    try {
      final result = await localDataSource.getTotalPaid(orderId);

      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, int>> getPaymentCount(int orderId) async {
    try {
      final result = await localDataSource.getPaymentCount(orderId);

      return Right(result);
    } catch (e) {
      return Left(e.toString());
    }
  }
}
