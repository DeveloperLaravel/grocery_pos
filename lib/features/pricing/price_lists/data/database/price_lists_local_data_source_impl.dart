
import 'package:injectable/injectable.dart';

import '../../../../../core/database/daos/pricing/price_lists_dao.dart';
import '../../../../../core/database/app_database.dart';
import 'price_lists_local_data_source.dart';

@LazySingleton(as: PriceListsLocalDataSource)
class PriceListsLocalDataSourceImpl
    implements PriceListsLocalDataSource {
  final PriceListsDao _dao;

  PriceListsLocalDataSourceImpl(this._dao);

  @override
  Future<List<PriceListDb>> getAll() => _dao.getAll();

  @override
  Stream<List<PriceListDb>> watchAll() => _dao.watchAll();

  @override
  Future<List<PriceListDb>> getActiveLists() =>
      _dao.getActiveLists();

  @override
  Future<PriceListDb?> getById(int id) => _dao.getById(id);

  @override
  Future<PriceListDb?> getByCode(String code) =>
      _dao.getByCode(code);

  @override
  Future<PriceListDb?> getDefault() => _dao.getDefault();

  @override
  Future<List<PriceListDb>> getByCustomer(int customerId) =>
      _dao.getByCustomer(customerId);

  @override
  Future<List<PriceListDb>> search(String query) =>
      _dao.search(query);

  @override
  Future<int> insert(PriceListsCompanion entry) =>
      _dao.insertPriceList(entry);

  @override
  Future<bool> update(
    int id,
    PriceListsCompanion entry,
  ) =>
      _dao.updatePriceList(id, entry);

  @override
  Future<bool> setDefault(int id) => _dao.setDefault(id);

  @override
  Future<bool> setActive(int id, bool active) =>
      _dao.setActive(id, active);

  @override
  Future<int> delete(int id) => _dao.deletePriceList(id);
}
