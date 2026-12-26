import 'package:grocery_pos/features/master_data/products/data/catalog_repository.dart';
import 'package:grocery_pos/features/master_data/products/data/database/product_local_data_source_impl.dart';
import 'package:grocery_pos/core/services/product_media.dart';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/core/database/app_database.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test('catalog, purchase, sale, report and reopen', () async {
    final dir = await Directory.systemTemp.createTemp('catalog_test_');
    const channel = MethodChannel('plugins.flutter.io/path_provider');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async => dir.path);
    addTearDown(() async {
      messenger.setMockMethodCallHandler(channel, null);
      await dir.delete(recursive: true);
    });
    final file = File.fromUri(dir.uri.resolve('catalog.sqlite'));
    AppDatabase open() => AppDatabase.forTesting(NativeDatabase(file));
    var db = open();
    addTearDown(() => db.close());
    db.authorizeSale = () async => true;
    final store = await db
        .into(db.stores)
        .insert(StoresCompanion.insert(name: 'المخزن'));
    final customer = await db
        .into(db.customers)
        .insert(CustomersCompanion.insert(name: 'عميل'));
    final category = await db
        .into(db.categories)
        .insert(CategoriesCompanion.insert(name: 'مواد غذائية'));
    final brand = await db
        .into(db.brands)
        .insert(BrandsCompanion.insert(name: 'علامة'));
    final original = File.fromUri(dir.uri.resolve('source.png'));
    await original.writeAsBytes(
      img.encodePng(img.Image(width: 400, height: 200)),
    );
    final path = await ProductMedia.store(original.path);
    await original.delete();
    expect(
      await (await ProductMedia.resolve(path, small: true)).exists(),
      isTrue,
    );
    final catalog = CatalogRepository(db);
    final changes = (
      barcode: '0012345',
      store: store,
      minimum: 2.0,
      photos: [path],
    );
    Future<int> create() => catalog.save(
      () => db.productsDao.createProductWithBaseUnit(
        product: ProductsCompanion.insert(
          name: 'أرز',
          salePrice: const Value(5),
          categoryId: Value(category),
          brandId: Value(brand),
        ),
        unitName: 'piece',
      ),
      changes,
    );
    final product = await create();
    await expectLater(create(), throwsStateError);
    expect((await db.select(db.products).get()).length, 1);
    expect((await catalog.watch().first).photos[product], path);
    expect((await db.productsDao.getProductByBarcode('0012345'))!.id, product);
    expect(
      (await db.productImagesDao.getProductImages(product)).single.isPrimary,
      isTrue,
    );
    await expectLater(
      db.productsDao.deleteCategory(category),
      throwsStateError,
    );
    await expectLater(db.productsDao.deleteBrand(brand), throwsStateError);
    final source = ProductsLocalDataSourceImpl(db);
    expect((await source.searchProducts('0012345')).single.id, product);
    final updates = source.watchAllProducts();
    expect((await updates.first).single.quantity, 0);
    Future<int> receive(String number, double quantity, double cost) =>
        db.stockMovementsDao.recordMovement(
          storeId: store,
          productId: product,
          movementNumber: number,
          movementType: 'purchase',
          enteredQuantity: quantity,
          unitCost: cost,
        );
    Future<int> sell() => db.salesDao.createSaleWithItems(
      sale: SalesCompanion.insert(
        invoiceNumber: 'INV1',
        storeId: store,
        customerId: Value(customer),
        subtotal: const Value(10),
        total: const Value(10.125),
        taxAmount: const Value(.125),
        paidAmount: const Value(6.125),
        remainingAmount: const Value(4),
        paymentMethod: const Value('card'),
      ),
      items: [
        SaleItemsCompanion.insert(
          saleId: 0,
          productId: product,
          productName: 'أرز',
          unitName: 'piece',
          quantity: const Value(2),
          unitPrice: const Value(5),
          subtotal: const Value(10),
          taxAmount: const Value(.125),
          total: const Value(10.125),
        ),
      ],
    );

    await receive('PO', 3, 2);
    expect((await updates.first).single.quantity, 3);
    await sell();
    expect((await updates.first).single.quantity, 1);
    expect((await updates.first).single.minStock, 2);
    await db.productsDao.updateProduct(
      product,
      const ProductsCompanion(salePrice: Value(8)),
    );
    expect((await db.select(db.saleItems).getSingle()).unitPrice, 5);
    final report = await db.reportsDao.getTopProducts(
      startDate: DateTime.now(),
      endDate: DateTime.now(),
      limit: 10,
    );
    expect(report.single['quantity_sold'], 2);
    await db.close();
    db = open();
    expect(
      (await db.productsDao.getProductByBarcode('0012345'))!.brandId,
      brand,
    );
    expect((await db.productImagesDao.getPrimaryImagePath(product)), path);
    expect(await (await ProductMedia.resolve(path)).exists(), isTrue);
    expect(
      (await ProductsLocalDataSourceImpl(db).getProductById(product))!.quantity,
      1,
    );
  });
}
