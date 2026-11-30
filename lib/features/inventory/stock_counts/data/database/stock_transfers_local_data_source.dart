
import '../models/stock_count_item_model.dart';

abstract class StoresLocalDataSource {
  Future<int> createStore(StoreModel model);

  Future<bool> updateStore(StoreModel model);

  Future<List<StoreModel>> getAllStores();

  Future<List<StoreModel>> getActiveStores();

  Future<StoreModel?> getStoreById(int id);

  Future<StoreModel?> getMainStore();

  Stream<List<StoreModel>> watchAllStores();

  Stream<List<StoreModel>> watchActiveStores();

  Future<bool> storeNameExists(
    String name, {
    int? excludedId,
  });

  Future<bool> storeCodeExists(
    String code, {
    int? excludedId,
  });

  Future<int> activateStore(int id);

  Future<int> deactivateStore(int id);

  Future<void> setMainStore(int id);

  Future<int> countStores();

  Future<int> countActiveStores();
}
