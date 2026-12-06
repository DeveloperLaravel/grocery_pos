
import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/journal_entry_line.dart';

class JournalEntryLineMapper {
  static JournalEntryLine fromDb(
    JournalEntryLineDb db,
  ) {
    return JournalEntryLine(
      id: db.id,
      journalEntryId: db.journalEntryId,
      accountId: db.accountId,
      lineNumber: db.lineNumber,
      description: db.description,
      debitAmount: db.debitAmount,
      creditAmount: db.creditAmount,
      partyType: db.partyType,
      partyId: db.partyId,
      costCenterId: db.costCenterId,
      createdAt: db.createdAt,
    );
  }

  static JournalEntryLinesCompanion toCompanion(
    JournalEntryLine entity,
  ) {
    return JournalEntryLinesCompanion(
      journalEntryId: Value(entity.journalEntryId),
      accountId: Value(entity.accountId),
      lineNumber: Value(entity.lineNumber),
      description: Value(entity.description),
      debitAmount: Value(entity.debitAmount),
      creditAmount: Value(entity.creditAmount),
      partyType: Value(entity.partyType),
      partyId: Value(entity.partyId),
      costCenterId: Value(entity.costCenterId),
      createdAt: Value(entity.createdAt),
    );
  }
}
