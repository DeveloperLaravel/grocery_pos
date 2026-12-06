
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/customer_transaction.dart';
import '../repositories/customer_transaction_repository.dart';

@lazySingleton
class CustomerTransactionsUseCases {
  final CustomerTransactionRepository _repository;

  CustomerTransactionsUseCases(this._repository);

  // Insert
  TaskEither<String, int> insert(CustomerTransaction transaction) {
    return _repository.insert(transaction);
  }

  // Insert Many
  TaskEither<String, List<int>> insertMany(
    List<CustomerTransaction> transactions,
  ) {
    return _repository.insertMany(transactions);
  }

  // Get All
  TaskEither<String, List<CustomerTransaction>> getAll() {
    return _repository.getAll();
  }

  // Watch All
  Stream<List<CustomerTransaction>> watchAll() {
    return _repository.watchAll();
  }

  // Get By ID
  TaskEither<String, CustomerTransaction?> getById(int id) {
    return _repository.getById(id);
  }

  // Get By Number
  TaskEither<String, CustomerTransaction?> getByNumber(String number) {
    return _repository.getByNumber(number);
  }

  // Customer Transactions
  TaskEither<String, List<CustomerTransaction>> getByCustomer(
    int customerId,
  ) {
    return _repository.getByCustomer(customerId);
  }

  // Watch Customer Transactions
  Stream<List<CustomerTransaction>> watchByCustomer(int customerId) {
    return _repository.watchByCustomer(customerId);
  }

  // Get By Type
  TaskEither<String, List<CustomerTransaction>> getByType(String type) {
    return _repository.getByType(type);
  }

  // Get By Source
  TaskEither<String, List<CustomerTransaction>> getBySource(
    String sourceType,
    int sourceId,
  ) {
    return _repository.getBySource(sourceType, sourceId);
  }

  // Date Range
  TaskEither<String, List<CustomerTransaction>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? customerId,
  }) {
    return _repository.getByDateRange(
      from: from,
      to: to,
      customerId: customerId,
    );
  }

  // Search
  TaskEither<String, List<CustomerTransaction>> search(
    String keyword, {
    int? customerId,
  }) {
    return _repository.search(
      keyword,
      customerId: customerId,
    );
  }

  // Balance
  TaskEither<String, int> getBalance(int customerId) {
    return _repository.getBalance(customerId);
  }

  // Totals
  TaskEither<String, ({int debit, int credit, int balance})> getTotals(
    int customerId,
  ) {
    return _repository.getTotals(customerId);
  }

  // Watch Balance
  Stream<int> watchBalance(int customerId) {
    return _repository.watchBalance(customerId);
  }

  // Count
  TaskEither<String, int> getCount(int customerId) {
    return _repository.getCount(customerId);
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
