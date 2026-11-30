
import 'package:fpdart/fpdart.dart';

import '../entities/purchase_payment.dart';

abstract class PurchasePaymentRepository {
  // CREATE
  Future<Either<String, PurchasePayment>> createPayment(
    PurchasePayment payment,
  );

  // UPDATE
  Future<Either<String, PurchasePayment>> updatePayment(
    PurchasePayment payment,
  );

  // DELETE
  Future<Either<String, Unit>> deletePayment(int id);

  // GET BY ID
  Future<Either<String, PurchasePayment?>> getPaymentById(
    int id,
  );

  // GET ALL
  Future<Either<String, List<PurchasePayment>>> getAllPayments();

  // WATCH ALL
  Stream<List<PurchasePayment>> watchAllPayments();

  // GET BY PURCHASE ORDER
  Future<Either<String, List<PurchasePayment>>> getPaymentsByOrder(
    int orderId,
  );

  // WATCH BY PURCHASE ORDER
  Stream<List<PurchasePayment>> watchPaymentsByOrder(
    int orderId,
  );

  // TOTAL PAID
  Future<Either<String, double>> getTotalPaid(int orderId);

  // PAYMENT COUNT
  Future<Either<String, int>> getPaymentCount(int orderId);
}
