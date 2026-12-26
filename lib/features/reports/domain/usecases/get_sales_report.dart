import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/sales_report.dart';
import '../repositories/reports_repository.dart';

@injectable
class GetSalesReport {
  final ReportsRepository repository;
  GetSalesReport(this.repository);

  TaskEither<String, SalesReportEntity> call(
          {required DateTime startDate, required DateTime endDate}) =>
      repository.getSalesReport(startDate: startDate, endDate: endDate);
}
