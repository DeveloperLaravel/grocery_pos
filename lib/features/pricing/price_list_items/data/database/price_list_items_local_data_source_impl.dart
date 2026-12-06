
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/pricing/price_list_items_dao.dart';
import 'price_list_items_local_data_source.dart';

@LazySingleton(as: PriceListItemsLocalDataSource)
class PriceListItemsLocalDataSourceImpl
    implements PriceListItemsLocalDataSource {
  final PriceListItemsDao _dao;

  PriceListItemsLocalDataSourceImpl(this._dao);

  @override
  Future<List<PriceListItemDb>> getAll() => _dao.getAll();

  @override
  Stream<List<PriceListItemDb>> watchAll() => _dao.watchAll();

  @override
  Future<List<PriceListItemDb>> getByPriceList(int id) =>
      _dao.getByPriceList(id);

  @override
  Stream<List<PriceListItemDb>> watchByPriceList(int id) =>
      _dao.watchByPriceList(id);

  @override
  Future<List<PriceListItemDb>> getByProduct(int id) =>
      _dao.getByProduct(id);

  @override
  Future<PriceListItemDb?> getById(int id) => _dao.getById(id);

  @override
  Future<PriceListItemDb?> getApplicablePrice({
    required int priceListId,
    required int productId,
    required double quantity,
    int? productUnitId,
  }) =>
      _dao.getApplicablePrice(
        priceListId: priceListId,
        productId: productId,
        quantity: quantity,
        productUnitId: productUnitId,
      );

  @override
  Future<bool> exists({
    required int priceListId,
    required int productId,
    int? productUnitId,
  }) =>
      _dao.exists(
        priceListId: priceListId,
        productId: productId,
        productUnitId: productUnitId,
      );

  @override
  Future<int> insert(PriceListItemsCompanion entry) =>
      _dao.insertPrice(entry);

  @override
  Future<bool> update(int id, PriceListItemsCompanion entry) =>
      _dao.updatePrice(id, entry);

  @override
  Future<bool> setActive(int id, bool active) =>
      _dao.setActive(id, active);

  @override
  Future<int> delete(int id) => _dao.deletePrice(id);

  @override
  Future<int> deleteByPriceList(int id) =>
      _dao.deleteByPriceList(id);
}
