import 'package:fpdart/fpdart.dart';

import '../entities/store.dart';
import '../entities/create_store_params.dart';
import '../entities/update_store_params.dart';

abstract class StoresRepository {
  // =====================================================
  // 1. CRUD
  // =====================================================

  Future<Either<Exception, int>> createStore(
    CreateStoreParams params,
  );

  Future<Either<Exception, bool>> updateStore(
    UpdateStoreParams params,
  );

  // =====================================================
  // 2. Queries
  // =====================================================

  Future<Either<Exception, List<Store>>> getAllStores();

  Future<Either<Exception, List<Store>>> getActiveStores();

  Future<Either<Exception, Store?>> getStoreById(
    int id,
  );

  Future<Either<Exception, Store?>> getMainStore();

  // =====================================================
  // 3. Streams
  // =====================================================

  Stream<List<Store>> watchAllStores();

  Stream<List<Store>> watchActiveStores();

  // =====================================================
  // 4. Validation
  // =====================================================

  Future<Either<Exception, bool>> storeNameExists(
    String name, {
    int? excludedId,
  });

  Future<Either<Exception, bool>> storeCodeExists(
    String code, {
    int? excludedId,
  });

  // =====================================================
  // 5. Store Status
  // =====================================================

  Future<Either<Exception, int>> activateStore(
    int id,
  );

  Future<Either<Exception, int>> deactivateStore(
    int id,
  );

  // =====================================================
  // 6. Main Store
  // =====================================================

  Future<Either<Exception, void>> setMainStore(
    int id,
  );

  // =====================================================
  // 7. Statistics
  // =====================================================

  Future<Either<Exception, int>> countStores();

  Future<Either<Exception, int>> countActiveStores();
}
