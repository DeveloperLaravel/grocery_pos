
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/finance/payment_methods_dao.dart';
import '../mappers/payment_method_mapper.dart';
import '../models/payment_method_model.dart';
import 'payment_methods_local_data_source.dart';

@LazySingleton(as: PaymentMethodsLocalDataSource)
class PaymentMethodsLocalDataSourceImpl
    implements PaymentMethodsLocalDataSource {
  final AppDatabase _database;

  PaymentMethodsLocalDataSourceImpl(this._database);

  PaymentMethodsDao get _dao => _database.paymentMethodsDao;

  @override
  Future<int> createPaymentMethod(PaymentMethodModel model) {
    return _dao.insertPaymentMethod(
      PaymentMethodsCompanion.insert(
        name: model.name,
        code: model.code,
        description: Value(model.description),
        type: Value(model.type),
        accountName: Value(model.accountName),
        accountNumber: Value(model.accountNumber),
        bankName: Value(model.bankName),
        isDefault: Value(model.isDefault),
        isActive: Value(model.isActive),
        sortOrder: Value(model.sortOrder),
        createdAt: Value(model.createdAt),
        updatedAt: Value(model.updatedAt),
      ),
    );
  }

  @override
  Future<bool> updatePaymentMethod(PaymentMethodModel model) {
    return _dao.updatePaymentMethod(
      PaymentMethodsCompanion(
        id: Value(model.id),
        name: Value(model.name),
        code: Value(model.code),
        description: Value(model.description),
        type: Value(model.type),
        accountName: Value(model.accountName),
        accountNumber: Value(model.accountNumber),
        bankName: Value(model.bankName),
        isDefault: Value(model.isDefault),
        isActive: Value(model.isActive),
        sortOrder: Value(model.sortOrder),
      ),
    );
  }

  @override
  Future<List<PaymentMethodModel>> getAllPaymentMethods() async {
    final result = await _dao.getAllPaymentMethods();

    return result.map(PaymentMethodMapper.fromDb).toList();
  }

  @override
  Future<PaymentMethodModel?> getPaymentMethodById(int id) async {
    final result = await _dao.getPaymentMethodById(id);

    if (result == null) return null;

    return PaymentMethodMapper.fromDb(result);
  }

  @override
  Future<PaymentMethodModel?> getDefaultPaymentMethod() async {
    final result = await _dao.getDefaultPaymentMethod();

    if (result == null) return null;

    return PaymentMethodMapper.fromDb(result);
  }

  @override
  Stream<List<PaymentMethodModel>> watchAllPaymentMethods() {
    return _dao.watchAllPaymentMethods().map(
          (items) => items.map(PaymentMethodMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<PaymentMethodModel>> watchActivePaymentMethods() {
    return _dao.watchActivePaymentMethods().map(
          (items) => items.map(PaymentMethodMapper.fromDb).toList(),
        );
  }

  @override
  Future<List<PaymentMethodModel>> searchPaymentMethods(
    String query,
  ) async {
    final result = await _dao.searchPaymentMethods(query);

    return result.map(PaymentMethodMapper.fromDb).toList();
  }

  @override
  Future<void> setDefaultPaymentMethod(int id) {
    return _dao.setDefaultPaymentMethod(id);
  }

  @override
  Future<int> activatePaymentMethod(int id) {
    return _dao.activatePaymentMethod(id);
  }

  @override
  Future<int> deactivatePaymentMethod(int id) {
    return _dao.deactivatePaymentMethod(id);
  }

  @override
  Future<int> deletePaymentMethod(int id) {
    return _dao.deletePaymentMethod(id);
  }

  @override
  Future<bool> isCodeExists(
    String code, {
    int? excludeId,
  }) {
    return _dao.isCodeExists(
      code,
      excludeId: excludeId,
    );
  }

  @override
  Future<int> countPaymentMethods() {
    return _dao.countPaymentMethods();
  }
}
