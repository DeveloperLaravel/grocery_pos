import 'package:injectable/injectable.dart';
import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/entities/counter_visual.dart';
import '../../domain/repositories/counter_catalog.dart';

@LazySingleton(as: CounterCatalog)
class DriftCounterCatalog implements CounterCatalog {
  final AppDatabase db;
  const DriftCounterCatalog(this.db);

  @override
  Future<CounterVisuals> fetch(Set<int> productIds) async {
    if (productIds.isEmpty) return {};
    final categories = {
      for (final row in await db.select(db.categories).get())
        if (row.isActive) row.id: row.name,
    };
    final result = <int, CounterVisual>{};
    final ids = productIds.toList();
    final pictures = db.productImages;
    final products = db.products;
    for (var start = 0; start < ids.length; start += 400) {
      final chunk = ids.skip(start).take(400).toList();
      final query = db.selectOnly(products)
        ..addColumns([products.id, products.categoryId])
        ..where(products.id.isIn(chunk));
      final images = db.select(pictures)
        ..where((i) => i.productId.isIn(chunk))
        ..orderBy([
          (i) => OrderingTerm.desc(i.isPrimary),
          (i) => OrderingTerm.asc(i.sortOrder),
          (i) => OrderingTerm.asc(i.id),
        ]);
      final paths = <int, String>{};
      for (final image in await images.get()) {
        if (image.imagePath.trim().isNotEmpty) {
          paths.putIfAbsent(image.productId, () => image.imagePath.trim());
        }
      }
      for (final row in await query.get()) {
        final id = row.read(products.id)!;
        result[id] = (
          category: categories[row.read(products.categoryId)],
          image: paths[id],
        );
      }
    }
    return Map.unmodifiable(result);
  }
}
