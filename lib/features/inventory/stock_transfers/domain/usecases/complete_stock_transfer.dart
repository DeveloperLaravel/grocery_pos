import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_transfer_repository.dart';

@lazySingleton
class StoreStatisticsUseCases {
  final StoresRepository _repository;

  StoreStatisticsUseCases(this._repository);

  Future<Either<Exception, bool>> checkStoreNameExists(
    String name, {
    int? excludedId,
  }) {
    return _repository.storeNameExists(
      name,
      excludedId: excludedId,
    );
  }

  Future<Either<Exception, bool>> checkStoreCodeExists(
    String code, {
    int? excludedId,
  }) {
    return _repository.storeCodeExists(
      code,
      excludedId: excludedId,
    );
  }

  Future<Either<Exception, int>> countStores() {
    return _repository.countStores();
  }

  Future<Either<Exception, int>> countActiveStores() {
    return _repository.countActiveStores();
  }
}
