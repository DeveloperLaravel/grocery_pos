import 'licensed_writes.dart';
import 'package:drift/drift.dart';
import 'package:grocery_pos/core/database/database_connection.dart';
import 'package:injectable/injectable.dart';

// =========================================
// Database Connection
// =========================================

import 'daos/accounting/accounts_dao.dart';
import 'daos/accounting/journal_entries_dao.dart';
import 'daos/accounting/journal_entry_lines_dao.dart';
import 'daos/database_maintenance_dao.dart';
import 'daos/finance/expense_categories_dao.dart';
import 'daos/finance/expenses_dao.dart';
import 'daos/finance/payment_methods_dao.dart';
import 'daos/inventory/product_stocks_dao.dart';
import 'daos/inventory/stock_adjustments_dao.dart';
import 'daos/inventory/stock_counts_dao.dart';
import 'daos/inventory/stock_movements_dao.dart';
import 'daos/inventory/stock_transfers_dao.dart';
import 'daos/inventory/stores_dao.dart';
import 'daos/licensing/activated_devices_dao.dart';
import 'daos/licensing/local_licenses_dao.dart';
import 'daos/master_data/parties/customers_dao.dart';
import 'daos/master_data/parties/suppliers_dao.dart';
import 'daos/master_data/products/brands_dao.dart';
import 'daos/master_data/products/categories_dao.dart';
import 'daos/master_data/products/product_barcodes_dao.dart';
import 'daos/master_data/products/product_images_dao.dart';
import 'daos/master_data/products/product_units_dao.dart';
import 'daos/pos/cash_movements_dao.dart';
import 'daos/pos/cash_registers_dao.dart';
import 'daos/pos/cashier_shifts_dao.dart';
import 'daos/pos/pos_held_sale_items_dao.dart';
import 'daos/pos/pos_held_sales_dao.dart';
import 'daos/pos/pos_settings_dao.dart';
import 'daos/pos/pos_terminals_dao.dart';
import 'daos/pricing/coupon_usages_dao.dart';
import 'daos/pricing/coupons_dao.dart';
import 'daos/pricing/discount_rules_dao.dart';
import 'daos/pricing/price_list_items_dao.dart';
import 'daos/pricing/price_lists_dao.dart';
import 'daos/pricing/product_taxes_dao.dart';
import 'daos/pricing/sale_taxes_dao.dart';
import 'daos/pricing/taxes_dao.dart';
import 'daos/purchases/purchase_items_dao.dart';
import 'daos/purchases/purchase_orders_dao.dart';
import 'daos/purchases/purchase_payments_dao.dart';
import 'daos/purchases/purchase_receipt_items_dao.dart';
import 'daos/purchases/purchase_receipts_dao.dart';
import 'daos/purchases/purchase_transactions_dao.dart';
import 'daos/purchases/supplier_products_dao.dart';
import 'daos/returns/return_items_dao.dart';
import 'daos/returns/returns_dao.dart';
import 'daos/sales/sale_items_dao.dart';
import 'daos/sales/sale_payments_dao.dart';
import 'daos/sales/sales_dao.dart';
import 'daos/finance/customer_payments/customer_payment_allocations_dao.dart';
import 'daos/finance/customer_payments/customer_payments_dao.dart';

// =========================================
// Product DAO
// =========================================

import 'daos/master_data/products/products_dao.dart';

// =========================================
// Other DAOs
// =========================================

import 'daos/home_dao.dart';
import 'daos/reports_dao.dart';

// =========================================
// Master Data Tables
// =========================================

import 'daos/system/audit_logs_dao.dart';
import 'daos/system/device_registrations_dao.dart';
import 'daos/system/number_sequences_dao.dart';
import 'daos/system/sync_logs_dao.dart';
import 'daos/system/sync_queue_dao.dart';
import 'daos/transactions/customer_transactions_dao.dart';
import 'daos/transactions/supplier_transactions_dao.dart';
import 'tables/finance/customer_payments/customer_payment_allocations_table.dart';
import 'tables/finance/customer_payments/customer_payments_table.dart';
import 'tables/finance/expense_categories_table.dart';
import 'tables/finance/expenses_table.dart';
import 'tables/finance/payment_methods_table.dart';
import 'tables/licensing/activated_devices_table.dart';
import 'tables/licensing/local_licenses_table.dart';
import 'tables/pos/cash_movements_table.dart';
import 'tables/pos/cash_registers_table.dart';
import 'tables/pos/cashier_shifts_table.dart';
import 'tables/pos/pos_held_sale_items_table.dart';
import 'tables/pos/pos_held_sales_table.dart';
import 'tables/pos/pos_settings_table.dart';
import 'tables/pos/pos_terminals_table.dart';
import 'tables/pricing/coupon_usages_table.dart';
import 'tables/pricing/coupons_table.dart';
import 'tables/pricing/discount_rules_table.dart';
import 'tables/pricing/price_list_items_table.dart';
import 'tables/pricing/price_lists_table.dart';
import 'tables/pricing/product_taxes_table.dart';
import 'tables/pricing/sale_taxes_table.dart';
import 'tables/pricing/taxes_table.dart';
import 'tables/accounting/accounts_table.dart';
import 'tables/accounting/journal_entries_table.dart';
import 'tables/accounting/journal_entry_lines_table.dart';
import 'tables/sales/sale_items_table.dart';
import 'tables/sales/sale_payments_table.dart';
import 'tables/sales/sales_table.dart';
import 'tables/system/audit_logs_table.dart';
import 'tables/system/device_registrations_table.dart';
import 'tables/system/number_sequences_table.dart';
import 'tables/system/sync_logs_table.dart';
import 'tables/system/sync_queue_table.dart';
import 'tables/master_data/parties/brands_table.dart';
import 'tables/master_data/parties/categories_table.dart';

import 'tables/master_data/parties/customers_table.dart';
import 'tables/master_data/parties/suppliers_table.dart';
import 'tables/master_data/products/products_table.dart';
import 'tables/master_data/products/product_units_table.dart';
import 'tables/master_data/products/product_barcodes_table.dart';
import 'tables/master_data/products/product_images_table.dart';

// =========================================
// Sales & Inventory Tables
// =========================================

import 'tables/testing/reference_test_parents_table.dart';
import 'tables/inventory/product_stocks_table.dart';
import 'tables/inventory/stock_adjustment_items_table.dart';
import 'tables/inventory/stock_adjustments_table.dart';
import 'tables/inventory/stock_count_items_table.dart';
import 'tables/inventory/stock_counts_table.dart';
import 'tables/inventory/stock_transfer_items_table.dart';
import 'tables/inventory/stock_transfers_table.dart';
import 'tables/inventory/stores_table.dart';
import 'tables/purchases/purchase_items_table.dart';
import 'tables/purchases/purchase_orders_table.dart';
import 'tables/purchases/purchase_payments_table.dart';
import 'tables/purchases/purchase_receipt_items_table.dart';
import 'tables/purchases/purchase_receipts_table.dart';
import 'tables/purchases/supplier_products_table.dart';
import 'tables/returns/returns_table.dart';
import 'tables/returns/refund_records_table.dart';
import 'tables/returns/return_items_table.dart';
import 'tables/inventory/stock_movements_table.dart';
import 'tables/transactions/customer_transactions_table.dart';
import 'tables/transactions/supplier_transactions_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Categories,
    Brands,
    Products,
    ProductUnits,
    ProductBarcodes,
    ProductImages,
    Customers,
    Suppliers,

    PurchaseOrders,
    PurchaseItems,
    PurchaseReceipts,
    PurchaseReceiptItems,
    PurchasePayments,
    SupplierProducts,
    Stores,
    ProductStocks,
    StockMovements,

    // Stock Transfers
    StockTransfers,
    StockTransferItems,

    // Stock Counts
    StockCounts,
    StockCountItems,

    // Stock Adjustments
    StockAdjustments,
    StockAdjustmentItems,

    Sales,
    SaleItems,
    SalePayments,

    PosTerminals,
    CashRegisters,
    CashierShifts,
    CashMovements,
    PosSettings,
    PosHeldSales,
    PosHeldSaleItems,

    PaymentMethods,
    ExpenseCategories,
    Expenses,

    Taxes,
    ProductTaxes,
    SaleTaxes,
    DiscountRules,
    Coupons,
    CouponUsages,
    PriceLists,
    PriceListItems,

    CustomerPayments,
    CustomerPaymentAllocations,
    Returns,
    ReturnItems,
    RefundRecords,

    Accounts,
    JournalEntries,
    JournalEntryLines,

    CustomerTransactions,
    SupplierTransactions,

    NumberSequences,
    DeviceRegistrations,
    AuditLogs,
    SyncQueue,
    SyncLogs,

    ReferenceTestParents,
    ReferenceTestChildren,

    LocalLicenses,
    ActivatedDevices,
  ],
  daos: [
    ProductsDao,
    ProductUnitsDao,
    ProductBarcodesDao,
    ProductImagesDao,
    CategoriesDao,
    BrandsDao,
    CustomersDao,
    SuppliersDao,
    PurchaseOrdersDao,
    PurchaseItemsDao,
    PurchaseReceiptsDao,
    PurchaseReceiptItemsDao,
    PurchasePaymentsDao,
    SupplierProductsDao,
    PurchaseTransactionsDao,
    StoresDao,
    ProductStocksDao,
    StockMovementsDao,
    StockTransfersDao,
    SalesDao,
    SaleItemsDao,
    SalePaymentsDao,
    PosTerminalsDao,
    CashRegistersDao,
    CashierShiftsDao,
    CashMovementsDao,
    PosSettingsDao,
    PosHeldSalesDao,
    PosHeldSaleItemsDao,
    PaymentMethodsDao,
    ExpenseCategoriesDao,
    ExpensesDao,
    TaxesDao,
    ProductTaxesDao,
    SaleTaxesDao,
    DiscountRulesDao,
    CouponsDao,
    CouponUsagesDao,
    PriceListsDao,
    PriceListItemsDao,
    StockCountsDao,
    CustomerPaymentsDao,
    CustomerPaymentAllocationsDao,
    ReturnsDao,
    ReturnItemsDao,
    AccountsDao,
    JournalEntriesDao,
    JournalEntryLinesDao,
    CustomerTransactionsDao,
    SupplierTransactionsDao,
    NumberSequencesDao,
    DeviceRegistrationsDao,
    AuditLogsDao,
    SyncQueueDao,
    SyncLogsDao,
    ReportsDao,
    HomeDao,
    DatabaseMaintenanceDao,
    StockAdjustmentsDao,
    LocalLicensesDao,
    ActivatedDevicesDao,
  ],
)
@lazySingleton
class AppDatabase extends _$AppDatabase {
  AppDatabase() : this._protected(LicensedWrites());
  AppDatabase._protected(LicensedWrites guard)
    : super(openConnection().interceptWith(guard)) {
    guard.authorize = () => authorizeSale();
  }
  AppDatabase.forTesting(super.executor);
  // Bound once after DI initialization to avoid a database/repository cycle.
  late final Future<bool> Function() authorizeSale;

  @override
  int get schemaVersion => 14;

  // Drift 2.31 with analyzer 10.2 omitted REFERENCES in generated schemas.
  // Copy with enforcement off so historical orphan rows survive unchanged.
  Future<void> _restoreConstraints(Migrator migrator) async {
    await customStatement('PRAGMA foreign_keys = OFF');
    try {
      await transaction(() async {
        final existing = await _tableNames();
        for (final table in allTables) {
          final name = table.actualTableName;
          if (!existing.contains(name)) {
            await migrator.createTable(table);
            continue;
          }
          final definition = GenerationContext.fromDb(
            this,
            supportsVariables: false,
          );
          for (final column in table.$columns) {
            column.writeColumnDefinition(definition);
          }
          final expected = RegExp(
            r'REFERENCES\s',
          ).allMatches(definition.sql).length;
          final keys = await customSelect(
            'PRAGMA foreign_key_list("$name")',
          ).get();
          if (table != returns && keys.length >= expected) continue;

          final columns = await _columnNames(name);
          final target = table.$columns.map((c) => c.$name).toSet();
          if (columns.difference(target).isNotEmpty ||
              target.difference(columns).isNotEmpty) {
            throw StateError(
              'Cannot safely migrate unexpected columns in $name',
            );
          }
          final sequence = await customSelect(
            'SELECT seq FROM sqlite_sequence WHERE name = ?',
            variables: [Variable(name)],
          ).getSingleOrNull();
          final objects = await customSelect(
            "SELECT sql FROM sqlite_master WHERE tbl_name = ? AND type IN ('index', 'trigger') AND sql IS NOT NULL",
            variables: [Variable(name)],
          ).get();
          // Stage rows inside the same transaction. Recreate indexes and
          // triggers after copying, so historical rows don't fire posting guards.
          final fields = target.map((c) => '"$c"').join(', ');
          await customStatement(
            'CREATE TEMP TABLE pos_v14_rows AS SELECT $fields FROM "$name"',
          );
          if (table == returns) {
            await customStatement("""
              UPDATE temp.pos_v14_rows
              SET return_type = coalesce(return_type, 'partial'),
                  status = coalesce(status, 'draft'),
                  refund_status = coalesce(refund_status, 'pending')
            """);
          }
          await migrator.drop(table);
          await migrator.createTable(table);
          await customStatement(
            'INSERT INTO "$name" ($fields) SELECT $fields FROM temp.pos_v14_rows',
          );
          await customStatement('DROP TABLE temp.pos_v14_rows');
          for (final object in objects) {
            await customStatement(object.read<String>('sql'));
          }
          if (sequence != null) {
            await customStatement(
              'UPDATE sqlite_sequence SET seq = max(seq, ?) WHERE name = ?',
              [sequence.read<int>('seq'), name],
            );
          }
        }
      });
    } finally {
      await customStatement('PRAGMA foreign_keys = ON');
    }
  }

  // Older installs can have columns without the REFERENCES clause.
  // Protect subsequent writes without rewriting historical rows.
  Future<void> _installPostingGuards() async {
    for (final (child, column, parent) in const [
      ('returns', 'sale_id', 'sales'),
      ('return_items', 'return_id', 'returns'),
      ('return_items', 'sale_item_id', 'sale_items'),
      ('refund_records', 'return_id', 'returns'),
      ('sale_items', 'sale_id', 'sales'),
    ]) {
      final name = '${child}_$column';
      await customStatement(
        'CREATE INDEX IF NOT EXISTS idx_$name ON $child($column)',
      );
      for (final event in ['INSERT', 'UPDATE OF $column']) {
        final suffix = event.startsWith('UPDATE') ? 'update' : 'insert';
        await customStatement('''
          CREATE TRIGGER IF NOT EXISTS guard_${name}_$suffix
          BEFORE $event ON $child
          WHEN NOT EXISTS (SELECT 1 FROM $parent WHERE id = NEW.$column)
          BEGIN SELECT RAISE(ABORT, 'FOREIGN KEY constraint failed: $name'); END
        ''');
      }
      if (child == 'sale_items' ||
          (child == 'return_items' && column == 'return_id')) {
        await customStatement('''
          CREATE TRIGGER IF NOT EXISTS guard_${name}_cascade
          AFTER DELETE ON $parent
          BEGIN DELETE FROM $child WHERE $column = OLD.id; END
        ''');
      } else {
        await customStatement('''
          CREATE TRIGGER IF NOT EXISTS guard_${name}_delete
          BEFORE DELETE ON $parent
          WHEN EXISTS (SELECT 1 FROM $child WHERE $column = OLD.id)
          BEGIN SELECT RAISE(ABORT, 'FOREIGN KEY constraint failed: $name'); END
        ''');
      }
    }
    await customStatement('''
      CREATE TRIGGER IF NOT EXISTS protect_posted_entries
      BEFORE DELETE ON journal_entries WHEN OLD.status IN ('posted','reversed')
      BEGIN SELECT RAISE(ABORT, 'Cannot delete a posted journal entry'); END
    ''');
  }

  @disposeMethod
  Future<void> disposeDatabase() => close();

  Future<void> _ensureLicensingTables(Migrator m) async {
    final names = await _tableNames();
    if (!names.contains('local_licenses')) await m.createTable(localLicenses);
    if (!names.contains('activated_devices')) {
      await m.createTable(activatedDevices);
    }
    // v10 used milliseconds for SQL defaults. Drift stores seconds.
    for (final column in ['created_at', 'updated_at']) {
      await customStatement(
        'UPDATE local_licenses SET $column = CAST($column / 1000 AS INTEGER) '
        'WHERE $column >= 100000000000',
      );
    }
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_license_latest ON local_licenses(updated_at DESC,id DESC)',
    );
    await customStatement(
      'CREATE INDEX IF NOT EXISTS idx_registered_device ON activated_devices(license_id,fingerprint)',
    );
  }

  Future<Set<String>> _tableNames() async {
    final rows = await customSelect('''
      SELECT name
      FROM sqlite_master
      WHERE type = 'table'
    ''').get();
    return rows.map((row) => row.read<String>('name')).toSet();
  }

  Future<Set<String>> _columnNames(String tableName) async {
    final rows = await customSelect('PRAGMA table_info("$tableName")').get();
    return rows.map((row) => row.read<String>('name')).toSet();
  }

  Future<void> _addMissingColumns(
    String tableName,
    Map<String, String> definitions,
  ) async {
    final columns = await _columnNames(tableName);
    for (final entry in definitions.entries) {
      if (columns.contains(entry.key)) continue;
      await customStatement(
        'ALTER TABLE "$tableName" ADD COLUMN "${entry.key}" ${entry.value}',
      );
    }
  }

  Future<void> _ensureSalesCustomerColumn() async {
    final existingTables = await _tableNames();
    if (!existingTables.contains('sales')) return;

    final salesColumns = await _columnNames('sales');
    if (salesColumns.contains('customer_id')) return;

    await customStatement(
      'ALTER TABLE sales ADD COLUMN customer_id INTEGER '
      'REFERENCES customers(id) ON DELETE SET NULL',
    );
  }

  Future<String?> _archiveLegacyTableIfNeeded({
    required String currentTable,
    required String archiveTable,
    required Set<String> targetColumns,
    required Set<String> existingTables,
  }) async {
    if (!existingTables.contains(currentTable)) return null;

    final currentColumns = await _columnNames(currentTable);
    if (targetColumns.every(currentColumns.contains)) return null;

    final names = await customSelect('''
      SELECT name
      FROM sqlite_master
      WHERE name LIKE '$archiveTable%'
    ''').get();
    final usedNames = names.map((row) => row.read<String>('name')).toSet();
    var archiveName = archiveTable;
    var suffix = 1;
    while (usedNames.contains(archiveName)) {
      archiveName = '${archiveTable}_$suffix';
      suffix++;
    }

    await customStatement(
      'ALTER TABLE "$currentTable" RENAME TO "$archiveName"',
    );
    existingTables
      ..remove(currentTable)
      ..add(archiveName);
    return archiveName;
  }

  Future<void> _migrateLegacyReturns(Migrator migrator) async {
    await _ensureSalesCustomerColumn();

    final existingTables = await _tableNames();
    final returnsAreUpgraded =
        existingTables.contains('returns') &&
        (await _columnNames('returns')).containsAll({
          'id',
          'return_number',
          'sale_id',
          'customer_id',
          'return_type',
          'status',
          'refund_method',
          'refund_status',
          'subtotal',
          'discount_amount',
          'tax_amount',
          'total_amount',
          'refunded_amount',
          'remaining_refund_amount',
          'reason',
          'notes',
          'created_by',
          'confirmed_by',
          'cancelled_by',
          'confirmed_at',
          'cancelled_at',
          'refunded_at',
          'created_at',
          'updated_at',
        });
    final returnItemsAreUpgraded =
        existingTables.contains('return_items') &&
        (await _columnNames('return_items')).containsAll({
          'id',
          'return_id',
          'sale_item_id',
          'product_id',
          'product_unit_id',
          'product_name',
          'unit_name',
          'quantity',
          'conversion_factor',
          'base_quantity',
          'base_unit',
          'unit_price',
          'original_quantity',
          'original_base_quantity',
          'discount_percentage',
          'discount_amount',
          'tax_percentage',
          'tax_amount',
          'subtotal',
          'total_amount',
          'item_condition',
          'inventory_disposition',
          'added_to_stock',
          'reason',
          'notes',
          'created_at',
          'updated_at',
        });

    if (returnsAreUpgraded && returnItemsAreUpgraded) {
      return;
    }

    final legacyReturnItemsTable =
        await _archiveLegacyTableIfNeeded(
          currentTable: 'return_items',
          archiveTable: 'legacy_return_items',
          targetColumns: {'sale_item_id', 'original_base_quantity'},
          existingTables: existingTables,
        ) ??
        'legacy_return_items';
    final legacyReturnsTable =
        await _archiveLegacyTableIfNeeded(
          currentTable: 'returns',
          archiveTable: 'legacy_returns',
          targetColumns: {'return_number', 'remaining_refund_amount'},
          existingTables: existingTables,
        ) ??
        'legacy_returns';

    if (!existingTables.contains(legacyReturnsTable) ||
        !existingTables.contains(legacyReturnItemsTable)) {
      throw StateError(
        'Cannot migrate legacy returns: source tables are missing.',
      );
    }

    // The migration can be retried after an interrupted upgrade.  In that
    // case the new tables may already exist, so creating them unconditionally
    // would hide the real migration state behind "table already exists".
    final tablesAfterArchive = await _tableNames();
    if (!tablesAfterArchive.contains('returns')) {
      await migrator.createTable(returns);
    }
    if (!tablesAfterArchive.contains('return_items')) {
      await migrator.createTable(returnItems);
    }

    final unmappableReturns = await customSelect('''
      SELECT COUNT(*) AS count
      FROM "$legacyReturnsTable" AS old_return
      LEFT JOIN sales AS sale ON sale.id = old_return.sale_id
      WHERE sale.id IS NULL
    ''').getSingle();
    final unmappableReturnCount = unmappableReturns.read<int>('count');
    if (unmappableReturnCount > 0) {
      throw StateError(
        'Cannot migrate $unmappableReturnCount legacy return(s): '
        'the related sale is missing.',
      );
    }

    final saleItemColumnRows = await customSelect(
      'PRAGMA table_info(sale_items)',
    ).get();
    final saleItemColumns = saleItemColumnRows
        .map((row) => row.read<String>('name'))
        .toSet();
    if (!saleItemColumns.contains('quantity')) {
      throw StateError(
        'Cannot migrate legacy return items: '
        'sale_items.quantity is missing.',
      );
    }

    // Older sale_items tables did not have product_unit_id, unit_name,
    // conversion_factor, or base_quantity.  Keep the migration SQL valid for
    // all of those schemas instead of selecting columns that may not exist.
    final productUnitIdExpression = saleItemColumns.contains('product_unit_id')
        ? 'sale_item.product_unit_id'
        : 'NULL';
    final unitNameExpression = saleItemColumns.contains('unit_name')
        ? "COALESCE(NULLIF(sale_item.unit_name, ''), "
              "COALESCE(NULLIF(product.base_unit, ''), 'piece'))"
        : "COALESCE(NULLIF(product.base_unit, ''), 'piece')";
    final conversionFactorExpression =
        saleItemColumns.contains('conversion_factor')
        ? 'COALESCE(sale_item.conversion_factor, 1.0)'
        : '1.0';
    final baseQuantityExpression = saleItemColumns.contains('base_quantity')
        ? 'COALESCE(sale_item.base_quantity, '
              'sale_item.quantity * $conversionFactorExpression)'
        : 'sale_item.quantity * $conversionFactorExpression';

    final unmappableItems = await customSelect('''
      SELECT COUNT(*) AS count
      FROM (
        SELECT old_item.id
        FROM "$legacyReturnItemsTable" AS old_item
        INNER JOIN "$legacyReturnsTable" AS old_return
          ON old_return.id = old_item.return_id
        LEFT JOIN sale_items AS sale_item
          ON sale_item.sale_id = old_return.sale_id
          AND sale_item.product_id = old_item.product_id
        LEFT JOIN products AS product
          ON product.id = old_item.product_id
        GROUP BY old_item.id
        HAVING COUNT(sale_item.id) != 1
          OR MAX(product.id) IS NULL
          OR MIN(sale_item.quantity) <= 0
          OR MIN($baseQuantityExpression) <= 0
          OR MIN($conversionFactorExpression) <= 0
      )
    ''').getSingle();

    final unmappableCount = unmappableItems.read<int>('count');
    if (unmappableCount > 0) {
      throw StateError(
        'Cannot migrate $unmappableCount legacy return item(s): '
        'a matching sale item is ambiguous or has invalid sale/product data.',
      );
    }

    await customStatement('''
      INSERT INTO returns (
        id, return_number, sale_id, customer_id, return_type, status,
        subtotal, discount_amount, tax_amount, total_amount,
        refunded_amount, remaining_refund_amount, refund_status,
        created_at, updated_at
      )
      SELECT
        old_return.id,
        'LEGACY-' || old_return.id,
        old_return.sale_id,
        sale.customer_id,
        'partial',
        'confirmed',
        old_return.total,
        0,
        0,
        old_return.total,
        old_return.total,
        0,
        'refunded',
        old_return.created_at,
        old_return.created_at
      FROM "$legacyReturnsTable" AS old_return
      INNER JOIN sales AS sale ON sale.id = old_return.sale_id
      WHERE NOT EXISTS (
        SELECT 1 FROM returns AS existing_return
        WHERE existing_return.id = old_return.id
      )
    ''');

    await customStatement('''
      INSERT INTO return_items (
        id, return_id, sale_item_id, product_id, product_unit_id,
        product_name, unit_name, quantity, conversion_factor,
        base_quantity, base_unit, unit_price, original_quantity,
        original_base_quantity, discount_percentage, discount_amount,
        tax_percentage, tax_amount, subtotal, total_amount,
        added_to_stock, created_at, updated_at
      )
      SELECT
        old_item.id,
        old_item.return_id,
        sale_item.id,
        old_item.product_id,
        $productUnitIdExpression,
        product.name,
        $unitNameExpression,
        old_item.quantity,
        $conversionFactorExpression,
        old_item.quantity * $conversionFactorExpression,
        product.base_unit,
        old_item.unit_price,
        sale_item.quantity,
        $baseQuantityExpression,
        0,
        0,
        0,
        0,
        old_item.total,
        old_item.total,
        1,
        old_return.created_at,
        old_return.created_at
      FROM "$legacyReturnItemsTable" AS old_item
      INNER JOIN "$legacyReturnsTable" AS old_return
        ON old_return.id = old_item.return_id
      INNER JOIN sale_items AS sale_item
        ON sale_item.sale_id = old_return.sale_id
        AND sale_item.product_id = old_item.product_id
      INNER JOIN products AS product
        ON product.id = old_item.product_id
      WHERE NOT EXISTS (
        SELECT 1 FROM return_items AS existing_item
        WHERE existing_item.id = old_item.id
      )
    ''');

    // Keep the archive tables for compatibility and recovery. Only the
    // already-migrated rows are removed; no table, column, or index is
    // deleted.
    await customStatement('DELETE FROM "$legacyReturnItemsTable"');
    await customStatement('DELETE FROM "$legacyReturnsTable"');
  }

  Future<void> _createProductIndexes() async {
    // One base unit per product.
    await customStatement('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_product_units_one_base
      ON product_units (product_id)
      WHERE is_base_unit = 1
    ''');

    // One default unit per product.
    await customStatement('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_product_units_one_default
      ON product_units (product_id)
      WHERE is_default = 1
    ''');

    // One default barcode per product.
    await customStatement('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_product_barcodes_one_default
      ON product_barcodes (product_id)
      WHERE is_default = 1
    ''');

    // One primary image per product.
    await customStatement('''
      CREATE UNIQUE INDEX IF NOT EXISTS idx_product_images_one_primary
      ON product_images (product_id)
      WHERE is_primary = 1
    ''');
  }

  Future<void> _createAccountingAndSystemTables(Migrator migrator) async {
    await migrator.createTable(accounts);
    await migrator.createTable(journalEntries);
    await migrator.createTable(journalEntryLines);
    await migrator.createTable(customerTransactions);
    await migrator.createTable(supplierTransactions);
    await migrator.createTable(numberSequences);
    await migrator.createTable(deviceRegistrations);
    await migrator.createTable(auditLogs);
    await migrator.createTable(syncQueue);
    await migrator.createTable(syncLogs);
  }

  Future<void> _ensureLegacyProductTables(Migrator migrator) async {
    final productColumns = await _columnNames('products');

    // Upgrade old products in place. Existing values are preserved and only
    // columns absent from the current Drift definition are added.
    await _addMissingColumns('products', {
      'description': 'TEXT',
      'category_id': 'INTEGER',
      'brand_id': 'INTEGER',
      'product_type': "TEXT NOT NULL DEFAULT 'piece'",
      'base_unit': "TEXT NOT NULL DEFAULT 'piece'",
      'allow_decimal_quantity': 'INTEGER NOT NULL DEFAULT 0',
      'cost_price': 'REAL NOT NULL DEFAULT 0.0',
      'sale_price': 'REAL NOT NULL DEFAULT 0.0',
      'is_active': 'INTEGER NOT NULL DEFAULT 1',
      'created_at': 'INTEGER NOT NULL DEFAULT 0',
      'updated_at': 'INTEGER NOT NULL DEFAULT 0',
    });

    final rows = await customSelect('''
    SELECT name
    FROM sqlite_master
    WHERE type = 'table'
      AND name IN (
        'product_units',
        'product_barcodes',
        'product_images'
      )
  ''').get();

    final existingTables = rows.map((row) => row.read<String>('name')).toSet();

    // إنشاء الجداول الناقصة فقط.
    if (!existingTables.contains('product_units')) {
      await migrator.createTable(productUnits);
    }

    if (!existingTables.contains('product_barcodes')) {
      await migrator.createTable(productBarcodes);
    }

    if (!existingTables.contains('product_images')) {
      await migrator.createTable(productImages);
    }

    await _addMissingColumns('product_units', {
      'product_id': 'INTEGER NOT NULL',
      'unit_name': "TEXT NOT NULL DEFAULT 'piece'",
      'conversion_factor': 'REAL NOT NULL DEFAULT 1.0',
      'cost_price': 'REAL NOT NULL DEFAULT 0.0',
      'sale_price': 'REAL NOT NULL DEFAULT 0.0',
      'is_base_unit': 'INTEGER NOT NULL DEFAULT 0',
      'is_default': 'INTEGER NOT NULL DEFAULT 0',
      'is_active': 'INTEGER NOT NULL DEFAULT 1',
      'sort_order': 'INTEGER NOT NULL DEFAULT 0',
      'created_at': 'INTEGER NOT NULL DEFAULT 0',
      'updated_at': 'INTEGER NOT NULL DEFAULT 0',
    });
    await _addMissingColumns('product_barcodes', {
      'product_id': 'INTEGER NOT NULL',
      'product_unit_id': 'INTEGER',
      'barcode': "TEXT NOT NULL DEFAULT ''",
      'barcode_type': "TEXT NOT NULL DEFAULT 'internal'",
      'source': 'TEXT',
      'is_default': 'INTEGER NOT NULL DEFAULT 0',
      'is_active': 'INTEGER NOT NULL DEFAULT 1',
      'created_at': 'INTEGER NOT NULL DEFAULT 0',
      'updated_at': 'INTEGER NOT NULL DEFAULT 0',
    });
    await _addMissingColumns('product_images', {
      'product_id': 'INTEGER NOT NULL',
      'image_path': "TEXT NOT NULL DEFAULT ''",
      'image_name': 'TEXT',
      'is_primary': 'INTEGER NOT NULL DEFAULT 0',
      'sort_order': 'INTEGER NOT NULL DEFAULT 0',
      'created_at': 'INTEGER NOT NULL DEFAULT 0',
      'updated_at': 'INTEGER NOT NULL DEFAULT 0',
    });

    // إضافة وحدة أساسية للمنتجات التي لا تمتلك أي وحدة.
    await customStatement('''
    INSERT INTO product_units (
      product_id,
      unit_name,
      conversion_factor,
      cost_price,
      sale_price,
      is_base_unit,
      is_default,
      is_active,
      sort_order,
      created_at,
      updated_at
    )
    SELECT
      p.id,
      COALESCE(NULLIF(TRIM(p.base_unit), ''), 'piece'),
      1.0,
      p.cost_price,
      p.sale_price,
      1,
      1,
      p.is_active,
      0,
      p.created_at,
      p.updated_at
    FROM products p
    WHERE NOT EXISTS (
      SELECT 1
      FROM product_units pu
      WHERE pu.product_id = p.id
    )
  ''');

    if (productColumns.contains('barcode')) {
      await customStatement('''
        INSERT INTO product_barcodes (
          product_id, barcode, barcode_type, is_default, is_active
        )
        SELECT p.id, TRIM(p.barcode), 'internal', 1, 1
        FROM products AS p
        WHERE p.barcode IS NOT NULL
          AND TRIM(p.barcode) <> ''
          AND NOT EXISTS (
            SELECT 1 FROM product_barcodes AS pb
            WHERE pb.barcode = TRIM(p.barcode)
          )
      ''');
    }

    if (productColumns.contains('image_path')) {
      await customStatement('''
        INSERT INTO product_images (
          product_id, image_path, is_primary, sort_order
        )
        SELECT p.id, TRIM(p.image_path), 1, 0
        FROM products AS p
        WHERE p.image_path IS NOT NULL
          AND TRIM(p.image_path) <> ''
          AND NOT EXISTS (
            SELECT 1 FROM product_images AS pi
            WHERE pi.product_id = p.id AND pi.image_path = TRIM(p.image_path)
          )
      ''');
    }
  }

  Future<void> _checkNoDuplicateProductFlags() async {
    final checks = <String, String>{
      'product_units (base unit)': '''
      SELECT product_id
      FROM product_units
      WHERE is_base_unit = 1
      GROUP BY product_id
      HAVING COUNT(*) > 1
    ''',
      'product_units (default unit)': '''
      SELECT product_id
      FROM product_units
      WHERE is_default = 1
      GROUP BY product_id
      HAVING COUNT(*) > 1
    ''',
      'product_barcodes (default barcode)': '''
      SELECT product_id
      FROM product_barcodes
      WHERE is_default = 1
      GROUP BY product_id
      HAVING COUNT(*) > 1
    ''',
      'product_images (primary image)': '''
      SELECT product_id
      FROM product_images
      WHERE is_primary = 1
      GROUP BY product_id
      HAVING COUNT(*) > 1
    ''',
    };

    for (final entry in checks.entries) {
      final rows = await customSelect(entry.value).get();

      if (rows.isNotEmpty) {
        final productIds = rows
            .map((row) => row.read<int>('product_id'))
            .join(', ');

        throw StateError(
          'Cannot create unique index for ${entry.key}. '
          'Duplicate product IDs: $productIds.',
        );
      }
    }
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
      await _installPostingGuards();
      await _createProductIndexes();
      await _ensureLicensingTables(migrator);
    },
    onUpgrade: (migrator, from, to) async {
      if (from < 11) {
        // Additive migration only: existing user data is never removed.
        await _ensureLicensingTables(migrator);
      }
      if (from < 3) {
        await _ensureLegacyProductTables(migrator);

        await _checkNoDuplicateProductFlags();

        await _createProductIndexes();
      }

      if (from < 4) {
        final tableRows = await customSelect('''
              SELECT name
              FROM sqlite_master
              WHERE type = 'table'
            ''').get();
        final existingTables = tableRows
            .map((row) => row.read<String>('name'))
            .toSet();

        if (existingTables.contains('stock_movements')) {
          final currentColumns = await customSelect(
            'PRAGMA table_info(stock_movements)',
          ).get();
          final currentColumnNames = currentColumns
              .map((row) => row.read<String>('name'))
              .toSet();
          const upgradedColumns = {
            'entered_quantity',
            'unit_name',
            'movement_date',
          };

          if (!upgradedColumns.every(currentColumnNames.contains)) {
            var archiveTableName = 'legacy_stock_movements';
            var suffix = 1;
            while (existingTables.contains(archiveTableName)) {
              archiveTableName = 'legacy_stock_movements_$suffix';
              suffix++;
            }

            await customStatement(
              'ALTER TABLE stock_movements RENAME TO "$archiveTableName"',
            );
          }
        }

        await migrator.createTable(stores);
        await migrator.createTable(productStocks);
        await migrator.createTable(stockMovements);
        await migrator.createTable(stockTransfers);
        await migrator.createTable(stockTransferItems);
        await migrator.createTable(stockCounts);
        await migrator.createTable(stockCountItems);
        await migrator.createTable(stockAdjustments);
        await migrator.createTable(stockAdjustmentItems);
      }

      if (from < 5) {
        await _migrateLegacyReturns(migrator);
        await _createAccountingAndSystemTables(migrator);
      }

      if (from < 7) {
        await _ensureSalesCustomerColumn();
      }

      // Categories was part of the Drift schema but was never added to
      // the upgrade path for databases created before it was registered.
      // Create it for existing installations without disturbing data on
      // databases where it already exists.
      if (from < 8) {
        final existingTables = await _tableNames();
        if (!existingTables.contains('categories')) {
          await migrator.createTable(categories);
        }
      }

      // Brands was registered in the Drift schema but was not included in
      // the upgrade path for databases created before the brands feature.
      if (from < 9) {
        final existingTables = await _tableNames();
        if (!existingTables.contains('brands')) {
          await migrator.createTable(brands);
        }
      }
      if (from < 12 && !(await _tableNames()).contains('refund_records')) {
        await migrator.createTable(refundRecords);
      }
      if (from < 14) {
        await _ensureSalesCustomerColumn();
        await _restoreConstraints(migrator);
        await _installPostingGuards();
      }
    },
    beforeOpen: (details) async {
      await _ensureSalesCustomerColumn();
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
