import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/price_list_item.dart';
import '../../domain/repositories/price_list_item_repository.dart';
import '../datasources/price_list_items_local_data_source.dart';
import '../mappers/price_list_item_mapper.dart';

@LazySingleton(as: PriceListItemRepository)
class PriceListItemRepositoryImpl implements PriceListItemRepository {
  final PriceListItemsLocalDataSource _local;

  PriceListItemRepositoryImpl(this._local);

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
  Future<Either<String, List<PriceListItem>>> getAll() {
    return _execute(() async {
      final rows = await _local.getAll();
      return rows.map((e) => e.toModel().toEntity()).toList();
    });
  }

  @override
  Stream<List<PriceListItem>> watchAll() {
    return _local.watchAll().map(
          (rows) => rows.map((e) => e.toModel().toEntity()).toList(),
        );
  }

  @override
  Future<Either<String, List<PriceListItem>>> getByPriceList(
    int priceListId,
  ) {
    return _execute(() async {
      final rows = await _local.getByPriceList(priceListId);
      return rows.map((e) => e.toModel().toEntity()).toList();
    });
  }

  @override
  Stream<List<PriceListItem>> watchByPriceList(int priceListId) {
    return _local.watchByPriceList(priceListId).map(
          (rows) => rows.map((e) => e.toModel().toEntity()).toList(),
        );
  }

  @override
  Future<Either<String, List<PriceListItem>>> getByProduct(
    int productId,
  ) {
    return _execute(() async {
      final rows = await _local.getByProduct(productId);
      return rows.map((e) => e.toModel().toEntity()).toList();
    });
  }

  @override
  Future<Either<String, PriceListItem?>> getById(int id) {
    return _execute(() async {
      final row = await _local.getById(id);
      return row?.toModel().toEntity();
    });
  }

  @override
  Future<Either<String, PriceListItem?>> getApplicablePrice({
    required int priceListId,
    required int productId,
    required double quantity,
    int? productUnitId,
  }) {
    return _execute(() async {
      final row = await _local.getApplicablePrice(
        priceListId: priceListId,
        productId: productId,
        quantity: quantity,
        productUnitId: productUnitId,
      );

      return row?.toModel().toEntity();
    });
  }

  @override
  Future<Either<String, bool>> exists({
    required int priceListId,
    required int productId,
    int? productUnitId,
  }) {
    return _execute(
      () => _local.exists(
        priceListId: priceListId,
        productId: productId,
        productUnitId: productUnitId,
      ),
    );
  }

  @override
  Future<Either<String, int>> create(PriceListItem item) {
    return _execute(
      () => _local.insert(item.toCompanion()),
    );
  }

  @override
  Future<Either<String, bool>> update(
    int id,
    PriceListItem item,
  ) {
    return _execute(
      () => _local.update(id, item.toCompanion()),
    );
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

  @override
  Future<Either<String, int>> deleteByPriceList(
    int priceListId,
  ) {
    return _execute(
      () => _local.deleteByPriceList(priceListId),
    );
  }
}
