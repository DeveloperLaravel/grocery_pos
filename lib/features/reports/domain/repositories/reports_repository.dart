
import 'package:fpdart/fpdart.dart';

import '../entities/sales_report.dart';
import '../entities/top_product_report_entity.dart';
import '../entities/daily_sales_report_entity.dart';

abstract class ReportsRepository {
  TaskEither<String, SalesReportEntity> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  });

  TaskEither<String, List<TopProductReportEntity>> getTopProducts({
    required DateTime startDate,
    required DateTime endDate,
    int limit = 10,
  });

  TaskEither<String, List<DailySalesReportEntity>> getDailySales({
    required DateTime startDate,
    required DateTime endDate,
  });
}
