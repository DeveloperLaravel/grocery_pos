import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/supplier_transaction.dart';
import '../../domain/repositories/supplier_transaction_repository.dart';
import '../datasources/supplier_transactions_local_datasource.dart';
import '../mappers/supplier_transaction_mapper.dart';

@LazySingleton(as: SupplierTransactionRepository)
class SupplierTransactionRepositoryImpl
    implements SupplierTransactionRepository {
  final SupplierTransactionsLocalDataSource _local;

  SupplierTransactionRepositoryImpl(this._local);

  TaskEither<String, T> _guard<T>(Future<T> Function() action) {
    return TaskEither.tryCatch(
      action,
      (error, stackTrace) => error.toString(),
    );
  }

  @override
  TaskEither<String, int> insert(SupplierTransaction transaction) {
    return _guard(
      () => _local.insertTransaction(transaction.toModel()),
    );
  }

  @override
  TaskEither<String, List<int>> insertMany(
    List<SupplierTransaction> transactions,
  ) {
    return _guard(
      () => _local.insertTransactions(
        transactions.map((e) => e.toModel()).toList(),
      ),
    );
  }

  @override
  TaskEither<String, List<SupplierTransaction>> getAll() {
    return _guard(_local.getAllTransactions).map(
      (rows) => rows.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Stream<List<SupplierTransaction>> watchAll() {
    return _local.watchAllTransactions().map(
          (rows) => rows.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<String, SupplierTransaction?> getById(int id) {
    return _guard(() => _local.getTransactionById(id)).map(
      (e) => e?.toEntity(),
    );
  }

  @override
  TaskEither<String, SupplierTransaction?> getByNumber(String number) {
    return _guard(() => _local.getTransactionByNumber(number)).map(
      (e) => e?.toEntity(),
    );
  }

  @override
  TaskEither<String, List<SupplierTransaction>> getBySupplier(
    int supplierId,
  ) {
    return _guard(() => _local.getBySupplier(supplierId)).map(
      (rows) => rows.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  Stream<List<SupplierTransaction>> watchBySupplier(int supplierId) {
    return _local.watchBySupplier(supplierId).map(
          (rows) => rows.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<String, List<SupplierTransaction>> getByType(String type) {
    return _guard(() => _local.getByType(type)).map(
      (rows) => rows.map((e) => e.toEntity()).toList(),
    );
  }

  @override
  TaskEither<String, List<SupplierTransaction>> getBySource(
    String sourceType,
    int sourceId,
  ) {
    return _guard(
      () => _local.getBySource(sourceType, sourceId),
    ).map((rows) => rows.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<String, List<SupplierTransaction>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? supplierId,
  }) {
    return _guard(
      () => _local.getByDateRange(
        from: from,
        to: to,
        supplierId: supplierId,
      ),
    ).map((rows) => rows.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<String, List<SupplierTransaction>> search(
    String keyword, {
    int? supplierId,
  }) {
    return _guard(
      () => _local.searchTransactions(
        keyword,
        supplierId: supplierId,
      ),
    ).map((rows) => rows.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<String, int> getBalance(int supplierId) {
    return _guard(() => _local.getSupplierBalance(supplierId));
  }

  @override
  TaskEither<String, ({int debit, int credit, int balance})> getTotals(
    int supplierId,
  ) {
    return _guard(() => _local.getSupplierTotals(supplierId));
  }

  @override
  Stream<int> watchBalance(int supplierId) {
    return _local.watchSupplierBalance(supplierId);
  }

  @override
  TaskEither<String, int> getCount(int supplierId) {
    return _guard(
      () => _local.getSupplierTransactionsCount(supplierId),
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
