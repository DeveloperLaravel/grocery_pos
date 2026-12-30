import '../../domain/entities/journal_entry_line.dart';
import '../models/journal_entry_line_model.dart';

abstract final class JournalEntryLineMapper {
  static JournalEntryLineModel toModel(JournalEntryLine entity) =>
      JournalEntryLineModel(
        id: entity.id,
        journalEntryId: entity.journalEntryId,
        accountId: entity.accountId,
        lineNumber: entity.lineNumber,
        description: entity.description,
        debitAmount: entity.debitAmount,
        creditAmount: entity.creditAmount,
        partyType: entity.partyType,
        partyId: entity.partyId,
        costCenterId: entity.costCenterId,
        createdAt: entity.createdAt,
      );
  static JournalEntryLine toEntity(JournalEntryLineModel model) =>
      JournalEntryLine(
        id: model.id,
        journalEntryId: model.journalEntryId,
        accountId: model.accountId,
        lineNumber: model.lineNumber,
        description: model.description,
        debitAmount: model.debitAmount,
        creditAmount: model.creditAmount,
        partyType: model.partyType,
        partyId: model.partyId,
        costCenterId: model.costCenterId,
        createdAt: model.createdAt,
      );
}
