import 'package:injectable/injectable.dart';
import 'package:fpdart/fpdart.dart';
import '../entities/top_product_report_entity.dart';
import '../repositories/reports_repository.dart';

@injectable
class GetTopProductsReport {
  final ReportsRepository repository;
  GetTopProductsReport(this.repository);

  TaskEither<String, List<TopProductReportEntity>> call(
          {required DateTime startDate,
          required DateTime endDate,
          int limit = 10}) =>
      repository.getTopProducts(
          startDate: startDate, endDate: endDate, limit: limit);
}
