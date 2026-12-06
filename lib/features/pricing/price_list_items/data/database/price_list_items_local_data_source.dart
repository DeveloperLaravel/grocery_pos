
import '../../../../../core/database/app_database.dart';

abstract class PriceListItemsLocalDataSource {
  Future<List<PriceListItemDb>> getAll();

  Stream<List<PriceListItemDb>> watchAll();

  Future<List<PriceListItemDb>> getByPriceList(int priceListId);

  Stream<List<PriceListItemDb>> watchByPriceList(int priceListId);

  Future<List<PriceListItemDb>> getByProduct(int productId);

  Future<PriceListItemDb?> getById(int id);

  Future<PriceListItemDb?> getApplicablePrice({
    required int priceListId,
    required int productId,
    required double quantity,
    int? productUnitId,
  });

  Future<bool> exists({
    required int priceListId,
    required int productId,
    int? productUnitId,
  });

  Future<int> insert(PriceListItemsCompanion entry);

  Future<bool> update(int id, PriceListItemsCompanion entry);

  Future<bool> setActive(int id, bool active);

  Future<int> delete(int id);

  Future<int> deleteByPriceList(int priceListId);
}
