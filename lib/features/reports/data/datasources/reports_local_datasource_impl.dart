import '../models/daily_sales_report_model.dart';
import '../models/top_product_report_model.dart';
import '../models/sales_report_model.dart';
import 'package:injectable/injectable.dart';

import 'package:grocery_pos/core/database/daos/reports_dao.dart';
import 'reports_local_datasource.dart';

@LazySingleton(as: ReportsLocalDataSource)
class ReportsLocalDataSourceImpl implements ReportsLocalDataSource {
  final ReportsDao _dao;

  ReportsLocalDataSourceImpl(this._dao);

  @override
  Future<SalesReportModel> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _dao
        .getSalesReport(startDate: startDate, endDate: endDate)
        .then(SalesReportModel.fromMap);
  }

  @override
  Future<List<TopProductReportModel>> getTopProducts({
    required DateTime startDate,
    required DateTime endDate,
    required int limit,
  }) {
    return _dao
        .getTopProducts(startDate: startDate, endDate: endDate, limit: limit)
        .then(
          (rows) =>
              rows.map(TopProductReportModel.fromMap).toList(growable: false),
        );
  }

  @override
  Future<List<DailySalesReportModel>> getDailySales({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _dao
        .getDailySales(startDate: startDate, endDate: endDate)
        .then(
          (rows) =>
              rows.map(DailySalesReportModel.fromMap).toList(growable: false),
        );
  }
}
