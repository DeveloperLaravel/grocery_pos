

import '../../../../../core/database/app_database.dart';

abstract class PriceListsLocalDataSource {
  Future<List<PriceListDb>> getAll();

  Stream<List<PriceListDb>> watchAll();

  Future<List<PriceListDb>> getActiveLists();

  Future<PriceListDb?> getById(int id);

  Future<PriceListDb?> getByCode(String code);

  Future<PriceListDb?> getDefault();

  Future<List<PriceListDb>> getByCustomer(int customerId);

  Future<List<PriceListDb>> search(String query);

  Future<int> insert(PriceListsCompanion entry);

  Future<bool> update(
    int id,
    PriceListsCompanion entry,
  );

  Future<bool> setDefault(int id);

  Future<bool> setActive(int id, bool active);

  Future<int> delete(int id);
}
