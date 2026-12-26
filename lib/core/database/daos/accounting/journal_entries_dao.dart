import '../../../utils/sale_posting.dart';
import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../app_database.dart';
import '../../tables/accounting/journal_entries_table.dart';

part 'journal_entries_dao.g.dart';

@DriftAccessor(tables: [JournalEntries])
@lazySingleton
class JournalEntriesDao extends DatabaseAccessor<AppDatabase>
    with _$JournalEntriesDaoMixin {
  JournalEntriesDao(super.db);

  /// Positive balances debit the account. Negative balances credit it.
  Future<int?> postTrade({
    required String number,
    required String source,
    required int sourceId,
    required String description,
    required DateTime date,
    required Map<TradeAccount, int> amounts,
  }) =>
      transaction(() async {
        final db = attachedDatabase;
        final lines = <PostingLine>[];
        for (final pair in amounts.entries) {
          if (pair.value == 0) continue;
          final role = pair.key;
          final normal =
              {'asset', 'expense'}.contains(role.type) ? 'debit' : 'credit';
          final existing = await (db.select(db.accounts)
                ..where((a) => a.code.equals(role.code)))
              .getSingleOrNull();
          if (existing != null &&
              (!existing.isActive ||
                  existing.isGroup ||
                  !existing.allowPosting ||
                  existing.accountType != role.type ||
                  existing.normalBalance != normal)) {
            throw StateError('راجع حساب الترحيل ${role.code}');
          }
          final id = existing?.id ??
              await db.into(db.accounts).insert(AccountsCompanion.insert(
                  code: role.code,
                  name: role.label,
                  accountType: Value(role.type),
                  normalBalance: Value(normal)));
          lines.add((
            accountId: id,
            debit: pair.value > 0 ? pair.value : 0,
            credit: pair.value < 0 ? -pair.value : 0
          ));
        }
        if (lines.isEmpty) return null;
        final total = checkJournal(lines);
        final entry = await into(journalEntries).insert(
            JournalEntriesCompanion.insert(
                entryNumber: number,
                entryDate: date,
                description: description,
                sourceType: Value(source),
                sourceId: Value(sourceId),
                status: const Value('posted'),
                totalDebit: Value(total),
                totalCredit: Value(total),
                postedAt: Value(DateTime.now().toUtc())));
        for (final (index, line) in lines.indexed) {
          await db.into(db.journalEntryLines).insert(
              JournalEntryLinesCompanion.insert(
                  journalEntryId: entry,
                  accountId: line.accountId,
                  lineNumber: Value(index + 1),
                  debitAmount: Value(line.debit),
                  creditAmount: Value(line.credit)));
        }
        await db.auditLogsDao.logAction(
            action: 'journal.posted',
            entityType: 'journal_entry',
            entityId: '$entry',
            metadata: {'reference': number, 'millimes': total});
        return entry;
      });

  // Insert Draft
  Future<int> insertEntry(JournalEntriesCompanion entry) {
    _draftOnly(entry);
    return into(journalEntries).insert(entry);
  }

  // Update Draft
  Future<bool> updateEntry(
    int id,
    JournalEntriesCompanion entry,
  ) async {
    _draftOnly(entry);
    return (update(journalEntries)
          ..where(
            (t) => t.id.equals(id) & t.status.equals('draft'),
          ))
        .write(
          entry.copyWith(
            updatedAt: Value(DateTime.now()),
          ),
        )
        .then((rows) => rows > 0);
  }

  // Get All
  Future<List<JournalEntryDb>> getAllEntries() {
    return (select(journalEntries)
          ..orderBy([
            (t) => OrderingTerm.desc(t.entryDate),
          ]))
        .get();
  }

  // Watch All
  Stream<List<JournalEntryDb>> watchAllEntries() {
    return (select(journalEntries)
          ..orderBy([
            (t) => OrderingTerm.desc(t.entryDate),
          ]))
        .watch();
  }

  // Get By ID
  Future<JournalEntryDb?> getEntryById(int id) {
    return (select(journalEntries)..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  // Get By Number
  Future<JournalEntryDb?> getEntryByNumber(String number) {
    return (select(journalEntries)..where((t) => t.entryNumber.equals(number)))
        .getSingleOrNull();
  }

  // Get By Status
  Future<List<JournalEntryDb>> getEntriesByStatus(
    String status,
  ) {
    return (select(journalEntries)
          ..where((t) => t.status.equals(status))
          ..orderBy([
            (t) => OrderingTerm.desc(t.entryDate),
          ]))
        .get();
  }

  // Get By Date Range
  Future<List<JournalEntryDb>> getEntriesByDateRange(
    DateTime from,
    DateTime to,
  ) {
    return (select(journalEntries)
          ..where(
            (t) =>
                t.entryDate.isBiggerOrEqualValue(from) &
                t.entryDate.isSmallerOrEqualValue(to),
          )
          ..orderBy([
            (t) => OrderingTerm.desc(t.entryDate),
          ]))
        .get();
  }

  // Delete Draft Only
  Future<int> deleteDraft(int id) {
    return (delete(journalEntries)
          ..where(
            (t) => t.id.equals(id) & t.status.equals('draft'),
          ))
        .go();
  }

  void _draftOnly(JournalEntriesCompanion entry) {
    if ((entry.status.present && entry.status.value != 'draft') ||
        (entry.isReversal.present && entry.isReversal.value) ||
        (entry.reversedEntryId.present &&
            entry.reversedEntryId.value != null)) {
      throw StateError('لا يجوز اعتماد أو عكس القيد بتعديل مباشر');
    }
  }

  Future<int> changePosting(int id,
          {required bool reverse, required String reason}) =>
      transaction(() async {
        final db = attachedDatabase;
        final original = await getEntryById(id);
        final expected = reverse ? 'posted' : 'draft';
        if (original == null ||
            original.status != expected ||
            original.isReversal ||
            original.sourceType != 'manual' ||
            original.sourceId != null) {
          throw StateError('هذه العملية للقيود اليدوية المستقلة فقط');
        }
        final lines = await db.journalEntryLinesDao.getLinesByEntry(id);
        final total = checkJournal(lines
            .map((line) => (
                  accountId: line.accountId,
                  debit: line.debitAmount,
                  credit: line.creditAmount,
                ))
            .toList());
        final ids = lines.map((line) => line.accountId).toSet();
        final allowed = await (db.select(db.accounts)
              ..where((t) =>
                  t.id.isIn(ids) &
                  t.isActive.equals(true) &
                  t.isGroup.equals(false) &
                  t.allowPosting.equals(true)))
            .get();
        if (allowed.length != ids.length) throw StateError('راجع حسابات القيد');
        final now = DateTime.now().toUtc();
        if (reverse &&
            (reason.trim().isEmpty ||
                total != original.totalDebit ||
                total != original.totalCredit)) {
          throw StateError('راجع المبلغ وسبب العكس');
        }
        final changed = await (update(journalEntries)
              ..where((e) => e.id.equals(id) & e.status.equals(expected)))
            .write(JournalEntriesCompanion(
          status: Value(reverse ? 'reversed' : 'posted'),
          totalDebit: Value(total),
          totalCredit: Value(total),
          postedAt: reverse ? const Value.absent() : Value(now),
          updatedAt: Value(now),
        ));
        if (changed != 1) throw StateError('تغير القيد أثناء الحفظ');
        var result = id;
        if (reverse) {
          result =
              await into(journalEntries).insert(JournalEntriesCompanion.insert(
            entryNumber: 'REV-$id',
            entryDate: now,
            description: reason.trim(),
            referenceNumber: Value(original.entryNumber),
            status: const Value('posted'),
            reversedEntryId: Value(id),
            isReversal: const Value(true),
            postedAt: Value(now),
            totalDebit: Value(total),
            totalCredit: Value(total),
          ));
          for (final line in lines) {
            await db
                .into(db.journalEntryLines)
                .insert(JournalEntryLinesCompanion.insert(
                  journalEntryId: result,
                  accountId: line.accountId,
                  lineNumber: Value(line.lineNumber),
                  debitAmount: Value(line.creditAmount),
                  creditAmount: Value(line.debitAmount),
                  partyId: Value(line.partyId),
                  partyType: Value(line.partyType),
                  costCenterId: Value(line.costCenterId),
                  description: Value(line.description),
                ));
          }
        }
        await db.auditLogsDao.logAction(
          action: reverse ? 'journal.reversed' : 'journal.posted',
          entityType: 'journal_entry',
          entityId: '$id',
          metadata: {
            'entryId': result,
            'millimes': total,
            'reason': reason.trim()
          },
        );
        return result;
      });
}
