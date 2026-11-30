
import 'package:injectable/injectable.dart';


import '../../../../../core/database/daos/inventory/stores_dao.dart';
import '../mappers/stock_transfer_mapper.dart';
import '../models/stock_transfer_model.dart';
import 'stock_transfers_local_data_source.dart';

@LazySingleton(as: StoresLocalDataSource)
class StoresLocalDataSourceImpl
    implements StoresLocalDataSource {
  final StoresDao _dao;

  StoresLocalDataSourceImpl(this._dao);

  @override
  Future<int> createStore(StoreModel model) {
    return _dao.insertStore(
      StoreMapper.toCompanion(model),
    );
  }

  @override
  Future<bool> updateStore(StoreModel model) {
    return _dao.updateStore(
      StoreMapper.toDb(model),
    );
  }

  @override
  Future<List<StoreModel>> getAllStores() async {
    final result = await _dao.getAllStores();

    return result.map(StoreMapper.fromDb).toList();
  }

  @override
  Future<List<StoreModel>> getActiveStores() async {
    final result = await _dao.getActiveStores();

    return result.map(StoreMapper.fromDb).toList();
  }

  @override
  Future<StoreModel?> getStoreById(int id) async {
    final result = await _dao.getStoreById(id);

    return result == null
        ? null
        : StoreMapper.fromDb(result);
  }

  @override
  Future<StoreModel?> getMainStore() async {
    final result = await _dao.getMainStore();

    return result == null
        ? null
        : StoreMapper.fromDb(result);
  }

  @override
  Stream<List<StoreModel>> watchAllStores() {
    return _dao.watchAllStores().map(
      (stores) => stores.map(StoreMapper.fromDb).toList(),
    );
  }

  @override
  Stream<List<StoreModel>> watchActiveStores() {
    return _dao.watchActiveStores().map(
      (stores) => stores.map(StoreMapper.fromDb).toList(),
    );
  }

  @override
  Future<bool> storeNameExists(
    String name, {
    int? excludedId,
  }) {
    return _dao.storeNameExists(
      name,
      excludedId: excludedId,
    );
  }

  @override
  Future<bool> storeCodeExists(
    String code, {
    int? excludedId,
  }) {
    return _dao.storeCodeExists(
      code,
      excludedId: excludedId,
    );
  }

  @override
  Future<int> activateStore(int id) {
    return _dao.activateStore(id);
  }

  @override
  Future<int> deactivateStore(int id) {
    return _dao.deactivateStore(id);
  }

  @override
  Future<void> setMainStore(int id) {
    return _dao.setMainStore(id);
  }

  @override
  Future<int> countStores() {
    return _dao.countStores();
  }

  @override
  Future<int> countActiveStores() {
    return _dao.countActiveStores();
  }
}
