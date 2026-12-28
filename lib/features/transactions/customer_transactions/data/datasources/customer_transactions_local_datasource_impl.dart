import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/transactions/customer_transactions_dao.dart';
import '../mappers/customer_transaction_mapper.dart';
import '../models/customer_transaction_model.dart';
import 'customer_transactions_local_datasource.dart';

@LazySingleton(as: CustomerTransactionsLocalDataSource)
class CustomerTransactionsLocalDataSourceImpl
    implements CustomerTransactionsLocalDataSource {
  final CustomerTransactionsDao _dao;

  CustomerTransactionsLocalDataSourceImpl(this._dao);

  @override
  Future<int> insertTransaction(CustomerTransactionModel model) {
    return _dao.insertTransaction(model.toEntity().toCompanion());
  }

  @override
  Future<List<int>> insertTransactions(
    List<CustomerTransactionModel> models,
  ) {
    return _dao.insertTransactions(
      models.map((e) => e.toEntity().toCompanion()).toList(),
    );
  }

  @override
  Future<List<CustomerTransactionModel>> getAllTransactions() async {
    final rows = await _dao.getAllTransactions();
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<CustomerTransactionModel>> watchAllTransactions() {
    return _dao.watchAllTransactions().map(
          (rows) => rows.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<CustomerTransactionModel?> getTransactionById(int id) async {
    final row = await _dao.getTransactionById(id);
    return row?.toModel();
  }

  @override
  Future<CustomerTransactionModel?> getTransactionByNumber(
    String number,
  ) async {
    final row = await _dao.getTransactionByNumber(number);
    return row?.toModel();
  }

  @override
  Future<List<CustomerTransactionModel>> getByCustomer(
    int customerId,
  ) async {
    final rows = await _dao.getByCustomer(customerId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<CustomerTransactionModel>> watchByCustomer(
    int customerId,
  ) {
    return _dao.watchByCustomer(customerId).map(
          (rows) => rows.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<List<CustomerTransactionModel>> getByType(
    String transactionType,
  ) async {
    final rows = await _dao.getByType(transactionType);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<CustomerTransactionModel>> getBySource(
    String sourceType,
    int sourceId,
  ) async {
    final rows = await _dao.getBySource(sourceType, sourceId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<CustomerTransactionModel>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? customerId,
  }) async {
    final rows = await _dao.getByDateRange(
      from: from,
      to: to,
      customerId: customerId,
    );
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<CustomerTransactionModel>> searchTransactions(
    String keyword, {
    int? customerId,
  }) async {
    final rows = await _dao.searchTransactions(
      keyword,
      customerId: customerId,
    );
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<int> getCustomerBalance(int customerId) {
    return _dao.getCustomerBalance(customerId);
  }

  @override
  Future<({int debit, int credit, int balance})> getCustomerTotals(
    int customerId,
  ) {
    return _dao.getCustomerTotals(customerId);
  }

  @override
  Stream<int> watchCustomerBalance(int customerId) {
    return _dao.watchCustomerBalance(customerId);
  }

  @override
  Future<int> getCustomerTransactionsCount(int customerId) {
    return _dao.getCustomerTransactionsCount(customerId);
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
