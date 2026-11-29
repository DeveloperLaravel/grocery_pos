
import 'package:drift/drift.dart';

import 'purchase_orders_table.dart';
import '../master_data/products/products_table.dart';
import '../master_data/products/product_units_table.dart';

@DataClassName('PurchaseItemDb')
class PurchaseItems extends Table {
  // =========================================================
  // PRIMARY KEY
  // =========================================================

  IntColumn get id => integer().autoIncrement()();

  // =========================================================
  // RELATIONSHIPS
  // =========================================================

  IntColumn get purchaseOrderId => integer().references(
        PurchaseOrders,
        #id,
        onDelete: KeyAction.restrict,
      )();

  IntColumn get productId => integer().references(
        Products,
        #id,
        onDelete: KeyAction.restrict,
      )();

  IntColumn get productUnitId => integer()
      .nullable()
      .references(
        ProductUnits,
        #id,
        onDelete: KeyAction.setNull,
      )();

  // =========================================================
  // PRODUCT SNAPSHOT
  // تحفظ بيانات المنتج كما كانت وقت الشراء
  // =========================================================

  TextColumn get productName =>
      text().withLength(min: 1, max: 200)();

  TextColumn get unitName => text()
      .withDefault(const Constant('piece'))
      .withLength(min: 1, max: 50)();

  // =========================================================
  // QUANTITY
  // =========================================================

  RealColumn get quantity => real()();

  // معامل التحويل إلى الوحدة الأساسية
  RealColumn get conversionFactor =>
      real().withDefault(const Constant(1.0))();

  // الكمية بعد التحويل إلى الوحدة الأساسية
  RealColumn get baseQuantity => real()();

  // =========================================================
  // PRICING
  // =========================================================

  // سعر شراء الوحدة المختارة
  RealColumn get unitPrice => real()();

  // تكلفة الوحدة الأساسية
  RealColumn get baseUnitCost => real()();

  // إجمالي الصنف = quantity * unitPrice
  RealColumn get total => real()();

  // =========================================================
  // ADDITIONAL
  // =========================================================

  TextColumn get notes => text().nullable()();

  // =========================================================
  // CONSTRAINTS
  // =========================================================

  @override
  List<String> get customConstraints => [
        'CHECK (quantity > 0)',
        'CHECK (conversion_factor > 0)',
        'CHECK (base_quantity > 0)',
        'CHECK (unit_price >= 0)',
        'CHECK (base_unit_cost >= 0)',
        'CHECK (total >= 0)',
      ];
}
