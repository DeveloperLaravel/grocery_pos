import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/features/master_data/products/presentation/pages/products_page.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';
import 'package:grocery_pos/features/master_data/products/data/catalog_repository.dart';
import 'package:grocery_pos/core/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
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
      (barcode: '00991', store: null, minimum: null, photos: []),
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
