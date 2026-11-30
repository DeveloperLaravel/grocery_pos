
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/stock_transfer.dart';
import '../../domain/params/create_store_params.dart';
import '../../domain/params/update_store_params.dart';
import '../../domain/repositories/stock_transfer_repository.dart';

import '../database/stock_transfers_local_data_source.dart';
import '../mappers/stock_transfer_mapper.dart';

@LazySingleton(as: StoresRepository)
class StoresRepositoryImpl implements StoresRepository {
  final StoresLocalDataSource _local;

  StoresRepositoryImpl(this._local);

  // =====================================================
  // Error Handler
  // =====================================================

  Future<Either<Exception, T>> _handle<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(
        e is Exception ? e : Exception(e.toString()),
      );
    }
  }

  // =====================================================
  // CRUD
  // =====================================================

  @override
  Future<Either<Exception, int>> createStore(
    CreateStoreParams params,
  ) {
    return _handle(() async {
      final model = StoreMapper.fromCreateParams(params);
      return _local.createStore(model);
    });
  }

  @override
  Future<Either<Exception, bool>> updateStore(
    UpdateStoreParams params,
  ) {
    return _handle(() async {
      if (params.id <= 0) {
        throw ArgumentError('رقم المخزن غير صالح.');
      }

      final existing = await _local.getStoreById(params.id);

      if (existing == null) {
        throw StateError('المخزن غير موجود.');
      }

      final model = StoreMapper.fromUpdateParams(
        params,
        createdAt: existing.createdAt,
      );

      return _local.updateStore(model);
    });
  }

  // =====================================================
  // Queries
  // =====================================================

  @override
  Future<Either<Exception, List<Store>>> getAllStores() {
    return _handle(() async {
      final models = await _local.getAllStores();

      return models.map(StoreMapper.toEntity).toList();
    });
  }

  @override
  Future<Either<Exception, List<Store>>> getActiveStores() {
    return _handle(() async {
      final models = await _local.getActiveStores();

      return models.map(StoreMapper.toEntity).toList();
    });
  }

  @override
  Future<Either<Exception, Store?>> getStoreById(int id) {
    return _handle(() async {
      if (id <= 0) {
        throw ArgumentError('رقم المخزن غير صالح.');
      }

      final model = await _local.getStoreById(id);

      return model == null ? null : StoreMapper.toEntity(model);
    });
  }

  @override
  Future<Either<Exception, Store?>> getMainStore() {
    return _handle(() async {
      final model = await _local.getMainStore();

      return model == null ? null : StoreMapper.toEntity(model);
    });
  }

  // =====================================================
  // Streams
  // =====================================================

  @override
  Stream<List<Store>> watchAllStores() {
    return _local.watchAllStores().map(
      (models) => models.map(StoreMapper.toEntity).toList(),
    );
  }

  @override
  Stream<List<Store>> watchActiveStores() {
    return _local.watchActiveStores().map(
      (models) => models.map(StoreMapper.toEntity).toList(),
    );
  }

  // =====================================================
  // Validation
  // =====================================================

  @override
  Future<Either<Exception, bool>> storeNameExists(
    String name, {
    int? excludedId,
  }) {
    return _handle(
      () => _local.storeNameExists(
        name,
        excludedId: excludedId,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> storeCodeExists(
    String code, {
    int? excludedId,
  }) {
    return _handle(
      () => _local.storeCodeExists(
        code,
        excludedId: excludedId,
      ),
    );
  }

  // =====================================================
  // Status
  // =====================================================

  @override
  Future<Either<Exception, int>> activateStore(int id) {
    return _handle(() => _local.activateStore(id));
  }

  @override
  Future<Either<Exception, int>> deactivateStore(int id) {
    return _handle(() => _local.deactivateStore(id));
  }

  // =====================================================
  // Main Store
  // =====================================================

  @override
  Future<Either<Exception, void>> setMainStore(int id) {
    return _handle(() async {
      await _local.setMainStore(id);
    });
  }

  // =====================================================
  // Statistics
  // =====================================================

  @override
  Future<Either<Exception, int>> countStores() {
    return _handle(() => _local.countStores());
  }

  @override
  Future<Either<Exception, int>> countActiveStores() {
    return _handle(() => _local.countActiveStores());
  }
}
