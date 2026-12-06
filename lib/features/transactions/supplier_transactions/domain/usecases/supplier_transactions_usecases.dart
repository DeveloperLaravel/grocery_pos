
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/supplier_transaction.dart';
import '../repositories/supplier_transaction_repository.dart';

@lazySingleton
class SupplierTransactionsUseCases {
  final SupplierTransactionRepository _repository;

  SupplierTransactionsUseCases(this._repository);

  // Insert
  TaskEither<String, int> insert(SupplierTransaction transaction) {
    return _repository.insert(transaction);
  }

  // Insert Many
  TaskEither<String, List<int>> insertMany(
    List<SupplierTransaction> transactions,
  ) {
    return _repository.insertMany(transactions);
  }

  // Get All
  TaskEither<String, List<SupplierTransaction>> getAll() {
    return _repository.getAll();
  }

  // Watch All
  Stream<List<SupplierTransaction>> watchAll() {
    return _repository.watchAll();
  }

  // Get By ID
  TaskEither<String, SupplierTransaction?> getById(int id) {
    return _repository.getById(id);
  }

  // Get By Number
  TaskEither<String, SupplierTransaction?> getByNumber(String number) {
    return _repository.getByNumber(number);
  }

  // Supplier Transactions
  TaskEither<String, List<SupplierTransaction>> getBySupplier(
    int supplierId,
  ) {
    return _repository.getBySupplier(supplierId);
  }

  // Watch Supplier Transactions
  Stream<List<SupplierTransaction>> watchBySupplier(int supplierId) {
    return _repository.watchBySupplier(supplierId);
  }

  // Get By Type
  TaskEither<String, List<SupplierTransaction>> getByType(String type) {
    return _repository.getByType(type);
  }

  // Get By Source
  TaskEither<String, List<SupplierTransaction>> getBySource(
    String sourceType,
    int sourceId,
  ) {
    return _repository.getBySource(sourceType, sourceId);
  }

  // Date Range
  TaskEither<String, List<SupplierTransaction>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? supplierId,
  }) {
    return _repository.getByDateRange(
      from: from,
      to: to,
      supplierId: supplierId,
    );
  }

  // Search
  TaskEither<String, List<SupplierTransaction>> search(
    String keyword, {
    int? supplierId,
  }) {
    return _repository.search(
      keyword,
      supplierId: supplierId,
    );
  }

  // Balance
  TaskEither<String, int> getBalance(int supplierId) {
    return _repository.getBalance(supplierId);
  }

  // Totals
  TaskEither<String, ({int debit, int credit, int balance})> getTotals(
    int supplierId,
  ) {
    return _repository.getTotals(supplierId);
  }

  // Watch Balance
  Stream<int> watchBalance(int supplierId) {
    return _repository.watchBalance(supplierId);
  }

  // Count
  TaskEither<String, int> getCount(int supplierId) {
    return _repository.getCount(supplierId);
  }

  // Reverse
  TaskEither<String, int> reverse({
    required int transactionId,
    required String reversalNumber,
    required DateTime reversalDate,
    int? createdBy,
    String? notes,
  }) {
    return _repository.reverse(
      transactionId: transactionId,
      reversalNumber: reversalNumber,
      reversalDate: reversalDate,
      createdBy: createdBy,
      notes: notes,
    );
  }
}
