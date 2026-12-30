import 'package:injectable/injectable.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/entities/counter_visual.dart';
import '../../domain/repositories/counter_catalog.dart';
import '../datasources/catalog_local_source.dart';

@LazySingleton(as: CounterCatalog)
class DriftCounterCatalog implements CounterCatalog {
  final CatalogLocalSource _source;
  DriftCounterCatalog(AppDatabase db) : _source = CatalogLocalSource(db);
  @override
  Future<CounterVisuals> fetch(Set<int> productIds) =>
      _source.fetch(productIds);
}
