
import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/reports_dao.dart';
import 'reports_local_datasource.dart';

@LazySingleton(as: ReportsLocalDataSource)
class ReportsLocalDataSourceImpl
    implements ReportsLocalDataSource {
  final ReportsDao _dao;

  ReportsLocalDataSourceImpl(this._dao);

  @override
  Future<Map<String, dynamic>> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _dao.getSalesReport(
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  Future<List<Map<String, dynamic>>> getTopProducts({
    required DateTime startDate,
    required DateTime endDate,
    required int limit,
  }) {
    return _dao.getTopProducts(
      startDate: startDate,
      endDate: endDate,
      limit: limit,
    );
  }

  @override
  Future<List<Map<String, dynamic>>> getDailySales({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _dao.getDailySales(
      startDate: startDate,
      endDate: endDate,
    );
  }
}
