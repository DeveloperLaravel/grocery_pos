import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/database/app_database.dart';
import '../../core/database/daos/inventory/stock_movements_dao.dart';

@module
abstract class AppModule {
  // ============================================
  // Local Database - Drift
  // ============================================

  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();

  @lazySingleton
  StockMovementsDao stockMovementsDao(AppDatabase database) =>
      database.stockMovementsDao;

  // ============================================
  // Local Preferences
  // ============================================

  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}
