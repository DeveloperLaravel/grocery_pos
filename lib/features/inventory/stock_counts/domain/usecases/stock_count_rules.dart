import '../entities/stock_count.dart';

abstract final class StockCountRules {
  static List<StockCount> filter(
    List<StockCount> rows,
    String search,
    StockCountStatus? status,
  ) {
    final query = search.trim().toLowerCase();
    return rows
        .where(
          (row) =>
              (status == null || row.status == status) &&
              row.countNumber.toLowerCase().contains(query),
        )
        .toList();
  }

  static (int, int, int) totals(List<StockCount> rows) {
    int draft = 0, progress = 0, completed = 0;
    for (final row in rows) {
      if (row.isDraft) {
        draft++;
      } else if (row.isInProgress) {
        progress++;
      } else if (row.isCompleted || row.isApproved || row.isApplied) {
        completed++;
      }
    }
    return (draft, progress, completed);
  }

  static String nextNumber(DateTime now) => 'CNT-${now.millisecondsSinceEpoch}';
  static ({String number, int storeId})? parse(String raw, String store) {
    final number = raw.trim();
    final id = int.tryParse(store.trim(), radix: 10);
    if (number.isEmpty || id == null || id <= 0) return null;
    return (number: number, storeId: id);
  }

  static double progress(int value, int total) =>
      total <= 0 ? 0.0 : (value / total).clamp(0.0, 1.0).toDouble();
  static List<String> actions(StockCountStatus status) => switch (status) {
    StockCountStatus.draft => const ['start', 'delete'],
    StockCountStatus.inProgress => const ['complete', 'cancel'],
    StockCountStatus.completed => const ['approve', 'cancel'],
    StockCountStatus.approved => const ['apply'],
    StockCountStatus.applied || StockCountStatus.cancelled => const [],
  };
}
