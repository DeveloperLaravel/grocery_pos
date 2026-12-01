
import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_count_item.dart';

part 'stock_count.freezed.dart';

enum StockCountStatus {
  draft,
  inProgress,
  completed,
  approved,
  applied,
  cancelled,
}

@freezed
abstract class StockCount with _$StockCount {
  const factory StockCount({
    required int id,
    required String countNumber,
    required int storeId,

    @Default(StockCountStatus.draft)
    StockCountStatus status,

    required DateTime countDate,
    DateTime? startedAt,
    DateTime? completedAt,
    DateTime? approvedAt,
    DateTime? appliedAt,

    @Default(false) bool isBlindCount,
    @Default(false) bool freezeStock,

    String? note,

    String? createdBy,
    String? countedBy,
    String? approvedBy,
    String? appliedBy,

    required DateTime createdAt,
    required DateTime updatedAt,

    @Default([]) List<StockCountItem> items,
  }) = _StockCount;

  const StockCount._();

  bool get isDraft => status == StockCountStatus.draft;

  bool get isInProgress =>
      status == StockCountStatus.inProgress;

  bool get isCompleted =>
      status == StockCountStatus.completed;

  bool get isApproved =>
      status == StockCountStatus.approved;

  bool get isApplied =>
      status == StockCountStatus.applied;

  bool get isCancelled =>
      status == StockCountStatus.cancelled;

  int get totalItems => items.length;

  int get countedItems =>
      items.where((item) => item.isCounted).length;

  int get pendingItems =>
      items.where((item) => item.isPending).length;

  int get surplusItems =>
      items.where((item) => item.isSurplus).length;

  int get shortageItems =>
      items.where((item) => item.isShortage).length;

  int get matchingItems =>
      items.where(
        (item) => item.isCounted && !item.hasDifference,
      ).length;

  double get totalSurplusValue => items
      .where((item) => item.isSurplus)
      .fold(0, (sum, item) => sum + item.differenceCost);

  double get totalShortageValue => items
      .where((item) => item.isShortage)
      .fold(0, (sum, item) => sum + item.differenceCost.abs());
}
