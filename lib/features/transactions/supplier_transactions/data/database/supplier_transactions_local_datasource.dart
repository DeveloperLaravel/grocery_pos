
import '../models/supplier_transaction_model.dart';

abstract class SupplierTransactionsLocalDataSource {
  Future<int> insertTransaction(SupplierTransactionModel model);

  Future<List<int>> insertTransactions(
    List<SupplierTransactionModel> models,
  );

  Future<List<SupplierTransactionModel>> getAllTransactions();

  Stream<List<SupplierTransactionModel>> watchAllTransactions();

  Future<SupplierTransactionModel?> getTransactionById(int id);

  Future<SupplierTransactionModel?> getTransactionByNumber(String number);

  Future<List<SupplierTransactionModel>> getBySupplier(int supplierId);

  Stream<List<SupplierTransactionModel>> watchBySupplier(int supplierId);

  Future<List<SupplierTransactionModel>> getByType(String type);

  Future<List<SupplierTransactionModel>> getBySource(
    String sourceType,
    int sourceId,
  );

  Future<List<SupplierTransactionModel>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? supplierId,
  });

  Future<List<SupplierTransactionModel>> searchTransactions(
    String keyword, {
    int? supplierId,
  });

  Future<int> getSupplierBalance(int supplierId);

  Future<({int debit, int credit, int balance})> getSupplierTotals(
    int supplierId,
  );

  Stream<int> watchSupplierBalance(int supplierId);

  Future<int> getSupplierTransactionsCount(int supplierId);

  Future<int> reverseTransaction({
    required int transactionId,
    required String reversalNumber,
    required DateTime reversalDate,
    int? createdBy,
    String? notes,
  });
}
