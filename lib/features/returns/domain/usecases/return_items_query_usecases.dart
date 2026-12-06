
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/return_item_entity.dart';
import '../repositories/returns_repository.dart';

@lazySingleton
class GetAllReturnItems {
  final ReturnsRepository repository;
  GetAllReturnItems(this.repository);

  TaskEither<String, List<ReturnItemEntity>> call() {
    return repository.getAllItems();
  }
}

@lazySingleton
class GetReturnItemById {
  final ReturnsRepository repository;
  GetReturnItemById(this.repository);

  TaskEither<String, ReturnItemEntity?> call(int id) {
    return repository.getItemById(id);
  }
}

@lazySingleton
class GetReturnItemsByReturnId {
  final ReturnsRepository repository;
  GetReturnItemsByReturnId(this.repository);

  TaskEither<String, List<ReturnItemEntity>> call(int returnId) {
    return repository.getItemsByReturnId(returnId);
  }
}

@lazySingleton
class WatchReturnItems {
  final ReturnsRepository repository;
  WatchReturnItems(this.repository);

  Stream<Either<String, List<ReturnItemEntity>>> call(int returnId) {
    return repository.watchItemsByReturnId(returnId);
  }
}

@lazySingleton
class GetReturnItemsByProductId {
  final ReturnsRepository repository;
  GetReturnItemsByProductId(this.repository);

  TaskEither<String, List<ReturnItemEntity>> call(int productId) {
    return repository.getItemsByProductId(productId);
  }
}

@lazySingleton
class GetReturnItemsBySaleItemId {
  final ReturnsRepository repository;
  GetReturnItemsBySaleItemId(this.repository);

  TaskEither<String, List<ReturnItemEntity>> call(int saleItemId) {
    return repository.getItemsBySaleItemId(saleItemId);
  }
}

@lazySingleton
class GetPreviouslyReturnedQuantity {
  final ReturnsRepository repository;
  GetPreviouslyReturnedQuantity(this.repository);

  TaskEither<String, double> call({
    required int saleItemId,
    required int saleId,
  }) {
    return repository.getPreviouslyReturnedQuantity(
      saleItemId: saleItemId,
      saleId: saleId,
    );
  }
}

@lazySingleton
class GetAvailableReturnQuantity {
  final ReturnsRepository repository;
  GetAvailableReturnQuantity(this.repository);

  TaskEither<String, double> call({
    required int saleItemId,
    required int saleId,
    required double originalQuantity,
  }) {
    return repository.getAvailableQuantity(
      saleItemId: saleItemId,
      saleId: saleId,
      originalQuantity: originalQuantity,
    );
  }
}

@lazySingleton
class GetReturnItemsCount {
  final ReturnsRepository repository;
  GetReturnItemsCount(this.repository);

  TaskEither<String, int> call(int returnId) {
    return repository.getItemsCount(returnId);
  }
}

@lazySingleton
class GetReturnTotalQuantity {
  final ReturnsRepository repository;
  GetReturnTotalQuantity(this.repository);

  TaskEither<String, double> call(int returnId) {
    return repository.getTotalReturnedQuantity(returnId);
  }
}

@lazySingleton
class GetReturnTotalBaseQuantity {
  final ReturnsRepository repository;
  GetReturnTotalBaseQuantity(this.repository);

  TaskEither<String, double> call(int returnId) {
    return repository.getTotalBaseQuantity(returnId);
  }
}

@lazySingleton
class GetReturnItemsTotalAmount {
  final ReturnsRepository repository;
  GetReturnItemsTotalAmount(this.repository);

  TaskEither<String, double> call(int returnId) {
    return repository.getTotalAmount(returnId);
  }
}
