import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/price_list.dart';
import '../../domain/repositories/price_list_repository.dart';
import '../datasources/price_lists_local_data_source.dart';
import '../mappers/price_list_mapper.dart';

@LazySingleton(as: PriceListRepository)
class PriceListRepositoryImpl implements PriceListRepository {
  final PriceListsLocalDataSource _local;

  PriceListRepositoryImpl(this._local);

  Future<Either<String, T>> _execute<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, List<PriceList>>> getAll() {
    return _execute(() async {
      final rows = await _local.getAll();
      return rows.map((e) => e.toModel().toEntity()).toList();
    });
  }

  @override
  Stream<List<PriceList>> watchAll() {
    return _local.watchAll().map(
          (rows) => rows.map((e) => e.toModel().toEntity()).toList(),
        );
  }

  @override
  Future<Either<String, List<PriceList>>> getActiveLists() {
    return _execute(() async {
      final rows = await _local.getActiveLists();
      return rows.map((e) => e.toModel().toEntity()).toList();
    });
  }

  @override
  Future<Either<String, PriceList?>> getById(int id) {
    return _execute(() async {
      final row = await _local.getById(id);
      return row?.toModel().toEntity();
    });
  }

  @override
  Future<Either<String, PriceList?>> getByCode(String code) {
    return _execute(() async {
      final row = await _local.getByCode(code);
      return row?.toModel().toEntity();
    });
  }

  @override
  Future<Either<String, PriceList?>> getDefault() {
    return _execute(() async {
      final row = await _local.getDefault();
      return row?.toModel().toEntity();
    });
  }

  @override
  Future<Either<String, List<PriceList>>> getByCustomer(
    int customerId,
  ) {
    return _execute(() async {
      final rows = await _local.getByCustomer(customerId);
      return rows.map((e) => e.toModel().toEntity()).toList();
    });
  }

  @override
  Future<Either<String, List<PriceList>>> search(String query) {
    return _execute(() async {
      final rows = await _local.search(query);
      return rows.map((e) => e.toModel().toEntity()).toList();
    });
  }

  @override
  Future<Either<String, int>> create(PriceList priceList) {
    return _execute(
      () => _local.insert(priceList.toCompanion()),
    );
  }

  @override
  Future<Either<String, bool>> update(
    int id,
    PriceList priceList,
  ) {
    return _execute(
      () => _local.update(id, priceList.toCompanion()),
    );
  }

  @override
  Future<Either<String, bool>> setDefault(int id) {
    return _execute(() => _local.setDefault(id));
  }

  @override
  Future<Either<String, bool>> setActive(
    int id,
    bool active,
  ) {
    return _execute(() => _local.setActive(id, active));
  }

  @override
  Future<Either<String, bool>> delete(int id) {
    return _execute(() async {
      return await _local.delete(id) > 0;
    });
  }
}
