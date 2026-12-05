
import 'package:fpdart/fpdart.dart';

import '../entities/expense.dart';

abstract class ExpenseRepository {
  // CREATE
  Future<Either<String, int>> createExpense(Expense expense);

  // UPDATE
  Future<Either<String, bool>> updateExpense(Expense expense);

  // READ
  Future<Either<String, Expense?>> getExpenseById(int id);

  Future<Either<String, List<Expense>>> getAllExpenses();

  Future<Either<String, List<Expense>>> getExpensesByCategory(
    int categoryId,
  );

  Future<Either<String, List<Expense>>> getExpensesByPaymentMethod(
    int paymentMethodId,
  );

  Future<Either<String, List<Expense>>> getExpensesByStatus(
    String status,
  );

  // DATE FILTER
  Future<Either<String, List<Expense>>> getExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  // WATCH
  Stream<List<Expense>> watchAllExpenses();

  Stream<List<Expense>> watchExpensesByCategory(int categoryId);

  Stream<List<Expense>> watchExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  // SEARCH
  Future<Either<String, List<Expense>>> searchExpenses(String keyword);

  // CANCEL
  Future<Either<String, int>> cancelExpense({
    required int id,
    required int cancelledBy,
    required String reason,
  });

  // TOTALS
  Future<Either<String, double>> getTotalExpenses();

  Future<Either<String, double>> getTotalExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<String, double>> getTotalByCategory(int categoryId);

  Future<Either<String, double>> getTotalByPaymentMethod(
    int paymentMethodId,
  );

  // COUNT
  Future<Either<String, int>> countExpenses();

  Future<Either<String, int>> countExpensesByStatus(String status);
}