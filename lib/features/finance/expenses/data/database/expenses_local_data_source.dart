
import '../models/expense_model.dart';

abstract class ExpensesLocalDataSource {
  Future<int> insertExpense(ExpenseModel expense);

  Future<bool> updateExpense(ExpenseModel expense);

  Future<ExpenseModel?> getExpenseById(int id);

  Future<List<ExpenseModel>> getAllExpenses();

  Future<List<ExpenseModel>> getExpensesByCategory(int categoryId);

  Future<List<ExpenseModel>> getExpensesByPaymentMethod(
    int paymentMethodId,
  );

  Future<List<ExpenseModel>> getExpensesByStatus(String status);

  Future<List<ExpenseModel>> getExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  Stream<List<ExpenseModel>> watchAllExpenses();

  Stream<List<ExpenseModel>> watchExpensesByCategory(int categoryId);

  Stream<List<ExpenseModel>> watchExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<List<ExpenseModel>> searchExpenses(String keyword);

  Future<int> cancelExpense({
    required int id,
    required int cancelledBy,
    required String reason,
  });

  Future<double> getTotalExpenses();

  Future<double> getTotalExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<double> getTotalByCategory(int categoryId);

  Future<double> getTotalByPaymentMethod(int paymentMethodId);

  Future<int> countExpenses();

  Future<int> countExpensesByStatus(String status);
}