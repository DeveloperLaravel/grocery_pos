
import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_list_item_model.freezed.dart';

@freezed
abstract class PriceListItemModel with _$PriceListItemModel {
  const factory PriceListItemModel({
    required int id,
    required int priceListId,
    required int productId,
    int? productUnitId,
    required double price,
    required double minimumQuantity,
    double? maximumQuantity,
    DateTime? startsAt,
    DateTime? endsAt,
    required bool isActive,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PriceListItemModel;
}
