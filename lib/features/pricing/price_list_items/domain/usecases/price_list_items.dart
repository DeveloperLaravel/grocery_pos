import 'price_list_item_rules.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/price_list_item.dart';
import '../repositories/price_list_item_repository.dart';

// =====================================================
// GET ALL
// =====================================================
@lazySingleton
class WatchPriceListItems {
  final PriceListItemRepository repository;

  WatchPriceListItems(this.repository);

  Stream<List<PriceListItem>> call() {
    return repository.watchAll();
  }
}

@lazySingleton
class WatchPriceListItemsByList {
  final PriceListItemRepository repository;

  WatchPriceListItemsByList(this.repository);

  Stream<List<PriceListItem>> call(int priceListId) {
    return repository.watchByPriceList(priceListId);
  }
}

@lazySingleton
class GetPriceListItems {
  final PriceListItemRepository repository;

  GetPriceListItems(this.repository);

  TaskEither<String, List<PriceListItem>> call() {
    return TaskEither(() => repository.getAll());
  }
}

// =====================================================
// GET BY PRICE LIST
// =====================================================

@lazySingleton
class GetPriceListItemsByList {
  final PriceListItemRepository repository;

  GetPriceListItemsByList(this.repository);

  TaskEither<String, List<PriceListItem>> call(int priceListId) {
    return TaskEither(() => repository.getByPriceList(priceListId));
  }
}

// =====================================================
// GET BY PRODUCT
// =====================================================

@lazySingleton
class GetPriceListItemsByProduct {
  final PriceListItemRepository repository;

  GetPriceListItemsByProduct(this.repository);

  TaskEither<String, List<PriceListItem>> call(int productId) {
    return TaskEither(() => repository.getByProduct(productId));
  }
}

// =====================================================
// GET BY ID
// =====================================================

@lazySingleton
class GetPriceListItemById {
  final PriceListItemRepository repository;

  GetPriceListItemById(this.repository);

  TaskEither<String, PriceListItem?> call(int id) {
    return TaskEither(() => repository.getById(id));
  }
}

// =====================================================
// GET APPLICABLE PRICE
// =====================================================

@lazySingleton
class GetApplicablePrice {
  final PriceListItemRepository repository;

  GetApplicablePrice(this.repository);

  TaskEither<String, PriceListItem?> call({
    required int priceListId,
    required int productId,
    required double quantity,
    int? productUnitId,
  }) {
    return TaskEither(
      () => repository.getApplicablePrice(
        priceListId: priceListId,
        productId: productId,
        quantity: quantity,
        productUnitId: productUnitId,
      ),
    );
  }
}

// =====================================================
// CHECK EXISTS
// =====================================================

@lazySingleton
class CheckPriceListItemExists {
  final PriceListItemRepository repository;

  CheckPriceListItemExists(this.repository);

  TaskEither<String, bool> call({
    required int priceListId,
    required int productId,
    int? productUnitId,
  }) {
    return TaskEither(
      () => repository.exists(
        priceListId: priceListId,
        productId: productId,
        productUnitId: productUnitId,
      ),
    );
  }
}

// =====================================================
// CREATE
// =====================================================

@lazySingleton
class CreatePriceListItem {
  final PriceListItemRepository repository;

  CreatePriceListItem(this.repository);

  TaskEither<String, int> call(PriceListItem item) {
    final error = PriceListItemRules.errorFor(item);
    if (error != null) {
      return TaskEither(() async => left(error));
    }
    return TaskEither(() => repository.create(item));
  }
}

// =====================================================
// UPDATE
// =====================================================

@lazySingleton
class UpdatePriceListItem {
  final PriceListItemRepository repository;

  UpdatePriceListItem(this.repository);

  TaskEither<String, bool> call({
    required int id,
    required PriceListItem item,
  }) {
    final error = PriceListItemRules.errorFor(item);
    if (error != null) {
      return TaskEither(() async => left(error));
    }
    return TaskEither(() => repository.update(id, item));
  }
}

// =====================================================
// SET ACTIVE
// =====================================================

@lazySingleton
class SetPriceListItemActive {
  final PriceListItemRepository repository;

  SetPriceListItemActive(this.repository);

  TaskEither<String, bool> call({required int id, required bool active}) {
    return TaskEither(() => repository.setActive(id, active));
  }
}

// =====================================================
// DELETE
// =====================================================

@lazySingleton
class DeletePriceListItem {
  final PriceListItemRepository repository;

  DeletePriceListItem(this.repository);

  TaskEither<String, bool> call(int id) {
    return TaskEither(() => repository.delete(id));
  }
}

// =====================================================
// DELETE BY PRICE LIST
// =====================================================

@lazySingleton
class DeletePriceListItemsByList {
  final PriceListItemRepository repository;

  DeletePriceListItemsByList(this.repository);

  TaskEither<String, int> call(int priceListId) {
    return TaskEither(() => repository.deleteByPriceList(priceListId));
  }
}
