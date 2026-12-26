import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/journal_entry.dart';

part 'journal_entries_event.freezed.dart';

@freezed
sealed class JournalEntriesEvent with _$JournalEntriesEvent {
  const factory JournalEntriesEvent.load() = JournalEntriesLoadRequested;

  const factory JournalEntriesEvent.watch() = JournalEntriesWatchRequested;

  const factory JournalEntriesEvent.watchData(
    List<JournalEntry> entries,
  ) = JournalEntriesWatchDataReceived;

  const factory JournalEntriesEvent.watchError(
    String message,
  ) = JournalEntriesWatchErrorReceived;

  const factory JournalEntriesEvent.getById(int id) =
      JournalEntryGetByIdRequested;

  const factory JournalEntriesEvent.getByNumber(String number) =
      JournalEntryGetByNumberRequested;

  const factory JournalEntriesEvent.getByStatus(String status) =
      JournalEntriesGetByStatusRequested;

  const factory JournalEntriesEvent.getByDateRange({
    required DateTime from,
    required DateTime to,
  }) = JournalEntriesGetByDateRangeRequested;

  const factory JournalEntriesEvent.insert(
    JournalEntry entry,
  ) = JournalEntryInsertRequested;

  const factory JournalEntriesEvent.update({
    required int id,
    required JournalEntry entry,
  }) = JournalEntryUpdateRequested;

  const factory JournalEntriesEvent.deleteDraft(int id) =
      JournalEntryDeleteDraftRequested;
  const factory JournalEntriesEvent.changePosting(
    int id,
    bool reverse,
    String reason,
  ) = ChangePostingRequested;
}
