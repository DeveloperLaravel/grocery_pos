
import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_list_item.freezed.dart';

@freezed
abstract class PriceListItem with _$PriceListItem {
  const factory PriceListItem({
    required int id,
    required int priceListId,
    required int productId,
    int? productUnitId,
    required double price,
    @Default(1.0) double minimumQuantity,
    double? maximumQuantity,
    DateTime? startsAt,
    DateTime? endsAt,
    @Default(true) bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PriceListItem;
}
