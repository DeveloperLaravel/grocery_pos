import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/transactions/supplier_transactions_dao.dart';
import '../mappers/supplier_transaction_mapper.dart';
import '../models/supplier_transaction_model.dart';
import 'supplier_transactions_local_datasource.dart';

@LazySingleton(as: SupplierTransactionsLocalDataSource)
class SupplierTransactionsLocalDataSourceImpl
    implements SupplierTransactionsLocalDataSource {
  final SupplierTransactionsDao _dao;

  SupplierTransactionsLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertTransaction(SupplierTransactionModel model) {
    return _dao.insertTransaction(model.toEntity().toCompanion());
  }

  @override
  Future<List<int>> insertTransactions(
    List<SupplierTransactionModel> models,
  ) {
    return _dao.insertTransactions(
      models.map((e) => e.toEntity().toCompanion()).toList(),
    );
  }

  @override
  Future<List<SupplierTransactionModel>> getAllTransactions() async {
    final rows = await _dao.getAllTransactions();
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<SupplierTransactionModel>> watchAllTransactions() {
    return _dao.watchAllTransactions().map(
          (rows) => rows.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<SupplierTransactionModel?> getTransactionById(int id) async {
    final row = await _dao.getTransactionById(id);
    return row?.toModel();
  }

  @override
  Future<SupplierTransactionModel?> getTransactionByNumber(
    String number,
  ) async {
    final row = await _dao.getTransactionByNumber(number);
    return row?.toModel();
  }

  @override
  Future<List<SupplierTransactionModel>> getBySupplier(
    int supplierId,
  ) async {
    final rows = await _dao.getBySupplier(supplierId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<SupplierTransactionModel>> watchBySupplier(
    int supplierId,
  ) {
    return _dao.watchBySupplier(supplierId).map(
          (rows) => rows.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<List<SupplierTransactionModel>> getByType(String type) async {
    final rows = await _dao.getByType(type);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<SupplierTransactionModel>> getBySource(
    String sourceType,
    int sourceId,
  ) async {
    final rows = await _dao.getBySource(sourceType, sourceId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<SupplierTransactionModel>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? supplierId,
  }) async {
    final rows = await _dao.getByDateRange(
      from: from,
      to: to,
      supplierId: supplierId,
    );
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<SupplierTransactionModel>> searchTransactions(
    String keyword, {
    int? supplierId,
  }) async {
    final rows = await _dao.searchTransactions(
      keyword,
      supplierId: supplierId,
    );
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<int> getSupplierBalance(int supplierId) {
    return _dao.getSupplierBalance(supplierId);
  }

  @override
  Future<({int debit, int credit, int balance})> getSupplierTotals(
    int supplierId,
  ) {
    return _dao.getSupplierTotals(supplierId);
  }

  @override
  Stream<int> watchSupplierBalance(int supplierId) {
    return _dao.watchSupplierBalance(supplierId);
  }

  @override
  Future<int> getSupplierTransactionsCount(int supplierId) {
    return _dao.getSupplierTransactionsCount(supplierId);
  }

  @override
  Future<int> reverseTransaction({
    required int transactionId,
    required String reversalNumber,
    required DateTime reversalDate,
    int? createdBy,
    String? notes,
  }) {
    return _dao.reverseTransaction(
      transactionId: transactionId,
      reversalNumber: reversalNumber,
      reversalDate: reversalDate,
      createdBy: createdBy,
      notes: notes,
    );
  }
}
