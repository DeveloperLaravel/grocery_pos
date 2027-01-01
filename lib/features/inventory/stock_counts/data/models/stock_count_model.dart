import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_count.dart';
import 'stock_count_item_model.dart';

part 'stock_count_model.freezed.dart';
part 'stock_count_model.g.dart';

@freezed
abstract class StockCountModel with _$StockCountModel {
  const factory StockCountModel({
    required int id,
    required String countNumber,
    required int storeId,
    @Default('draft') String status,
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
    @Default([]) List<StockCountItemModel> items,
  }) = _StockCountModel;

  factory StockCountModel.fromJson(Map<String, dynamic> json) =>
      _$StockCountModelFromJson(json);
}

extension StockCountStorage on StockCountStatus {
  String get storageKey => this == StockCountStatus.inProgress ? 'in_progress' : name;

  static StockCountStatus decode(String raw) =>
      StockCountStatus.values.firstWhere(
        (value) => value.storageKey == raw || value.name == raw,
        orElse: () => throw FormatException('حالة جرد غير معروفة', raw),
      );
}

extension StockCountModelMapper on StockCountModel {
  StockCount toEntity() {
    return StockCount(
      id: id,
      countNumber: countNumber,
      storeId: storeId,
      status: StockCountStorage.decode(status),
      countDate: countDate,
      startedAt: startedAt,
      completedAt: completedAt,
      approvedAt: approvedAt,
      appliedAt: appliedAt,
      isBlindCount: isBlindCount,
      freezeStock: freezeStock,
      note: note,
      createdBy: createdBy,
      countedBy: countedBy,
      approvedBy: approvedBy,
      appliedBy: appliedBy,
      createdAt: createdAt,
      updatedAt: updatedAt,
      items: items.map((e) => e.toEntity()).toList(),
    );
  }
}
