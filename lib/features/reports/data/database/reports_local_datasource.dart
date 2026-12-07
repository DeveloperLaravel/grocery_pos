
abstract class ReportsLocalDataSource {
  Future<Map<String, dynamic>> getSalesReport({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<List<Map<String, dynamic>>> getTopProducts({
    required DateTime startDate,
    required DateTime endDate,
    required int limit,
  });

  Future<List<Map<String, dynamic>>> getDailySales({
    required DateTime startDate,
    required DateTime endDate,
  });
}
