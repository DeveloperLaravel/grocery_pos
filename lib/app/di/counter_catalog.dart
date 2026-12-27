import '../../core/database/app_database.dart';
import '../../features/sales/data/repositories/drift_counter_catalog.dart';
import '../../features/sales/domain/usecases/load_counter_catalog.dart';
import '../../features/sales/presentation/bloc/counter_catalog_cubit.dart';
import 'injection.dart';

CounterCatalogCubit createCounterCatalog() => CounterCatalogCubit(
  LoadCounterCatalog(DriftCounterCatalog(getIt<AppDatabase>())),
);
