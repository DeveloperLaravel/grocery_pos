import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../app_database.dart';
import '../../../tables/master_data/parties/categories_table.dart';

part 'categories_dao.g.dart';

@DriftAccessor(tables: [Categories])
@lazySingleton
class CategoriesDao extends DatabaseAccessor<AppDatabase>
    with _$CategoriesDaoMixin {
  CategoriesDao(super.db);

  Future<CategoryDb?> getCategoryById(int id) {
    return (select(
      categories,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<List<CategoryDb>> getAllCategories() {
    return (select(
      categories,
    )..orderBy([(t) => OrderingTerm(expression: t.sortOrder)])).get();
  }

  Stream<List<CategoryDb>> watchAllCategories() {
    return (select(
      categories,
    )..orderBy([(t) => OrderingTerm(expression: t.sortOrder)])).watch();
  }

  Future<List<CategoryDb>> getRootCategories() {
    return (select(categories)
          ..where((t) => t.parentId.isNull())
          ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
        .get();
  }

  Future<List<CategoryDb>> getChildCategories(int parentId) {
    return (select(categories)
          ..where((t) => t.parentId.equals(parentId))
          ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
        .get();
  }

  Future<int> insertCategory(CategoriesCompanion entry) {
    return into(categories).insert(entry);
  }

  Future<bool> updateCategory(int id, CategoriesCompanion entry) async {
    final rows = await (update(categories)..where((t) => t.id.equals(id)))
        .write(entry.copyWith(updatedAt: Value(DateTime.now())));

    return rows > 0;
  }

  Future<int> deleteCategory(int id) => transaction(() async {
    const message = 'لا يمكن حذف عنصر مرتبط بمنتجات';
    final productsTable = attachedDatabase.products;
    if (await (select(productsTable)
              ..where((t) => t.categoryId.equals(id))
              ..limit(1))
            .getSingleOrNull() !=
        null) {
      throw StateError(message);
    }
    return (delete(categories)..where((t) => t.id.equals(id))).go();
  });
}
