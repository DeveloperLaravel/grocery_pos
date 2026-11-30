
import 'package:equatable/equatable.dart';

class StockMovement extends Equatable {
  final int id;

  final int storeId;
  final int productId;
  final int? productUnitId;

  final String? movementNumber;
  final String movementType;

  final String? referenceType;
  final int? referenceId;

  final double enteredQuantity;
  final double conversionFactor;
  final double quantity;

  final String unitName;

  final double previousQuantity;
  final double newQuantity;

  final double unitCost;
  final double totalCost;

  final String? note;
  final int? createdBy;

  final DateTime movementDate;
  final DateTime createdAt;

  const StockMovement({
    required this.id,
    required this.storeId,
    required this.productId,
    this.productUnitId,
    this.movementNumber,
    required this.movementType,
    this.referenceType,
    this.referenceId,
    required this.enteredQuantity,
    required this.conversionFactor,
    required this.quantity,
    required this.unitName,
    required this.previousQuantity,
    required this.newQuantity,
    required this.unitCost,
    required this.totalCost,
    this.note,
    this.createdBy,
    required this.movementDate,
    required this.createdAt,
  });

  double get difference => newQuantity - previousQuantity;

  bool get isIncoming => [
        'in',
        'purchase',
        'return',
        'transfer_in',
      ].contains(movementType);

  bool get isOutgoing => [
        'out',
        'sale',
        'transfer_out',
      ].contains(movementType);

  bool get isAdjustment => movementType == 'adjustment';

  @override
  List<Object?> get props => [
        id,
        storeId,
        productId,
        productUnitId,
        movementNumber,
        movementType,
        referenceType,
        referenceId,
        enteredQuantity,
        conversionFactor,
        quantity,
        unitName,
        previousQuantity,
        newQuantity,
        unitCost,
        totalCost,
        note,
        createdBy,
        movementDate,
        createdAt,
      ];
}
