import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/daily_sales_report_entity.dart';
import '../repositories/reports_repository.dart';

@injectable
class GetDailySalesReport {
  final ReportsRepository repository;
  GetDailySalesReport(this.repository);

  TaskEither<String, List<DailySalesReportEntity>> call(
          {required DateTime startDate, required DateTime endDate}) =>
      repository.getDailySales(startDate: startDate, endDate: endDate);
}
