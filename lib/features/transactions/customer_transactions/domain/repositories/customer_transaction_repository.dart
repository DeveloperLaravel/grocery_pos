
import 'package:fpdart/fpdart.dart';

import '../entities/customer_transaction.dart';

abstract class CustomerTransactionRepository {
  TaskEither<String, int> insert(CustomerTransaction transaction);

  TaskEither<String, List<int>> insertMany(
    List<CustomerTransaction> transactions,
  );

  TaskEither<String, List<CustomerTransaction>> getAll();

  Stream<List<CustomerTransaction>> watchAll();

  TaskEither<String, CustomerTransaction?> getById(int id);

  TaskEither<String, CustomerTransaction?> getByNumber(String number);

  TaskEither<String, List<CustomerTransaction>> getByCustomer(
    int customerId,
  );

  Stream<List<CustomerTransaction>> watchByCustomer(int customerId);

  TaskEither<String, List<CustomerTransaction>> getByType(String type);

  TaskEither<String, List<CustomerTransaction>> getBySource(
    String sourceType,
    int sourceId,
  );

  TaskEither<String, List<CustomerTransaction>> getByDateRange({
    required DateTime from,
    required DateTime to,
    int? customerId,
  });

  TaskEither<String, List<CustomerTransaction>> search(
    String keyword, {
    int? customerId,
  });

  TaskEither<String, int> getBalance(int customerId);

  TaskEither<String, ({int debit, int credit, int balance})> getTotals(
    int customerId,
  );

  Stream<int> watchBalance(int customerId);

  TaskEither<String, int> getCount(int customerId);

  TaskEither<String, int> reverse({
    required int transactionId,
    required String reversalNumber,
    required DateTime reversalDate,
    int? createdBy,
    String? notes,
  });
}
