abstract interface class SalesHistory {
  Future<List<double>> dailyTotals(DateTime start, int days);
}
