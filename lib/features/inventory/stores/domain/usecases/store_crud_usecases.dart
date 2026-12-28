import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/create_store_params.dart';
import '../entities/update_store_params.dart';
import '../repositories/stores_repository.dart';

@lazySingleton
class StoreCrudUseCases {
  final StoresRepository _repository;

  StoreCrudUseCases(this._repository);

  Future<Either<Exception, int>> createStore(CreateStoreParams params) {
    return _repository.createStore(params);
  }

  Future<Either<Exception, bool>> updateStore(UpdateStoreParams params) {
    return _repository.updateStore(params);
  }

  Future<Either<Exception, int>> activateStore(int id) {
    return _repository.activateStore(id);
  }

  Future<Either<Exception, int>> deactivateStore(int id) {
    return _repository.deactivateStore(id);
  }

  Future<Either<Exception, void>> setMainStore(int id) {
    return _repository.setMainStore(id);
  }
}
