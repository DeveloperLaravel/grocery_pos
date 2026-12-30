import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../models/journal_entry_line_model.dart';

abstract final class JournalEntryLineStorageMapper {
  static JournalEntryLineModel read(JournalEntryLineDb row) =>
      JournalEntryLineModel(
        id: row.id,
        journalEntryId: row.journalEntryId,
        accountId: row.accountId,
        lineNumber: row.lineNumber,
        description: row.description,
        debitAmount: row.debitAmount,
        creditAmount: row.creditAmount,
        partyType: row.partyType,
        partyId: row.partyId,
        costCenterId: row.costCenterId,
        createdAt: row.createdAt,
      );
  static JournalEntryLinesCompanion write(JournalEntryLineModel model) {
    return JournalEntryLinesCompanion(
      journalEntryId: Value(model.journalEntryId),
      accountId: Value(model.accountId),
      lineNumber: Value(model.lineNumber),
      description: Value(model.description),
      debitAmount: Value(model.debitAmount),
      creditAmount: Value(model.creditAmount),
      partyType: Value(model.partyType),
      partyId: Value(model.partyId),
      costCenterId: Value(model.costCenterId),
      createdAt: Value(model.createdAt),
    );
  }
}
