import 'package:grocery_pos/features/master_data/barcodes/domain/repositories/product_barcode_repository.dart';
import 'package:grocery_pos/features/master_data/products/product_units/domain/repositories/product_unit_repository.dart';
import 'package:grocery_pos/features/master_data/suppliers/domain/repositories/supplier_repository.dart';
import 'package:grocery_pos/features/finance/expenses/presentation/bloc/expenses_bloc.dart';
import 'package:grocery_pos/features/master_data/suppliers/presentation/bloc/supplier_bloc.dart';
import 'package:grocery_pos/features/finance/expenses/domain/repositories/expense_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:grocery_pos/core/licensing/license_guard.dart';
import 'package:grocery_pos/features/licensing/presentation/bloc/license_bloc.dart';
import 'package:grocery_pos/features/sales/presentation/bloc/sales_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'all dependencies resolve and an empty database denies access',
    () async {
      SharedPreferences.setMockInitialValues({});
      addTearDown(resetDependencies);
      final database = AppDatabase.forTesting(NativeDatabase.memory());
      await configureDependencies(testDatabase: database);
      addTearDown(database.close);
      final instances = getIt.findAll<Object>(
        instantiateLazySingletons: true,
        callFactories: true,
      );
      for (final bloc in instances.whereType<BlocBase<dynamic>>()) {
        addTearDown(bloc.close);
      }
      expect(instances.whereType<SupplierRepository>(), hasLength(1));
      expect(instances.whereType<ProductBarcodeRepository>(), hasLength(1));
      expect(instances.whereType<ProductUnitRepository>(), hasLength(1));
      expect(instances.whereType<ExpensesBloc>(), isNotEmpty);
      expect(instances.whereType<SupplierBloc>(), isNotEmpty);
      expect(instances.whereType<LicenseBloc>(), isNotEmpty);
      expect(instances.whereType<SalesBloc>(), isNotEmpty);
      expect(
        (await getIt<ExpenseRepository>().getAllExpenses()).getOrElse(
          (error) => fail(error),
        ),
        isEmpty,
      );
      expect(await getIt<LicenseGuard>().canUseLicensedFeatures(), isFalse);
      expect(await database.authorizeSale(), isFalse);
    },
  );
}
