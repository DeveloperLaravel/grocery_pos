import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../app_database.dart';
import '../../../tables/master_data/parties/brands_table.dart';

part 'brands_dao.g.dart';

@DriftAccessor(tables: [Brands])
@lazySingleton
class BrandsDao extends DatabaseAccessor<AppDatabase> with _$BrandsDaoMixin {
  BrandsDao(super.db);

  Future<BrandDb?> getBrandById(int id) {
    return (select(brands)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<BrandDb>> getAllBrands() {
    return (select(
      brands,
    )..orderBy([(t) => OrderingTerm(expression: t.name)])).get();
  }

  Stream<List<BrandDb>> watchAllBrands() {
    return (select(
      brands,
    )..orderBy([(t) => OrderingTerm(expression: t.name)])).watch();
  }

  Future<int> insertBrand(BrandsCompanion entry) {
    return into(brands).insert(entry);
  }

  Future<bool> updateBrand(int id, BrandsCompanion entry) async {
    final rows = await (update(brands)..where((t) => t.id.equals(id))).write(
      entry.copyWith(updatedAt: Value(DateTime.now())),
    );

    return rows > 0;
  }

  Future<int> deleteBrand(int id) => transaction(() async {
    const message = 'لا يمكن حذف عنصر مرتبط بمنتجات';
    final productsTable = attachedDatabase.products;
    if (await (select(productsTable)
              ..where((t) => t.brandId.equals(id))
              ..limit(1))
            .getSingleOrNull() !=
        null) {
      throw StateError(message);
    }
    return (delete(brands)..where((t) => t.id.equals(id))).go();
  });
}
