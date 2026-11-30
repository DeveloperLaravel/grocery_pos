import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/app_database.dart';

import '../mappers/purchase_payment_mapper.dart';
import '../models/purchase_payment_model.dart.dart';
import 'purchase_payments_local_data_source.dart';

@LazySingleton(as: PurchasePaymentLocalDataSource)
class PurchasePaymentLocalDataSourceImpl
    implements PurchasePaymentLocalDataSource {
  final AppDatabase database;

  PurchasePaymentLocalDataSourceImpl(this.database);

  @override
  Future<PurchasePaymentModel> createPayment(
    PurchasePaymentModel payment,
  ) async {
    final id = await database.purchasePaymentsDao.insertPayment(
      PurchasePaymentMapper.toCompanion(payment.toEntity()),
    );

    final result = await database.purchasePaymentsDao.getPaymentById(id);

    if (result == null) {
      throw Exception('Failed to create purchase payment');
    }

    return PurchasePaymentMapper.fromDbToModel(result);
  }

  @override
  Future<PurchasePaymentModel> updatePayment(
    PurchasePaymentModel payment,
  ) async {
    final updated = await database.purchasePaymentsDao.updatePayment(
      payment.id,
      PurchasePaymentMapper.toCompanion(payment.toEntity()),
    );

    if (!updated) {
      throw Exception('Purchase payment not found');
    }

    final result = await database.purchasePaymentsDao.getPaymentById(
      payment.id,
    );

    if (result == null) {
      throw Exception('Purchase payment not found');
    }

    return PurchasePaymentMapper.fromDbToModel(result);
  }

  @override
  Future<bool> deletePayment(int id) async {
    final deleted = await database.purchasePaymentsDao.deletePayment(id);
    return deleted > 0;
  }

  @override
  Future<PurchasePaymentModel?> getPaymentById(int id) async {
    final result = await database.purchasePaymentsDao.getPaymentById(id);

    if (result == null) return null;

    return PurchasePaymentMapper.fromDbToModel(result);
  }

  @override
  Future<List<PurchasePaymentModel>> getAllPayments() async {
    final result = await database.purchasePaymentsDao.getAllPayments();

    return PurchasePaymentMapper.fromDbToModelList(result);
  }

  @override
  Stream<List<PurchasePaymentModel>> watchAllPayments() {
    return database.purchasePaymentsDao.watchAllPayments().map(
          PurchasePaymentMapper.fromDbToModelList,
        );
  }

  @override
  Future<List<PurchasePaymentModel>> getPaymentsByOrder(
    int orderId,
  ) async {
    final result = await database.purchasePaymentsDao.getPaymentsByOrder(
      orderId,
    );

    return PurchasePaymentMapper.fromDbToModelList(result);
  }

  @override
  Stream<List<PurchasePaymentModel>> watchPaymentsByOrder(
    int orderId,
  ) {
    return database.purchasePaymentsDao.watchPaymentsByOrder(orderId).map(
          PurchasePaymentMapper.fromDbToModelList,
        );
  }

  @override
  Future<double> getTotalPaid(int orderId) {
    return database.purchasePaymentsDao.getTotalPaid(orderId);
  }

  @override
  Future<int> getPaymentCount(int orderId) {
    return database.purchasePaymentsDao.getPaymentCount(orderId);
  }
}
