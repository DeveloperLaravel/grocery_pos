import 'package:injectable/injectable.dart';

import '../entities/store.dart';
import '../repositories/stores_repository.dart';

@lazySingleton
class StoreWatchUseCases {
  final StoresRepository _repository;

  StoreWatchUseCases(this._repository);

  Stream<List<Store>> watchAll() => _repository.watchAllStores();

  Stream<List<Store>> watchActive() => _repository.watchActiveStores();
}
