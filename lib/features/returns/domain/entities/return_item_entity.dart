
import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_item_entity.freezed.dart';

@freezed
abstract class ReturnItemEntity with _$ReturnItemEntity {
  const factory ReturnItemEntity({
    required int id,
    required int returnId,
    required int saleItemId,
    required int productId,
    int? productUnitId,

    required String productName,
    required String unitName,

    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required String baseUnit,

    required double unitPrice,
    required double originalQuantity,
    required double originalBaseQuantity,

    required double discountPercentage,
    required double discountAmount,

    required double taxPercentage,
    required double taxAmount,

    required double subtotal,
    required double totalAmount,

    required String itemCondition,
    required String inventoryDisposition,
    required bool addedToStock,

    String? reason,
    String? notes,

    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _ReturnItemEntity;
}
