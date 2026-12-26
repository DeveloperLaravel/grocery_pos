import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../app_database.dart';
import '../../../tables/master_data/products/products_table.dart';
import '../../../tables/master_data/products/product_images_table.dart';

part 'product_images_dao.g.dart';

@DriftAccessor(tables: [Products, ProductImages])
@lazySingleton
class ProductImagesDao extends DatabaseAccessor<AppDatabase>
    with _$ProductImagesDaoMixin {
  ProductImagesDao(super.db);

  Future<List<ProductImageDb>> getProductImages(int productId) {
    return (select(productImages)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
        .get();
  }

  Future<String?> getPrimaryImagePath(int productId) async {
    final image =
        await (select(productImages)
              ..where((table) => table.productId.equals(productId))
              ..orderBy([
                (table) => OrderingTerm.desc(table.isPrimary),
                (table) => OrderingTerm(expression: table.sortOrder),
              ])
              ..limit(1))
            .getSingleOrNull();

    return image?.imagePath;
  }

  Stream<List<ProductImageDb>> watchProductImages(int productId) {
    return (select(productImages)
          ..where((t) => t.productId.equals(productId))
          ..orderBy([(t) => OrderingTerm(expression: t.sortOrder)]))
        .watch();
  }

  Future<int> insertProductImage(ProductImagesCompanion entry) async {
    final product = await (select(
      products,
    )..where((t) => t.id.equals(entry.productId.value))).getSingleOrNull();

    if (product == null) {
      throw StateError('Product does not exist.');
    }

    if (entry.isPrimary.present && entry.isPrimary.value) {
      return transaction(() async {
        await (update(
          productImages,
        )..where((t) => t.productId.equals(entry.productId.value))).write(
          ProductImagesCompanion(
            isPrimary: const Value(false),
            updatedAt: Value(DateTime.now()),
          ),
        );

        return into(productImages).insert(entry);
      });
    }

    return into(productImages).insert(entry);
  }

  Future<void> setPrimaryImage({required int productId, required int imageId}) {
    return transaction(() async {
      final image =
          await (select(productImages)..where(
                (t) => t.id.equals(imageId) & t.productId.equals(productId),
              ))
              .getSingleOrNull();

      if (image == null) {
        throw StateError('Image does not belong to this product.');
      }

      await (update(
        productImages,
      )..where((t) => t.productId.equals(productId))).write(
        ProductImagesCompanion(
          isPrimary: const Value(false),
          updatedAt: Value(DateTime.now()),
        ),
      );

      await (update(productImages)..where((t) => t.id.equals(imageId))).write(
        ProductImagesCompanion(
          isPrimary: const Value(true),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<bool> updateProductImage(int id, ProductImagesCompanion entry) =>
      transaction(() async {
        final current = await (select(
          productImages,
        )..where((t) => t.id.equals(id))).getSingleOrNull();
        if (current == null) return false;
        final rows = await getProductImages(current.productId);
        rows.removeWhere((e) => e.id == id);
        final order = entry.sortOrder.present
            ? entry.sortOrder.value
            : current.sortOrder;
        rows.insert(order.clamp(0, rows.length), current);
        for (final (index, row) in rows.indexed) {
          if (row.id != id && row.sortOrder == index) continue;
          final data = row.id == id
              ? entry.copyWith(
                  productId: Value(current.productId),
                  isPrimary: Value(current.isPrimary),
                )
              : const ProductImagesCompanion();
          await (update(
            productImages,
          )..where((t) => t.id.equals(row.id))).write(
            data.copyWith(
              sortOrder: Value(index),
              updatedAt: Value(DateTime.now()),
            ),
          );
        }
        return true;
      });
  Future<int> deleteProductImage(int id) => transaction(() async {
    final image = await (select(
      productImages,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (image == null) return 0;
    final count = await (delete(
      productImages,
    )..where((t) => t.id.equals(id))).go();
    final remaining = await getProductImages(image.productId);
    if (remaining.isNotEmpty && image.isPrimary) {
      await setPrimaryImage(
        productId: image.productId,
        imageId: remaining.first.id,
      );
    }
    return count;
  });
}
