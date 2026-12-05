import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../app_database.dart';
import '../tables/master_data/products/products_table.dart';
import '../tables/returns/return_items_table.dart';
import '../tables/returns/returns_table.dart';
import '../tables/inventory/stock_movements_table.dart';
import '../tables/sales/sale_items_table.dart';
import '../tables/sales/sales_table.dart';

part 'database_maintenance_dao.g.dart';

@DriftAccessor(
  tables: [
    Products,
    Sales,
    SaleItems,
    StockMovements,
    Returns,
    ReturnItems,
  ],
)
@lazySingleton
class DatabaseMaintenanceDao extends DatabaseAccessor<AppDatabase>
    with _$DatabaseMaintenanceDaoMixin {
  DatabaseMaintenanceDao(super.db);

  // Deletes products only when no retained records depend on them.
  Future<void> clearProducts() async {
    await attachedDatabase.transaction(() async {
      await delete(products).go();
    });
  }

  /// Deletes rows from every application table without dropping the schema.
  Future<void> clearAllData() async {
    await attachedDatabase.transaction(() async {
      final tableRows = await customSelect('''
        SELECT name
        FROM sqlite_master
        WHERE type = 'table' AND name NOT LIKE 'sqlite_%'
        ORDER BY name
      ''').get();
      final remainingTables =
          tableRows.map((row) => row.read<String>('name')).toSet();
      final childrenByParent = <String, Set<String>>{};

      for (final tableName in remainingTables) {
        final quotedTable = _quoteIdentifier(tableName);
        final foreignKeys =
            await customSelect('PRAGMA foreign_key_list($quotedTable)').get();

        for (final foreignKey in foreignKeys) {
          final parentTable = foreignKey.read<String>('table');
          if (!remainingTables.contains(parentTable)) continue;

          if (parentTable == tableName) {
            final columnName = foreignKey.read<String>('from');
            final columnRows = await customSelect(
              'PRAGMA table_info($quotedTable)',
            ).get();
            final column = columnRows.firstWhere(
              (row) => row.read<String>('name') == columnName,
            );
            final isNullable = column.read<int>('notnull') == 0;
            final quotedColumn = _quoteIdentifier(columnName);
            final referenceCount = await customSelect(
              'SELECT COUNT(*) AS count FROM $quotedTable '
              'WHERE $quotedColumn IS NOT NULL',
            ).getSingle();
            if (referenceCount.read<int>('count') == 0) continue;

            if (!isNullable) {
              throw StateError(
                'Cannot clear "$tableName": its self-reference '
                '"$columnName" is not nullable.',
              );
            }

            await customStatement(
              'UPDATE $quotedTable SET $quotedColumn = NULL',
            );
            continue;
          }

          childrenByParent
              .putIfAbsent(parentTable, () => <String>{})
              .add(tableName);
        }
      }

      while (remainingTables.isNotEmpty) {
        final deletableTables = remainingTables.where((tableName) {
          final children = childrenByParent[tableName];
          return children == null || !children.any(remainingTables.contains);
        }).toList();

        if (deletableTables.isEmpty) {
          final cycle = remainingTables.toList()..sort();
          throw StateError(
            'Cannot clear database tables with circular dependencies: '
            '${cycle.join(', ')}.',
          );
        }

        for (final tableName in deletableTables) {
          await customStatement(
            'DELETE FROM ${_quoteIdentifier(tableName)}',
          );
          remainingTables.remove(tableName);
        }
      }
    });
  }

  String _quoteIdentifier(String identifier) {
    return '"${identifier.replaceAll('"', '""')}"';
  }
}
