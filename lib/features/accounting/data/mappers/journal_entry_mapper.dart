import '../../domain/entities/journal_entry.dart';
import '../models/journal_entry_model.dart';

abstract final class JournalEntryMapper {
  static JournalEntryModel toModel(JournalEntry entity) => JournalEntryModel(
    id: entity.id,
    entryNumber: entity.entryNumber,
    entryDate: entity.entryDate,
    description: entity.description,
    referenceNumber: entity.referenceNumber,
    sourceType: entity.sourceType,
    sourceId: entity.sourceId,
    status: entity.status,
    totalDebit: entity.totalDebit,
    totalCredit: entity.totalCredit,
    reversedEntryId: entity.reversedEntryId,
    isReversal: entity.isReversal,
    createdBy: entity.createdBy,
    postedBy: entity.postedBy,
    postedAt: entity.postedAt,
    notes: entity.notes,
    createdAt: entity.createdAt,
    updatedAt: entity.updatedAt,
  );
  static JournalEntry toEntity(JournalEntryModel model) => JournalEntry(
    id: model.id,
    entryNumber: model.entryNumber,
    entryDate: model.entryDate,
    description: model.description,
    referenceNumber: model.referenceNumber,
    sourceType: model.sourceType,
    sourceId: model.sourceId,
    status: model.status,
    totalDebit: model.totalDebit,
    totalCredit: model.totalCredit,
    reversedEntryId: model.reversedEntryId,
    isReversal: model.isReversal,
    createdBy: model.createdBy,
    postedBy: model.postedBy,
    postedAt: model.postedAt,
    notes: model.notes,
    createdAt: model.createdAt,
    updatedAt: model.updatedAt,
  );
}
