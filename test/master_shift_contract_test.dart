import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog_filter.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_state.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/domain/entities/shift_input.dart';
import 'package:grocery_pos/features/pos/cashier_shifts/presentation/bloc/cashier_shifts_state.dart';

void main() {
  final now = DateTime.utc(2026);
  final items = [
    for (final id in [1, 2, 3])
      ProductDraft(id: id, name: 'منتج $id', categoryId: 9,
          createdAt: now, updatedAt: now, isActive: id != 3,
          quantity: id == 1 ? 0.0 : 3.0),
  ];
  final codes = <int, List<String>>{1: ['01234']};
  final index = CatalogIndex(codes: codes, categories: {9: 'ألبان'});
  test('catalog snapshots and product lists cannot be changed externally', () {
    codes[1]!.clear();
    expect(index.codes[1], ['01234']);
    expect(() => index.codes[1]!.clear(), throwsUnsupportedError);
    expect(() => ProductsState(products: items).products.clear(), throwsUnsupportedError);
  });
  test('filters preserve barcode zeroes, stock and POS visibility', () {
    expect(const CatalogFilter(query: '01234').apply(items, index, pos: true).single.id, 1);
    expect(const CatalogFilter(query: 'ألبان').apply(items, index, pos: true), hasLength(2));
    expect(const CatalogFilter(stock: 1).apply(items, index, pos: true).single.id, 2);
    expect(const CatalogFilter(stock: 2).apply(items, index, pos: false).single.id, 1);
    expect(const CatalogFilter(brand: 4).copyWith(brand: null).brand, isNull);
  });
  test('shift input respects three decimals and mandatory counting', () {
    expect(ShiftInput.employee('١٢'), 12);
    expect(ShiftInput.employee('0'), isNull);
    expect(ShiftInput.validMoney('١٢٫٣٤٥', optional: false), isTrue);
    expect(ShiftInput.validMoney('1.1234', optional: false), isFalse);
    expect(ShiftInput.validMoney('', optional: false), isFalse);
    expect(ShiftInput.validMoney('', optional: true), isTrue);
    expect(const CashierShiftsState().copyWith(isClosing: true).mutating, isTrue);
  });
}
