
import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_transfer_item_model.dart';

part 'stock_transfer_model.freezed.dart';

@freezed
abstract class StockTransferModel with _$StockTransferModel {
  const factory StockTransferModel({
    required int id,
    required String transferNumber,

    required int fromStoreId,
    required int toStoreId,

    required String status,

    required DateTime transferDate,
    DateTime? expectedArrivalDate,

    DateTime? shippedAt,
    DateTime? receivedAt,

    String? note,

    String? createdBy,
    String? approvedBy,
    String? shippedBy,
    String? receivedBy,

    required DateTime createdAt,
    required DateTime updatedAt,

    @Default([])
    List<StockTransferItemModel> items,
  }) = _StockTransferModel;
}
