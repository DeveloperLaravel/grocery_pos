import '../entities/counter_visual.dart';

abstract interface class CounterCatalog {
  Future<CounterVisuals> fetch(Set<int> productIds);
}
