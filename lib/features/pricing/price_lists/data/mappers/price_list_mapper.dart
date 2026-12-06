
import 'package:drift/drift.dart';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/price_list.dart';
import '../models/price_list_model.dart';

extension PriceListDbMapper on PriceListDb {
  PriceListModel toModel() {
    return PriceListModel(
      id: id,
      name: name,
      code: code,
      description: description,
      listType: listType,
      customerId: customerId,
      isDefault: isDefault,
      isActive: isActive,
      startsAt: startsAt,
      endsAt: endsAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension PriceListModelMapper on PriceListModel {
  PriceList toEntity() {
    return PriceList(
      id: id,
      name: name,
      code: code,
      description: description,
      listType: listType,
      customerId: customerId,
      isDefault: isDefault,
      isActive: isActive,
      startsAt: startsAt,
      endsAt: endsAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension PriceListEntityMapper on PriceList {
  PriceListsCompanion toCompanion() {
    return PriceListsCompanion(
      name: Value(name),
      code: Value(code),
      description: Value(description),
      listType: Value(listType),
      customerId: Value(customerId),
      isDefault: Value(isDefault),
      isActive: Value(isActive),
      startsAt: Value(startsAt),
      endsAt: Value(endsAt),
    );
  }
}
