import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../domain/repositories/reports_repository.dart';
import '../datasources/reports_local_datasource.dart';
import '../mappers/reports_mapper.dart';
import '../../domain/entities/sales_report.dart';
import '../models/sales_report_model.dart';
import '../../domain/entities/daily_sales_report_entity.dart';
import '../models/daily_sales_report_model.dart';
import '../../domain/entities/top_product_report_entity.dart';
import '../models/top_product_report_model.dart';

@LazySingleton(as: ReportsRepository)
class ReportsRepositoryImpl implements ReportsRepository {
  final ReportsLocalDataSource source;
  ReportsRepositoryImpl(this.source);

  @override
  TaskEither<String, SalesReportEntity> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  }) => TaskEither.tryCatch(() async {
    final rows = await source.getSalesReport(
      startDate: startDate,
      endDate: endDate,
    );
    return SalesReportModel.fromMap(rows).toEntity();
  }, (_, _) => 'تعذر تحميل التقرير للفترة المحددة');

  @override
  TaskEither<String, List<DailySalesReportEntity>> getDailySales({
    required DateTime startDate,
    required DateTime endDate,
  }) => TaskEither.tryCatch(() async {
    final rows = await source.getDailySales(
      startDate: startDate,
      endDate: endDate,
    );
    return rows
        .map((row) => DailySalesReportModel.fromMap(row).toEntity())
        .toList(growable: false);
  }, (_, _) => 'تعذر تحميل التقرير للفترة المحددة');

  @override
  TaskEither<String, List<TopProductReportEntity>> getTopProducts({
    required DateTime startDate,
    required DateTime endDate,
    int limit = 10,
  }) => TaskEither.tryCatch(() async {
    final rows = await source.getTopProducts(
      startDate: startDate,
      endDate: endDate,
      limit: limit,
    );
    return rows
        .map((row) => TopProductReportModel.fromMap(row).toEntity())
        .toList(growable: false);
  }, (_, _) => 'تعذر تحميل التقرير للفترة المحددة');
}
