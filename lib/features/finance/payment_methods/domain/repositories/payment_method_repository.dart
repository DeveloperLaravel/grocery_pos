
import 'package:fpdart/fpdart.dart';

import '../entities/payment_method.dart';

abstract class PaymentMethodsRepository {
  // CREATE
  Future<Either<String, int>> createPaymentMethod(
    PaymentMethod paymentMethod,
  );

  // UPDATE
  Future<Either<String, bool>> updatePaymentMethod(
    PaymentMethod paymentMethod,
  );

  // READ
  Future<Either<String, List<PaymentMethod>>> getAllPaymentMethods();

  Future<Either<String, PaymentMethod?>> getPaymentMethodById(
    int id,
  );

  Future<Either<String, PaymentMethod?>> getDefaultPaymentMethod();

  // WATCH
  Stream<Either<String, List<PaymentMethod>>> watchAllPaymentMethods();

  Stream<Either<String, List<PaymentMethod>>> watchActivePaymentMethods();

  // SEARCH
  Future<Either<String, List<PaymentMethod>>> searchPaymentMethods(
    String query,
  );

  // DEFAULT
  Future<Either<String, Unit>> setDefaultPaymentMethod(int id);

  // ACTIVATE / DEACTIVATE
  Future<Either<String, Unit>> activatePaymentMethod(int id);

  Future<Either<String, Unit>> deactivatePaymentMethod(int id);

  // DELETE
  Future<Either<String, Unit>> deletePaymentMethod(int id);

  // VALIDATION
  Future<Either<String, bool>> isCodeExists(
    String code, {
    int? excludeId,
  });

  // COUNT
  Future<Either<String, int>> countPaymentMethods();
}
