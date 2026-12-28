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
  getIt<AppDatabase>().authorizeSale = () =>
      getIt<LicenseGuard>().canUseLicensedFeatures();
}

/// إعادة ضبط الاعتمادات عند الحاجة، مثل الاختبارات.
Future<void> resetDependencies() async {
  await getIt.reset();
}
