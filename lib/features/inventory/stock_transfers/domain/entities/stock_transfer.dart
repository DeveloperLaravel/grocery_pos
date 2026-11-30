
import 'package:equatable/equatable.dart';

import 'stock_transfer_item.dart';

class StockTransfer extends Equatable {
  final int id;

  final String transferNumber;

  final int fromStoreId;
  final int toStoreId;

  final String status;

  final DateTime transferDate;
  final DateTime? expectedArrivalDate;

  final DateTime? shippedAt;
  final DateTime? receivedAt;

  final String? note;

  final String? createdBy;
  final String? approvedBy;
  final String? shippedBy;
  final String? receivedBy;

  final DateTime createdAt;
  final DateTime updatedAt;

  final List<StockTransferItem> items;

  const StockTransfer({
    required this.id,
    required this.transferNumber,
    required this.fromStoreId,
    required this.toStoreId,
    required this.status,
    required this.transferDate,
    this.expectedArrivalDate,
    this.shippedAt,
    this.receivedAt,
    this.note,
    this.createdBy,
    this.approvedBy,
    this.shippedBy,
    this.receivedBy,
    required this.createdAt,
    required this.updatedAt,
    this.items = const [],
  });

  double get totalQuantity =>
      items.fold(0, (sum, item) => sum + item.baseQuantity);

  double get totalShippedQuantity =>
      items.fold(0, (sum, item) => sum + item.shippedQuantity);

  double get totalReceivedQuantity =>
      items.fold(0, (sum, item) => sum + item.receivedQuantity);

  double get totalCost =>
      items.fold(0, (sum, item) => sum + item.totalCost);

  int get itemsCount => items.length;

  bool get isDraft => status == 'draft';

  bool get isApproved => status == 'approved';

  bool get isShipped => status == 'shipped';

  bool get isPartiallyReceived =>
      status == 'partially_received';

  bool get isReceived => status == 'received';

  bool get isCancelled => status == 'cancelled';

  @override
  List<Object?> get props => [
        id,
        transferNumber,
        fromStoreId,
        toStoreId,
        status,
        transferDate,
        expectedArrivalDate,
        shippedAt,
        receivedAt,
        note,
        createdBy,
        approvedBy,
        shippedBy,
        receivedBy,
        createdAt,
        updatedAt,
        items,
      ];
}
