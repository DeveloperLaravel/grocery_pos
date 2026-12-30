final class ReportPeriod {
  final DateTime start;
  final DateTime end;
  ReportPeriod(DateTime from, DateTime to)
    : start = DateTime(from.year, from.month, from.day),
      end = DateTime(to.year, to.month, to.day) {
    if (start.isAfter(end)) throw ArgumentError('فترة غير صالحة');
  }
}
