import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/store.dart';
import '../../domain/entities/create_store_params.dart';
import '../../domain/entities/update_store_params.dart';
import '../../domain/repositories/stores_repository.dart';

import '../datasources/stores_local_datasource.dart';
import '../mappers/store_mapper.dart';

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
      return Left(_toUserException(e));
    }
  }

  Exception _toUserException(Object error) {
    if (error is StateError) {
      return Exception(error.message.toString());
    }
    if (error is ArgumentError) {
      return Exception(error.message.toString());
    }

    final text = error.toString().toLowerCase();
    if (text.contains('unique') || text.contains('constraint')) {
      return Exception('لا يمكن الحفظ: الاسم أو الكود مستخدم مسبقاً.');
    }
    if (text.contains('sqlite') || text.contains('drift')) {
      return Exception('حدث خطأ في قاعدة البيانات أثناء تنفيذ العملية.');
    }
    return Exception('تعذر تنفيذ العملية على المخزن.');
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
      if (model.name.length < 2) {
        throw ArgumentError('اسم المخزن يجب أن يحتوي على حرفين على الأقل.');
      }
      if (await _local.storeNameExists(model.name)) {
        throw StateError('اسم المخزن مستخدم مسبقاً.');
      }
      if (model.storeCode != null &&
          await _local.storeCodeExists(model.storeCode!)) {
        throw StateError('كود المخزن مستخدم مسبقاً.');
      }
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

      if (await _local.storeNameExists(model.name, excludedId: params.id)) {
        throw StateError('اسم المخزن مستخدم مسبقاً.');
      }
      if (model.storeCode != null &&
          await _local.storeCodeExists(
            model.storeCode!,
            excludedId: params.id,
          )) {
        throw StateError('كود المخزن مستخدم مسبقاً.');
      }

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
    return _local
        .watchAllStores()
        .map(
          (models) => models.map(StoreMapper.toEntity).toList(),
        )
        .handleError((Object error) {
      throw _toUserException(error);
    });
  }

  @override
  Stream<List<Store>> watchActiveStores() {
    return _local
        .watchActiveStores()
        .map(
          (models) => models.map(StoreMapper.toEntity).toList(),
        )
        .handleError((Object error) {
      throw _toUserException(error);
    });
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
