
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/price_list_item.dart';
import '../models/price_list_item_model.dart';

extension PriceListItemDbMapper on PriceListItemDb {
  PriceListItemModel toModel() {
    return PriceListItemModel(
      id: id,
      priceListId: priceListId,
      productId: productId,
      productUnitId: productUnitId,
      price: price,
      minimumQuantity: minimumQuantity,
      maximumQuantity: maximumQuantity,
      startsAt: startsAt,
      endsAt: endsAt,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension PriceListItemModelMapper on PriceListItemModel {
  PriceListItem toEntity() {
    return PriceListItem(
      id: id,
      priceListId: priceListId,
      productId: productId,
      productUnitId: productUnitId,
      price: price,
      minimumQuantity: minimumQuantity,
      maximumQuantity: maximumQuantity,
      startsAt: startsAt,
      endsAt: endsAt,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension PriceListItemEntityMapper on PriceListItem {
  PriceListItemsCompanion toCompanion() {
    return PriceListItemsCompanion(
      priceListId: Value(priceListId),
      productId: Value(productId),
      productUnitId: Value(productUnitId),
      price: Value(price),
      minimumQuantity: Value(minimumQuantity),
      maximumQuantity: Value(maximumQuantity),
      startsAt: Value(startsAt),
      endsAt: Value(endsAt),
      isActive: Value(isActive),
    );
  }
}
