import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/customer_transaction.dart';
import '../../domain/repositories/customer_transaction_repository.dart';
import '../datasources/customer_transactions_local_datasource.dart';
import '../mappers/customer_transaction_mapper.dart';
import '../models/customer_transaction_model.dart';

@LazySingleton(as: CustomerTransactionRepository)
class CustomerTransactionRepositoryImpl
    implements CustomerTransactionRepository {
  final CustomerTransactionsLocalDataSource _local;

  CustomerTransactionRepositoryImpl(this._local);

  TaskEither<String, T> _guard<T>(Future<T> Function() action) {
    return TaskEither.tryCatch(
      action,
      (error, stackTrace) => error.toString(),
    );
  }

  CustomerTransaction _entity(CustomerTransactionModel model) {
    return model.toEntity();
  }

  @override
  TaskEither<String, int> insert(CustomerTransaction transaction) {
    return _guard(
      () => _local.insertTransaction(
        CustomerTransactionModel(
          id: transaction.id,
          transactionNumber: transaction.transactionNumber,
          customerId: transaction.customerId,
          transactionType: transaction.transactionType,
          sourceType: transaction.sourceType,
          sourceId: transaction.sourceId,
          referenceNumber: transaction.referenceNumber,
          journalEntryId: transaction.journalEntryId,
          debitAmount: transaction.debitAmount,
          creditAmount: transaction.creditAmount,
          balanceAfter: transaction.balanceAfter,
          description: transaction.description,
          transactionDate: transaction.transactionDate,
          isReversal: transaction.isReversal,
          reversedTransactionId: transaction.reversedTransactionId,
          status: transaction.status,
          createdBy: transaction.createdBy,
          createdAt: transaction.createdAt,
          notes: transaction.notes,
        ),
      ),
    );
  }

  @override
  TaskEither<String, List<int>> insertMany(
    List<CustomerTransaction> transactions,
  ) {
    return _guard(
      () => _local.insertTransactions(
        transactions
            .map(
              (e) => CustomerTransactionModel(
                id: e.id,
                transactionNumber: e.transactionNumber,
                customerId: e.customerId,
                transactionType: e.transactionType,
                sourceType: e.sourceType,
                sourceId: e.sourceId,
                referenceNumber: e.referenceNumber,
                journalEntryId: e.journalEntryId,
                debitAmount: e.debitAmount,
                creditAmount: e.creditAmount,
                balanceAfter: e.balanceAfter,
                description: e.description,
                transactionDate: e.transactionDate,
                isReversal: e.isReversal,
                reversedTransactionId: e.reversedTransactionId,
                status: e.status,
                createdBy: e.createdBy,
                createdAt: e.createdAt,
                notes: e.notes,
              ),
            )
            .toList(),
      ),
    );
  }

  @override
  TaskEither<String, List<CustomerTransaction>> getAll() {
    return _guard(_local.getAllTransactions)
        .map((rows) => rows.map(_entity).toList());
  }

  @override
  Stream<List<CustomerTransaction>> watchAll() {
    return _local.watchAllTransactions().map(
          (rows) => rows.map(_entity).toList(),
        );
  }

  @override
  TaskEither<String, CustomerTransaction?> getById(int id) {
    return _guard(() => _local.getTransactionById(id))
        .map((model) => model?.toEntity());
  }

  @override
  TaskEither<String, CustomerTransaction?> getByNumber(String number) {
    return _guard(() => _local.getTransactionByNumber(number))
        .map((model) => model?.toEntity());
  }

  @override
  TaskEither<String, List<CustomerTransaction>> getByCustomer(
    int customerId,
  ) {
    return _guard(() => _local.getByCustomer(customerId))
        .map((rows) => rows.map(_entity).toList());
  }

  @override
  Stream<List<CustomerTransaction>> watchByCustomer(int customerId) {
    return _local.watchByCustomer(customerId).map(
          (rows) => rows.map(_entity).toList(),
        );
  }

  @override
  TaskEither<String, List<CustomerTransaction>> getByType(String type) {
    return _guard(() => _local.getByType(type))
        .map((rows) => rows.map(_entity).toList());
  }

  @override
  TaskEither<String, List<CustomerTransaction>> getBySource(
    String sourceType,
    int sourceId,
  ) {
    return _guard(
      () => _local.getBySource(sourceType, sourceId),
    ).map((rows) => rows.map(_entity).toList());
  }

  @override
  TaskEither<String, List<CustomerTransaction>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? customerId,
  }) {
    return _guard(
      () => _local.getByDateRange(
        from: from,
        to: to,
        customerId: customerId,
      ),
    ).map((rows) => rows.map(_entity).toList());
  }

  @override
  TaskEither<String, List<CustomerTransaction>> search(
    String keyword, {
    int? customerId,
  }) {
    return _guard(
      () => _local.searchTransactions(
        keyword,
        customerId: customerId,
      ),
    ).map((rows) => rows.map(_entity).toList());
  }

  @override
  TaskEither<String, int> getBalance(int customerId) {
    return _guard(() => _local.getCustomerBalance(customerId));
  }

  @override
  TaskEither<String, ({int debit, int credit, int balance})> getTotals(
    int customerId,
  ) {
    return _guard(() => _local.getCustomerTotals(customerId));
  }

  @override
  Stream<int> watchBalance(int customerId) {
    return _local.watchCustomerBalance(customerId);
  }

  @override
  TaskEither<String, int> getCount(int customerId) {
    return _guard(
      () => _local.getCustomerTransactionsCount(customerId),
    );
  }

  @override
  TaskEither<String, int> reverse({
    required int transactionId,
    required String reversalNumber,
    required DateTime reversalDate,
    int? createdBy,
    String? notes,
  }) {
    return _guard(
      () => _local.reverseTransaction(
        transactionId: transactionId,
        reversalNumber: reversalNumber,
        reversalDate: reversalDate,
        createdBy: createdBy,
        notes: notes,
      ),
    );
  }
}
