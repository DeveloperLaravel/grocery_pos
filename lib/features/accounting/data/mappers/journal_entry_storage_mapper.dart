import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../models/journal_entry_model.dart';

abstract final class JournalEntryStorageMapper {
  static JournalEntryModel read(JournalEntryDb row) => JournalEntryModel(
    id: row.id,
    entryNumber: row.entryNumber,
    entryDate: row.entryDate,
    description: row.description,
    referenceNumber: row.referenceNumber,
    sourceType: row.sourceType,
    sourceId: row.sourceId,
    status: row.status,
    totalDebit: row.totalDebit,
    totalCredit: row.totalCredit,
    reversedEntryId: row.reversedEntryId,
    isReversal: row.isReversal,
    createdBy: row.createdBy,
    postedBy: row.postedBy,
    postedAt: row.postedAt,
    notes: row.notes,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );
  static JournalEntriesCompanion write(JournalEntryModel model) {
    return JournalEntriesCompanion(
      entryNumber: Value(model.entryNumber),
      entryDate: Value(model.entryDate),
      description: Value(model.description),
      referenceNumber: Value(model.referenceNumber),
      sourceType: Value(model.sourceType),
      sourceId: Value(model.sourceId),
      status: Value(model.status),
      totalDebit: Value(model.totalDebit),
      totalCredit: Value(model.totalCredit),
      reversedEntryId: Value(model.reversedEntryId),
      isReversal: Value(model.isReversal),
      createdBy: Value(model.createdBy),
      postedBy: Value(model.postedBy),
      postedAt: Value(model.postedAt),
      notes: Value(model.notes),
      createdAt: Value(model.createdAt),
      updatedAt: Value(model.updatedAt),
    );
  }
}
