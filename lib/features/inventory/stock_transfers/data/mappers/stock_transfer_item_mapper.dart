
import 'package:equatable/equatable.dart';

class StockTransferItem extends Equatable {
  final int id;
  final int transferId;
  final int productId;
  final int? productUnitId;

  final String unitName;

  final double enteredQuantity;
  final double conversionFactor;
  final double baseQuantity;

  final double shippedQuantity;
  final double receivedQuantity;

  final double unitCost;
  final double totalCost;

  final String? note;

  final DateTime createdAt;
  final DateTime updatedAt;

  const StockTransferItem({
    required this.id,
    required this.transferId,
    required this.productId,
    this.productUnitId,
    required this.unitName,
    required this.enteredQuantity,
    required this.conversionFactor,
    required this.baseQuantity,
    required this.shippedQuantity,
    required this.receivedQuantity,
    required this.unitCost,
    required this.totalCost,
    this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  double get remainingQuantity =>
      shippedQuantity - receivedQuantity;

  bool get isFullyReceived =>
      receivedQuantity >= shippedQuantity;

  @override
  List<Object?> get props => [
        id,
        transferId,
        productId,
        productUnitId,
        unitName,
        enteredQuantity,
        conversionFactor,
        baseQuantity,
        shippedQuantity,
        receivedQuantity,
        unitCost,
        totalCost,
        note,
        createdAt,
        updatedAt,
      ];
}
