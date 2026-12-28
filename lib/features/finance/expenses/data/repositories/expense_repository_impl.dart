import 'package:fpdart/fpdart.dart';

import 'package:injectable/injectable.dart';
import '../../domain/entities/expense.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasources/expenses_local_data_source.dart';
import '../mappers/expense_mapper.dart';
import '../models/expense_model.dart';

@LazySingleton(as: ExpenseRepository)
class ExpenseRepositoryImpl implements ExpenseRepository {
  final ExpensesLocalDataSource _source;
  ExpenseRepositoryImpl(this._source);
  Future<Either<String, T>> _run<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } catch (error) {
      return Left(error.toString());
    }
  }

  List<Expense> _entities(List<ExpenseModel> rows) =>
      rows.map(ExpenseMapper.toEntity).toList();
  // CREATE
  @override
  Future<Either<String, int>> createExpense(Expense expense) =>
      _run(() => _source.insertExpense(ExpenseMapper.fromEntity(expense)));

  // UPDATE
  @override
  Future<Either<String, bool>> updateExpense(Expense expense) =>
      _run(() => _source.updateExpense(ExpenseMapper.fromEntity(expense)));

  // READ
  @override
  Future<Either<String, Expense?>> getExpenseById(int id) => _run(() async {
    final row = await _source.getExpenseById(id);
    return row == null ? null : ExpenseMapper.toEntity(row);
  });

  @override
  Future<Either<String, List<Expense>>> getAllExpenses() =>
      _run(() => _source.getAllExpenses().then(_entities));

  @override
  Future<Either<String, List<Expense>>> getExpensesByCategory(int categoryId) =>
      _run(() => _source.getExpensesByCategory(categoryId).then(_entities));

  @override
  Future<Either<String, List<Expense>>> getExpensesByPaymentMethod(
    int paymentMethodId,
  ) => _run(
    () => _source.getExpensesByPaymentMethod(paymentMethodId).then(_entities),
  );

  @override
  Future<Either<String, List<Expense>>> getExpensesByStatus(String status) =>
      _run(() => _source.getExpensesByStatus(status).then(_entities));

  // DATE FILTER
  @override
  Future<Either<String, List<Expense>>> getExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) => _run(
    () => _source
        .getExpensesByDateRange(startDate: startDate, endDate: endDate)
        .then(_entities),
  );

  // WATCH
  @override
  Stream<List<Expense>> watchAllExpenses() =>
      _source.watchAllExpenses().map(_entities);

  @override
  Stream<List<Expense>> watchExpensesByCategory(int categoryId) =>
      _source.watchExpensesByCategory(categoryId).map(_entities);

  @override
  Stream<List<Expense>> watchExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) => _source
      .watchExpensesByDateRange(startDate: startDate, endDate: endDate)
      .map(_entities);

  // SEARCH
  @override
  Future<Either<String, List<Expense>>> searchExpenses(String keyword) =>
      _run(() => _source.searchExpenses(keyword).then(_entities));

  // CANCEL
  @override
  Future<Either<String, int>> cancelExpense({
    required int id,
    required int cancelledBy,
    required String reason,
  }) => _run(
    () =>
        _source.cancelExpense(id: id, cancelledBy: cancelledBy, reason: reason),
  );

  // TOTALS
  @override
  Future<Either<String, double>> getTotalExpenses() =>
      _run(() => _source.getTotalExpenses());

  @override
  Future<Either<String, double>> getTotalExpensesByDateRange({
    required DateTime startDate,
    required DateTime endDate,
  }) => _run(
    () => _source.getTotalExpensesByDateRange(
      startDate: startDate,
      endDate: endDate,
    ),
  );

  @override
  Future<Either<String, double>> getTotalByCategory(int categoryId) =>
      _run(() => _source.getTotalByCategory(categoryId));

  @override
  Future<Either<String, double>> getTotalByPaymentMethod(int paymentMethodId) =>
      _run(() => _source.getTotalByPaymentMethod(paymentMethodId));

  // COUNT
  @override
  Future<Either<String, int>> countExpenses() =>
      _run(() => _source.countExpenses());

  @override
  Future<Either<String, int>> countExpensesByStatus(String status) =>
      _run(() => _source.countExpensesByStatus(status));
}
