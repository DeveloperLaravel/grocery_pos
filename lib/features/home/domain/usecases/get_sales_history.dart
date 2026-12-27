import '../repositories/sales_history.dart';
import 'package:injectable/injectable.dart';


@lazySingleton
class GetSalesHistory {
  final SalesHistory repository;
  const GetSalesHistory(this.repository);

  Future<List<double>> call(DateTime now) => repository.dailyTotals(
    DateTime(now.year, now.month, now.day - 59), 60,
  );
}
