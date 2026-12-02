import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/database/app_database.dart';
import '../../core/database/daos/inventory/stock_movements_dao.dart';
import '../../core/database/daos/pos/cash_registers_dao.dart';
import '../../core/database/daos/pos/cashier_shifts_dao.dart';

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

  @lazySingleton
  CashRegistersDao cashRegistersDao(AppDatabase database) =>
      database.cashRegistersDao;

  @lazySingleton
  CashierShiftsDao cashierShiftsDao(AppDatabase database) =>
      database.cashierShiftsDao;

  // ============================================
  // Local Preferences
  // ============================================

  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}
