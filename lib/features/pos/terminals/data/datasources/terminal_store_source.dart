import 'package:injectable/injectable.dart';
import 'package:grocery_pos/core/database/daos/inventory/stores_dao.dart';
import 'package:grocery_pos/core/database/app_database.dart';

@lazySingleton
class TerminalStoreSource {
  final StoresDao dao;
  TerminalStoreSource(this.dao);
  Future<List<StoreDb>> active() => dao.getActiveStores();
}
