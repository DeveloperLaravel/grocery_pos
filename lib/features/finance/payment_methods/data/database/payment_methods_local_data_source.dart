
import '../models/payment_method_model.dart';

abstract class PaymentMethodsLocalDataSource {
  Future<int> createPaymentMethod(PaymentMethodModel model);

  Future<bool> updatePaymentMethod(PaymentMethodModel model);

  Future<List<PaymentMethodModel>> getAllPaymentMethods();

  Future<PaymentMethodModel?> getPaymentMethodById(int id);

  Future<PaymentMethodModel?> getDefaultPaymentMethod();

  Stream<List<PaymentMethodModel>> watchAllPaymentMethods();

  Stream<List<PaymentMethodModel>> watchActivePaymentMethods();

  Future<List<PaymentMethodModel>> searchPaymentMethods(String query);

  Future<void> setDefaultPaymentMethod(int id);

  Future<int> activatePaymentMethod(int id);

  Future<int> deactivatePaymentMethod(int id);

  Future<int> deletePaymentMethod(int id);

  Future<bool> isCodeExists(
    String code, {
    int? excludeId,
  });

  Future<int> countPaymentMethods();
}
