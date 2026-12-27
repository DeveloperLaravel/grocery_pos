import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/repositories/sales_history.dart';

@LazySingleton(as: SalesHistory)
class DriftSalesHistory implements SalesHistory {
  final AppDatabase db;
  const DriftSalesHistory(this.db);

  @override
  Future<List<double>> dailyTotals(DateTime start, int days) async {
    final end = DateTime(start.year, start.month, start.day + days);
    final sales = db.sales;
    // Mirror HomeDao.getTodaySalesTotal, including its status policy.
    final query = db.selectOnly(sales)
      ..addColumns([sales.createdAt, sales.total])
      ..where(sales.createdAt.isBiggerOrEqualValue(start) &
          sales.createdAt.isSmallerThanValue(end));
    final values = List<double>.filled(days, 0);
    final first = DateTime.utc(start.year, start.month, start.day);
    for (final row in await query.get()) {
      final date = row.read(sales.createdAt)!.toLocal();
      final index = DateTime.utc(date.year, date.month, date.day)
          .difference(first).inDays;
      if (index >= 0 && index < days) {
        values[index] += row.read(sales.total) ?? 0.0;
      }
    }
    return List<double>.unmodifiable(values);
  }
}
