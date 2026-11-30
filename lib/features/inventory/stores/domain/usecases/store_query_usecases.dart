import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/store.dart';
import '../repositories/stores_repository.dart';

@lazySingleton
class StoreQueryUseCases {
  final StoresRepository _repository;

  StoreQueryUseCases(this._repository);

  Future<Either<Exception, List<Store>>> getAllStores() {
    return _repository.getAllStores();
  }

  Future<Either<Exception, List<Store>>> getActiveStores() {
    return _repository.getActiveStores();
  }

  Future<Either<Exception, Store?>> getStoreById(int id) {
    return _repository.getStoreById(id);
  }

  Future<Either<Exception, Store?>> getMainStore() {
    return _repository.getMainStore();
  }
}
