import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../app_database.dart';
import '../../../tables/master_data/products/products_table.dart';
import '../../../tables/master_data/products/product_units_table.dart';
import '../../../tables/master_data/products/product_barcodes_table.dart';

part 'product_barcodes_dao.g.dart';

@DriftAccessor(tables: [Products, ProductUnits, ProductBarcodes])
@lazySingleton
class ProductBarcodesDao extends DatabaseAccessor<AppDatabase>
    with _$ProductBarcodesDaoMixin {
  ProductBarcodesDao(super.db);

  Future<List<ProductBarcodeDb>> getProductBarcodes(
    int productId,
  ) {
    return (select(productBarcodes)
          ..where((t) => t.productId.equals(productId)))
        .get();
  }

  Stream<List<ProductBarcodeDb>> watchProductBarcodes(
    int productId,
  ) {
    return (select(productBarcodes)
          ..where((t) => t.productId.equals(productId)))
        .watch();
  }

  Future<ProductBarcodeDb?> getBarcode(String barcode) {
    return (select(productBarcodes)..where((t) => t.barcode.equals(barcode)))
        .getSingleOrNull();
  }

  Future<ProductDb?> getProductByBarcode(String barcode) async {
    final barcodeRecord = await getBarcode(barcode);

    if (barcodeRecord == null || !barcodeRecord.isActive) {
      return null;
    }

    return (select(products)
          ..where((t) => t.id.equals(barcodeRecord.productId)))
        .getSingleOrNull();
  }

  Future<int> insertProductBarcode(
    ProductBarcodesCompanion entry,
  ) async {
    // Validate product.
    final product = await (select(products)
          ..where((t) => t.id.equals(entry.productId.value)))
        .getSingleOrNull();

    if (product == null) {
      throw StateError('Product does not exist.');
    }

    // Validate unit-product relationship.
    if (entry.productUnitId.present && entry.productUnitId.value != null) {
      final unit = await (select(productUnits)
            ..where((t) => t.id.equals(entry.productUnitId.value!)))
          .getSingleOrNull();

      if (unit == null || unit.productId != entry.productId.value) {
        throw StateError(
          'Barcode unit does not belong to this product.',
        );
      }
    }

    return into(productBarcodes).insert(entry);
  }

  Future<bool> updateProductBarcode(
    int id,
    ProductBarcodesCompanion entry,
  ) async {
    final current = await (select(productBarcodes)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();

    if (current == null) {
      return false;
    }

    if (entry.productId.present && entry.productId.value != current.productId) {
      throw StateError(
        'Moving a barcode to another product is not allowed.',
      );
    }

    if (entry.productUnitId.present && entry.productUnitId.value != null) {
      final unit = await (select(productUnits)
            ..where((t) => t.id.equals(entry.productUnitId.value!)))
          .getSingleOrNull();

      final targetProductId =
          entry.productId.present ? entry.productId.value : current.productId;

      if (unit == null || unit.productId != targetProductId) {
        throw StateError(
          'Barcode unit does not belong to this product.',
        );
      }
    }

    final rows =
        await (update(productBarcodes)..where((t) => t.id.equals(id))).write(
      entry.copyWith(
        updatedAt: Value(DateTime.now()),
      ),
    );

    return rows > 0;
  }

  Future<void> setDefaultBarcode({
    required int productId,
    required int barcodeId,
  }) {
    return transaction(() async {
      final barcode = await (select(productBarcodes)
            ..where(
                (t) => t.id.equals(barcodeId) & t.productId.equals(productId)))
          .getSingleOrNull();

      if (barcode == null) {
        throw StateError('Barcode does not belong to this product.');
      }

      await (update(productBarcodes)
            ..where((t) => t.productId.equals(productId)))
          .write(
        ProductBarcodesCompanion(
          isDefault: const Value(false),
          updatedAt: Value(DateTime.now()),
        ),
      );

      await (update(productBarcodes)..where((t) => t.id.equals(barcodeId)))
          .write(
        ProductBarcodesCompanion(
          isDefault: const Value(true),
          updatedAt: Value(DateTime.now()),
        ),
      );
    });
  }

  Future<int> deleteProductBarcode(int id) {
    return (delete(productBarcodes)..where((t) => t.id.equals(id))).go();
  }

  Future<bool> toggleProductBarcode({
    required int id,
    required bool isActive,
  }) async {
    final rows =
        await (update(productBarcodes)..where((b) => b.id.equals(id))).write(
      ProductBarcodesCompanion(
        isActive: Value(isActive),
        updatedAt: Value(DateTime.now()),
      ),
    );
    return rows > 0;
  }
}
