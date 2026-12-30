import 'price_list_rules.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/price_list.dart';
import '../repositories/price_list_repository.dart';

// =====================================================
// GET ALL
// =====================================================
@lazySingleton
class WatchPriceLists {
  final PriceListRepository repository;

  WatchPriceLists(this.repository);

  Stream<List<PriceList>> call() {
    return repository.watchAll();
  }
}

@lazySingleton
class GetPriceLists {
  final PriceListRepository repository;

  GetPriceLists(this.repository);

  TaskEither<String, List<PriceList>> call() {
    return TaskEither(() => repository.getAll());
  }
}

// =====================================================
// GET ACTIVE
// =====================================================

@lazySingleton
class GetActivePriceLists {
  final PriceListRepository repository;

  GetActivePriceLists(this.repository);

  TaskEither<String, List<PriceList>> call() {
    return TaskEither(() => repository.getActiveLists());
  }
}

// =====================================================
// GET BY ID
// =====================================================

@lazySingleton
class GetPriceListById {
  final PriceListRepository repository;

  GetPriceListById(this.repository);

  TaskEither<String, PriceList?> call(int id) {
    return TaskEither(() => repository.getById(id));
  }
}

// =====================================================
// GET BY CODE
// =====================================================

@lazySingleton
class GetPriceListByCode {
  final PriceListRepository repository;

  GetPriceListByCode(this.repository);

  TaskEither<String, PriceList?> call(String code) {
    return TaskEither(() => repository.getByCode(code));
  }
}

// =====================================================
// GET DEFAULT
// =====================================================

@lazySingleton
class GetDefaultPriceList {
  final PriceListRepository repository;

  GetDefaultPriceList(this.repository);

  TaskEither<String, PriceList?> call() {
    return TaskEither(() => repository.getDefault());
  }
}

// =====================================================
// GET BY CUSTOMER
// =====================================================

@lazySingleton
class GetPriceListsByCustomer {
  final PriceListRepository repository;

  GetPriceListsByCustomer(this.repository);

  TaskEither<String, List<PriceList>> call(int customerId) {
    return TaskEither(() => repository.getByCustomer(customerId));
  }
}

// =====================================================
// SEARCH
// =====================================================

@lazySingleton
class SearchPriceLists {
  final PriceListRepository repository;

  SearchPriceLists(this.repository);

  TaskEither<String, List<PriceList>> call(String query) {
    return TaskEither(() => repository.search(query));
  }
}

// =====================================================
// CREATE
// =====================================================

@lazySingleton
class CreatePriceList {
  final PriceListRepository repository;

  CreatePriceList(this.repository);

  TaskEither<String, int> call(PriceList priceList) {
    final error = PriceListRules.nameError(priceList.name);
    if (error != null) {
      return TaskEither(() async => left(error));
    }
    return TaskEither(() => repository.create(priceList));
  }
}

// =====================================================
// UPDATE
// =====================================================

@lazySingleton
class UpdatePriceList {
  final PriceListRepository repository;

  UpdatePriceList(this.repository);

  TaskEither<String, bool> call({
    required int id,
    required PriceList priceList,
  }) {
    final error = PriceListRules.nameError(priceList.name);
    if (error != null) {
      return TaskEither(() async => left(error));
    }
    return TaskEither(() => repository.update(id, priceList));
  }
}

// =====================================================
// SET DEFAULT
// =====================================================

@lazySingleton
class SetDefaultPriceList {
  final PriceListRepository repository;

  SetDefaultPriceList(this.repository);

  TaskEither<String, bool> call(int id) {
    return TaskEither(() => repository.setDefault(id));
  }
}

// =====================================================
// SET ACTIVE
// =====================================================

@lazySingleton
class SetPriceListActive {
  final PriceListRepository repository;

  SetPriceListActive(this.repository);

  TaskEither<String, bool> call({required int id, required bool active}) {
    return TaskEither(() => repository.setActive(id, active));
  }
}

// =====================================================
// DELETE
// =====================================================

@lazySingleton
class DeletePriceList {
  final PriceListRepository repository;

  DeletePriceList(this.repository);

  TaskEither<String, bool> call(int id) {
    return TaskEither(() => repository.delete(id));
  }
}
