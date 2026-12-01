
import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_adjustment_item.dart';

part 'stock_adjustment.freezed.dart';

@freezed
abstract class StockAdjustment with _$StockAdjustment {
  const factory StockAdjustment({
    required int id,
    required String adjustmentNumber,

    required int storeId,

    required String adjustmentType,
    required String status,
    required String reasonType,

    required DateTime adjustmentDate,

    DateTime? approvedAt,
    DateTime? appliedAt,

    String? note,

    String? createdBy,
    String? approvedBy,
    String? appliedBy,

    required DateTime createdAt,
    required DateTime updatedAt,

    @Default([]) List<StockAdjustmentItem> items,
  }) = _StockAdjustment;
}