
import '../models/purchase_payment_model.dart.dart';

abstract class PurchasePaymentLocalDataSource {
  Future<PurchasePaymentModel> createPayment(
    PurchasePaymentModel payment,
  );

  Future<PurchasePaymentModel> updatePayment(
    PurchasePaymentModel payment,
  );

  Future<bool> deletePayment(int id);

  Future<PurchasePaymentModel?> getPaymentById(int id);

  Future<List<PurchasePaymentModel>> getAllPayments();

  Stream<List<PurchasePaymentModel>> watchAllPayments();

  Future<List<PurchasePaymentModel>> getPaymentsByOrder(
    int orderId,
  );

  Stream<List<PurchasePaymentModel>> watchPaymentsByOrder(
    int orderId,
  );

  Future<double> getTotalPaid(int orderId);

  Future<int> getPaymentCount(int orderId);
}
