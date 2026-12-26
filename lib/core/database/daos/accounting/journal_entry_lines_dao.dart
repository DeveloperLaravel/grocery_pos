import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/accounting/journal_entries_table.dart';
import '../../tables/accounting/journal_entry_lines_table.dart';

part 'journal_entry_lines_dao.g.dart';

@DriftAccessor(tables: [JournalEntries, JournalEntryLines])
@lazySingleton
class JournalEntryLinesDao extends DatabaseAccessor<AppDatabase>
    with _$JournalEntryLinesDaoMixin {
  JournalEntryLinesDao(super.db);

  // Insert Line
  Future<int> insertLine(
    JournalEntryLinesCompanion line,
  ) {
    return transaction(() async {
      await _draft(line.journalEntryId.value);
      return into(journalEntryLines).insert(line);
    });
  }

  // Insert Multiple Lines
  Future<void> insertLines(
    List<JournalEntryLinesCompanion> lines,
  ) async {
    await transaction(() async {
      for (final id in lines.map((line) => line.journalEntryId.value).toSet()) {
        await _draft(id);
      }
      await batch((batch) => batch.insertAll(journalEntryLines, lines));
    });
  }

  // Get Lines By Entry
  Future<List<JournalEntryLineDb>> getLinesByEntry(
    int entryId,
  ) {
    return (select(journalEntryLines)
          ..where(
            (t) => t.journalEntryId.equals(entryId),
          )
          ..orderBy([
            (t) => OrderingTerm.asc(t.lineNumber),
          ]))
        .get();
  }

  // Watch Lines
  Stream<List<JournalEntryLineDb>> watchLinesByEntry(
    int entryId,
  ) {
    return (select(journalEntryLines)
          ..where(
            (t) => t.journalEntryId.equals(entryId),
          )
          ..orderBy([
            (t) => OrderingTerm.asc(t.lineNumber),
          ]))
        .watch();
  }

  // Delete Lines Of Draft
  Future<void> _draft(int id) async {
    final row = await (select(journalEntries)..where((e) => e.id.equals(id)))
        .getSingleOrNull();
    if (row?.status != 'draft') throw StateError('تفاصيل القيد المعتمد محمية');
  }

  Future<int> deleteLinesByEntry(int entryId) => transaction(() async {
        await _draft(entryId);
        return (delete(journalEntryLines)
              ..where((l) => l.journalEntryId.equals(entryId)))
            .go();
      });

  Future<int> getTotalDebit(int entryId) async {
    final debitTotal = journalEntryLines.debitAmount.sum();
    final query = selectOnly(journalEntryLines)
      ..addColumns([
        debitTotal,
      ])
      ..where(
        journalEntryLines.journalEntryId.equals(entryId),
      );

    final result = await query.getSingle();
    return result.read(debitTotal) ?? 0;
  }

  // Calculate Total Credit
  Future<int> getTotalCredit(int entryId) async {
    final creditTotal = journalEntryLines.creditAmount.sum();
    final query = selectOnly(journalEntryLines)
      ..addColumns([
        creditTotal,
      ])
      ..where(
        journalEntryLines.journalEntryId.equals(entryId),
      );

    final result = await query.getSingle();
    return result.read(creditTotal) ?? 0;
  }
}
