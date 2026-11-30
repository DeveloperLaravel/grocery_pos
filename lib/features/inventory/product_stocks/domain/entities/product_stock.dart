
import 'package:equatable/equatable.dart';

class ProductStock extends Equatable {
  final int id;
  final int storeId;
  final int productId;

  final double quantity;
  final double reservedQuantity;
  final double availableQuantity;

  final double minStock;
  final double? maxStock;

  final double averageCost;
  final double totalCost;

  final bool isActive;

  final DateTime? lastMovementAt;
  final DateTime createdAt;
  final DateTime? updatedAt;

  const ProductStock({
    required this.id,
    required this.storeId,
    required this.productId,
    required this.quantity,
    required this.reservedQuantity,
    required this.availableQuantity,
    required this.minStock,
    this.maxStock,
    required this.averageCost,
    required this.totalCost,
    required this.isActive,
    this.lastMovementAt,
    required this.createdAt,
    this.updatedAt,
  });

  bool get isLowStock =>
      isActive && availableQuantity <= minStock;

  bool get isOutOfStock =>
      isActive && availableQuantity <= 0;

  bool get hasReservedQuantity =>
      reservedQuantity > 0;

  bool get isEmpty =>
      quantity == 0 && reservedQuantity == 0;

  double get stockValue => totalCost;

  @override
  List<Object?> get props => [
        id,
        storeId,
        productId,
        quantity,
        reservedQuantity,
        availableQuantity,
        minStock,
        maxStock,
        averageCost,
        totalCost,
        isActive,
        lastMovementAt,
        createdAt,
        updatedAt,
      ];
}
