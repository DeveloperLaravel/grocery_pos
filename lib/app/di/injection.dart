import '../../features/master_data/customers/data/repositories/drift_customer_profile.dart';
import '../../features/master_data/customers/domain/repositories/customer_profile_repository.dart';
import '../../features/master_data/customers/domain/usecases/save_profile.dart';
import '../../features/master_data/customers/presentation/customer/customer_editor_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

import 'injection.config.dart';
import '../../core/database/app_database.dart';
import '../../core/licensing/license_guard.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
Future<void> configureDependencies({AppDatabase? testDatabase}) async {
  await getIt.init();
  if (testDatabase != null) {
    await getIt.unregister<AppDatabase>();
    getIt.registerSingleton<AppDatabase>(testDatabase);
  }
  if (!getIt.isRegistered<CustomerProfileRepository>()) {
    getIt.registerLazySingleton<CustomerProfileRepository>(
      () => DriftCustomerProfile(getIt<AppDatabase>()),
    );
  }
  if (!getIt.isRegistered<SaveProfile>()) {
    getIt.registerFactory(() => SaveProfile(getIt<CustomerProfileRepository>()));
  }
  if (!getIt.isRegistered<CustomerEditorBloc>()) {
    getIt.registerFactory(() => CustomerEditorBloc(getIt<SaveProfile>()));
  }
  getIt<AppDatabase>().authorizeSale = () =>
      getIt<LicenseGuard>().canUseLicensedFeatures();
}

/// إعادة ضبط الاعتمادات عند الحاجة، مثل الاختبارات.
Future<void> resetDependencies() async {
  await getIt.reset();
}
