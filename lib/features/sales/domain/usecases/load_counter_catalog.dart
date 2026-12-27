import 'package:injectable/injectable.dart';
import '../entities/counter_visual.dart';
import '../repositories/counter_catalog.dart';

@lazySingleton
class LoadCounterCatalog {
  final CounterCatalog catalog;
  const LoadCounterCatalog(this.catalog);

  Future<CounterVisuals> call(Iterable<int> ids) =>
      catalog.fetch(ids.toSet());
}
