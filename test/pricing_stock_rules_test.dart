import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/pricing/taxes/domain/entities/tax.dart';
import 'package:grocery_pos/features/pricing/taxes/domain/usecases/tax_rules.dart';
import 'package:grocery_pos/features/pricing/price_lists/domain/entities/price_list.dart';
import 'package:grocery_pos/features/pricing/price_lists/domain/usecases/price_list_rules.dart';
import 'package:grocery_pos/features/pricing/price_list_items/domain/usecases/price_list_item_rules.dart';
import 'package:grocery_pos/features/inventory/stock_counts/domain/entities/stock_count.dart';
import 'package:grocery_pos/features/inventory/stock_counts/domain/usecases/stock_count_rules.dart';
import 'package:grocery_pos/features/master_data/products/product_images/domain/entities/product_image.dart';
import 'package:grocery_pos/features/master_data/products/product_images/domain/usecases/watch_product_images.dart';

void main() {
  final now = DateTime.utc(2026);
  test('tax types and boundaries', () {
    expect(TaxRules.rateError('100', TaxType.percentage), isNull);
    expect(TaxRules.rateError('101', TaxType.percentage), isNotNull);
    expect(TaxRules.rateError('101', TaxType.fixed), isNull);
    for (final value in ['NaN', 'Infinity', '-1', '']) {
      expect(TaxRules.rateError(value, TaxType.fixed), isNotNull);
    }
  });
  test('tax search combines code and status', () {
    final row = Tax(
      id: 2,
      name: 'ضريبة',
      rate: 2,
      code: 'TX2',
      isActive: false,
      createdAt: now,
    );
    expect(TaxRules.filter([row], ' tx2 ', 'inactive'), [row]);
    expect(TaxRules.filter([row], 'TX', 'active'), isEmpty);
    expect(TaxRules.totals([row]), (0, 1));
  });
  test('update retains price list metadata', () {
    final prior = PriceList(
      id: 1,
      name: 'A',
      customerId: 5,
      startsAt: now,
      createdAt: now,
    );
    final row = PriceListRules.build(
      item: prior,
      name: ' B ',
      code: ' ',
      description: '',
      type: 'retail',
      isDefault: true,
      active: true,
    );
    expect(
      (row.id, row.name, row.code, row.customerId, row.createdAt, row.startsAt),
      (1, 'B', null, 5, now, now),
    );
    expect(PriceListRules.filter([prior, row], '', 'default'), [row]);
  });
  test('quantity and price validation', () {
    expect(PriceListItemRules.priceError('Infinity'), isNotNull);
    expect(PriceListItemRules.minimumError('0'), isNotNull);
    expect(PriceListItemRules.maximumError('2', '3'), isNotNull);
    expect(PriceListItemRules.maximumError('3', '3'), isNull);
    expect(PriceListItemRules.maximumError('', '1'), isNull);
    expect(PriceListItemRules.unitError(''), isNull);
  });
  test('count validation and states', () {
    expect(StockCountRules.parse(' A ', '3'), (number: 'A', storeId: 3));
    expect(StockCountRules.parse('A', '0'), isNull);
    expect(StockCountRules.actions(StockCountStatus.applied), isEmpty);
    expect(StockCountRules.actions(StockCountStatus.approved), ['apply']);
    expect(StockCountRules.progress(1, 0), 0);
    expect(StockCountRules.progress(5, 4), 1);
    final rows = [
      for (final status in StockCountStatus.values)
        StockCount(
          id: status.index + 1,
          countNumber: 'CNT',
          storeId: 1,
          status: status,
          countDate: now,
          createdAt: now,
          updatedAt: now,
        ),
    ];
    expect(StockCountRules.totals(rows), (1, 1, 3));
    expect(
      StockCountRules.filter(
        rows,
        'cnt',
        StockCountStatus.applied,
      ).single.isApplied,
      isTrue,
    );
  });
  test('primary photo wins then lowest sort order', () {
    ProductImageDraft photo(int n, bool primary) => ProductImageDraft(
      id: n,
      productId: 1,
      imagePath: '$n',
      sortOrder: n,
      isPrimary: primary,
      createdAt: now,
      updatedAt: now,
    );
    expect(
      WatchProductImages.selectPath([
        photo(1, false),
        photo(4, true),
        photo(3, true),
      ]),
      '3',
    );
    expect(WatchProductImages.selectPath([]), isNull);
  });
}
