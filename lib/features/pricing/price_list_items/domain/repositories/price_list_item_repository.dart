
import 'package:fpdart/fpdart.dart';

import '../entities/price_list_item.dart';

abstract class PriceListItemRepository {
  Future<Either<String, List<PriceListItem>>> getAll();

  Stream<List<PriceListItem>> watchAll();

  Future<Either<String, List<PriceListItem>>> getByPriceList(
    int priceListId,
  );

  Stream<List<PriceListItem>> watchByPriceList(
    int priceListId,
  );

  Future<Either<String, List<PriceListItem>>> getByProduct(
    int productId,
  );

  Future<Either<String, PriceListItem?>> getById(int id);

  Future<Either<String, PriceListItem?>> getApplicablePrice({
    required int priceListId,
    required int productId,
    required double quantity,
    int? productUnitId,
  });

  Future<Either<String, bool>> exists({
    required int priceListId,
    required int productId,
    int? productUnitId,
  });

  Future<Either<String, int>> create(
    PriceListItem item,
  );

  Future<Either<String, bool>> update(
    int id,
    PriceListItem item,
  );

  Future<Either<String, bool>> setActive(
    int id,
    bool active,
  );

  Future<Either<String, bool>> delete(int id);

  Future<Either<String, int>> deleteByPriceList(
    int priceListId,
  );
}
