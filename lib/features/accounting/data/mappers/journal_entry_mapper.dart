
import 'package:drift/drift.dart';

import '../../../../core/database/app_database.dart';
import '../../domain/entities/journal_entry.dart';

class JournalEntryMapper {
  static JournalEntry fromDb(JournalEntryDb db) {
    return JournalEntry(
      id: db.id,
      entryNumber: db.entryNumber,
      entryDate: db.entryDate,
      description: db.description,
      referenceNumber: db.referenceNumber,
      sourceType: db.sourceType,
      sourceId: db.sourceId,
      status: db.status,
      totalDebit: db.totalDebit,
      totalCredit: db.totalCredit,
      reversedEntryId: db.reversedEntryId,
      isReversal: db.isReversal,
      createdBy: db.createdBy,
      postedBy: db.postedBy,
      postedAt: db.postedAt,
      notes: db.notes,
      createdAt: db.createdAt,
      updatedAt: db.updatedAt,
    );
  }

  static JournalEntriesCompanion toCompanion(
    JournalEntry entity,
  ) {
    return JournalEntriesCompanion(
      entryNumber: Value(entity.entryNumber),
      entryDate: Value(entity.entryDate),
      description: Value(entity.description),
      referenceNumber: Value(entity.referenceNumber),
      sourceType: Value(entity.sourceType),
      sourceId: Value(entity.sourceId),
      status: Value(entity.status),
      totalDebit: Value(entity.totalDebit),
      totalCredit: Value(entity.totalCredit),
      reversedEntryId: Value(entity.reversedEntryId),
      isReversal: Value(entity.isReversal),
      createdBy: Value(entity.createdBy),
      postedBy: Value(entity.postedBy),
      postedAt: Value(entity.postedAt),
      notes: Value(entity.notes),
      createdAt: Value(entity.createdAt),
      updatedAt: Value(entity.updatedAt),
    );
  }
}
