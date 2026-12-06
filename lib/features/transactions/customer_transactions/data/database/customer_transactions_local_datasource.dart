
import '../models/customer_transaction_model.dart';

abstract class CustomerTransactionsLocalDataSource {
  Future<int> insertTransaction(CustomerTransactionModel model);

  Future<List<int>> insertTransactions(
    List<CustomerTransactionModel> models,
  );

  Future<List<CustomerTransactionModel>> getAllTransactions();

  Stream<List<CustomerTransactionModel>> watchAllTransactions();

  Future<CustomerTransactionModel?> getTransactionById(int id);

  Future<CustomerTransactionModel?> getTransactionByNumber(
    String number,
  );

  Future<List<CustomerTransactionModel>> getByCustomer(int customerId);

  Stream<List<CustomerTransactionModel>> watchByCustomer(
    int customerId,
  );

  Future<List<CustomerTransactionModel>> getByType(
    String transactionType,
  );

  Future<List<CustomerTransactionModel>> getBySource(
    String sourceType,
    int sourceId,
  );

  Future<List<CustomerTransactionModel>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? customerId,
  });

  Future<List<CustomerTransactionModel>> searchTransactions(
    String keyword, {
    int? customerId,
  });

  Future<int> getCustomerBalance(int customerId);

  Future<({int debit, int credit, int balance})> getCustomerTotals(
    int customerId,
  );

  Stream<int> watchCustomerBalance(int customerId);

  Future<int> getCustomerTransactionsCount(int customerId);

  Future<int> reverseTransaction({
    required int transactionId,
    required String reversalNumber,
    required DateTime reversalDate,
    int? createdBy,
    String? notes,
  });
}
