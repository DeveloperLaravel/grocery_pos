import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/finance/expenses_dao.dart';
import '../mappers/expense_mapper.dart';
import '../models/expense_model.dart';
import 'expenses_local_data_source.dart';

@LazySingleton(as: ExpensesLocalDataSource)
class ExpensesLocalDataSourceImpl implements ExpensesLocalDataSource {
  final ExpensesDao _dao;

  ExpensesLocalDataSourceImpl(this._dao);

  // CREATE
  @override
  Future<int> insertExpense(ExpenseModel expense) {
    return _dao.insertExpense(
      ExpenseMapper.toCompanion(expense),
    );
  }

  // UPDATE
  @override
  Future<bool> updateExpense(ExpenseModel expense) {
    if (expense.id == null) {
      throw ArgumentError('Expense ID is required.');
    }

    return _dao.updateExpense(
      ExpenseMapper.toCompanion(
        expense,
        forUpdate: true,
      ),
    );
  }

  // READ
  @override
  Future<ExpenseModel?> getExpenseById(int id) async {
    final result = await _dao.getExpenseById(id);

    return result == null ? null : ExpenseMapper.fromDb(result);
  }

  @override
  Future<List<ExpenseModel>> getAllExpenses() async {
    final result = await _dao.getAllExpenses();

    return result.map(ExpenseMapper.fromDb).toList();
  }

  @override
  Future<List<ExpenseModel>> getExpensesByCategory(
    int categoryId,
  ) async {
    final result = await _dao.getExpensesByCategory(categoryId);

    return result.map(ExpenseMapper.fromDb).toList();
  }

  @override
  Future<List<ExpenseModel>> getExpensesByPaymentMethod(
    int paymentMethodId,
  ) async {
    final result = await _dao.getExpensesByPaymentMethod(
      paymentMethodId,
    );

    return result.map(ExpenseMapper.fromDb).toList();
  }

  @override
  Future<List<ExpenseModel>> getExpensesByStatus(
    String status,
  ) async {
    final result = await _dao.getExpensesByStatus(status);

    return result.map(ExpenseMapper.fromDb).toList();
  }

  // DATE FILTER
  @override
  Future<List<ExpenseModel>> getExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final result = await _dao.getExpensesByDateRange(
      startDate: startDate,
      endDate: endDate,
    );

    return result.map(ExpenseMapper.fromDb).toList();
  }

  // WATCH
  @override
  Stream<List<ExpenseModel>> watchAllExpenses() {
    return _dao.watchAllExpenses().map(
          (items) => items.map(ExpenseMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<ExpenseModel>> watchExpensesByCategory(
    int categoryId,
  ) {
    return _dao.watchExpensesByCategory(categoryId).map(
          (items) => items.map(ExpenseMapper.fromDb).toList(),
        );
  }

  @override
  Stream<List<ExpenseModel>> watchExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _dao
        .watchExpensesByDateRange(
          startDate: startDate,
          endDate: endDate,
        )
        .map(
          (items) => items.map(ExpenseMapper.fromDb).toList(),
        );
  }

  // SEARCH
  @override
  Future<List<ExpenseModel>> searchExpenses(
    String keyword,
  ) async {
    final result = await _dao.searchExpenses(keyword);

    return result.map(ExpenseMapper.fromDb).toList();
  }

  // CANCEL
  @override
  Future<int> cancelExpense({
    required int id,
    required int cancelledBy,
    required String reason,
  }) {
    return _dao.cancelExpense(
      id: id,
      cancelledBy: cancelledBy,
      reason: reason,
    );
  }

  // TOTALS
  @override
  Future<double> getTotalExpenses() {
    return _dao.getTotalExpenses();
  }

  @override
  Future<double> getTotalExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _dao.getTotalExpensesByDateRange(
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  Future<double> getTotalByCategory(int categoryId) {
    return _dao.getTotalByCategory(categoryId);
  }

  @override
  Future<double> getTotalByPaymentMethod(int paymentMethodId) {
    return _dao.getTotalByPaymentMethod(paymentMethodId);
  }

  // COUNT
  @override
  Future<int> countExpenses() {
    return _dao.countExpenses();
  }

  @override
  Future<int> countExpensesByStatus(String status) {
    return _dao.countExpensesByStatus(status);
  }
}
