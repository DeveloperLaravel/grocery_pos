
import 'package:fpdart/fpdart.dart';

import '../entities/supplier_transaction.dart';

abstract class SupplierTransactionRepository {
  TaskEither<String, int> insert(SupplierTransaction transaction);

  TaskEither<String, List<int>> insertMany(
    List<SupplierTransaction> transactions,
  );

  TaskEither<String, List<SupplierTransaction>> getAll();

  Stream<List<SupplierTransaction>> watchAll();

  TaskEither<String, SupplierTransaction?> getById(int id);

  TaskEither<String, SupplierTransaction?> getByNumber(String number);

  TaskEither<String, List<SupplierTransaction>> getBySupplier(
    int supplierId,
  );

  Stream<List<SupplierTransaction>> watchBySupplier(int supplierId);

  TaskEither<String, List<SupplierTransaction>> getByType(String type);

  TaskEither<String, List<SupplierTransaction>> getBySource(
    String sourceType,
    int sourceId,
  );

  TaskEither<String, List<SupplierTransaction>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? supplierId,
  });

  TaskEither<String, List<SupplierTransaction>> search(
    String keyword, {
    int? supplierId,
  });

  TaskEither<String, int> getBalance(int supplierId);

  TaskEither<String, ({int debit, int credit, int balance})> getTotals(
    int supplierId,
  );

  Stream<int> watchBalance(int supplierId);

  TaskEither<String, int> getCount(int supplierId);

  TaskEither<String, int> reverse({
    required int transactionId,
    required String reversalNumber,
    required DateTime reversalDate,
    int? createdBy,
    String? notes,
  });
}
