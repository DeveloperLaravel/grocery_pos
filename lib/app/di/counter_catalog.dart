import '../../features/sales/presentation/bloc/counter_catalog_cubit.dart';
import 'injection.dart';

// Compatibility for checkout screens that still use the original factory.
CounterCatalogCubit createCounterCatalog() => getIt<CounterCatalogCubit>();
