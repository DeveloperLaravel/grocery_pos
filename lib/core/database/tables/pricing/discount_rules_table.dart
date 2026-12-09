
import 'package:drift/drift.dart';

import '../master_data/products/products_table.dart';


@DataClassName('DiscountRuleDb')
class DiscountRules extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name =>
      text().withLength(min: 1, max: 150)();

  TextColumn get code =>
      text().nullable().withLength(max: 50)();

  // percentage / fixed
  TextColumn get discountType =>
      text().withDefault(const Constant('percentage'))();

  // invoice / product / category
  TextColumn get appliesTo =>
      text().withDefault(const Constant('invoice'))();

  IntColumn get productId => integer().nullable().references(
    Products,
    #id,
    onDelete: KeyAction.setNull,
  )();

  RealColumn get discountValue => real()();

  RealColumn get minimumAmount =>
      real().withDefault(const Constant(0))();

  RealColumn get maximumDiscount => real().nullable()();

  RealColumn get minimumQuantity =>
      real().withDefault(const Constant(0))();

  BoolColumn get allowWithOtherDiscounts =>
      boolean().withDefault(const Constant(false))();

  DateTimeColumn get startsAt => dateTime().nullable()();

  DateTimeColumn get endsAt => dateTime().nullable()();

  IntColumn get priority =>
      integer().withDefault(const Constant(0))();

  BoolColumn get isActive =>
      boolean().withDefault(const Constant(true))();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();

  DateTimeColumn get updatedAt => dateTime().nullable()();

  @override
  List<String> get customConstraints => [
    "CHECK (discount_type IN ('percentage', 'fixed'))",
    "CHECK (applies_to IN ('invoice', 'product', 'category'))",
    'CHECK (discount_value >= 0)',
    'CHECK (minimum_amount >= 0)',
    'CHECK (maximum_discount IS NULL OR maximum_discount >= 0)',
    'CHECK (minimum_quantity >= 0)',
    'CHECK (ends_at IS NULL OR starts_at IS NULL OR ends_at >= starts_at)',
  ];
}
