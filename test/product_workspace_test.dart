import 'package:grocery_pos/features/master_data/products/presentation/widgets/catalog_dialogs.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/features/master_data/products/presentation/pages/products_page.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';
import 'package:grocery_pos/features/master_data/products/data/repositories/catalog_repository.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('narrow dark product editor uses stock transaction', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await configureDependencies(testDatabase: db);
    addTearDown(resetDependencies);
    await db.into(db.stores).insert(StoresCompanion.insert(name: 'الفرع'));
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData.dark(),
        home: Builder(
          builder: (c) => Scaffold(
            body: TextButton(
              onPressed: () => productEditor(c),
              child: const Text('فتح'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('فتح'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'حليب');
    Future<void> type(String label, String value) async {
      final target = find.widgetWithText(TextFormField, label);
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.enterText(target, value);
      await tester.pumpAndSettle();
    }

    await type('سعر التكلفة', '3');
    await type('سعر البيع', '5');
    await type('الكمية الافتتاحية', '12');
    await type('رقم المستخدم المنفّذ', '7');
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect((await db.select(db.productStocks).getSingle()).quantity, 12);
    await tester.pumpWidget(const SizedBox.shrink());
    await db.close();
  });
  testWidgets('inline classification preserves the product draft', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await configureDependencies(testDatabase: db);
    addTearDown(resetDependencies);
    tester.view.physicalSize = const Size(1450, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider(
          create: (_) => getIt<ProductsBloc>(),
          child: const ProductsPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('إضافة منتج'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'حليب');
    for (final (tooltip, name) in [
      ('إضافة تصنيف', 'ألبان'),
      ('إضافة ماركة', 'مزرعة'),
    ]) {
      await tester.tap(find.byTooltip(tooltip));
      await tester.pumpAndSettle();
      await tester.enterText(
        find
            .descendant(
              of: find.byType(AlertDialog),
              matching: find.byType(TextFormField),
            )
            .first,
        name,
      );
      await tester.tap(find.text('إضافة'));
      await tester.pumpAndSettle();
      expect(find.text('حليب'), findsOneWidget);
    }
    await tester.ensureVisible(find.text('حفظ'));
    await tester.tap(find.text('حفظ'));
    await tester.pumpAndSettle();
    final item = await db.select(db.products).getSingle();
    expect(item.name, 'حليب');
    expect(item.categoryId, (await db.select(db.categories).getSingle()).id);
    expect(item.brandId, (await db.select(db.brands).getSingle()).id);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
    await db.close();
  });

  testWidgets('POS live catalog and barcode lookup', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    await configureDependencies(testDatabase: db);
    addTearDown(resetDependencies);

    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: BlocProvider(
            create: (_) => getIt<ProductsBloc>(),
            child: const ProductsPage(pos: true),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('لا توجد منتجات مطابقة'), findsOneWidget);
    await getIt<CatalogRepository>().save(
      () => db.productsDao.createProductWithBaseUnit(
        product: ProductsCompanion.insert(name: 'تمر'),
        unitName: 'piece',
      ),
      const CatalogChanges(barcode: '00991'),
    );
    await tester.pumpAndSettle();
    expect(find.text('تمر'), findsOneWidget);
    await tester.enterText(find.byType(TextField), '00000');
    await tester.pump();
    expect(find.text('تمر'), findsNothing);
    await tester.enterText(find.byType(TextField), '00991');
    await tester.pump();
    expect(find.text('تمر'), findsOneWidget);
    await tester.tap(find.byTooltip('جدول'));
    await tester.pumpAndSettle();
    expect(find.byType(DataTable), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 10));
    await db.close();
  });
}
