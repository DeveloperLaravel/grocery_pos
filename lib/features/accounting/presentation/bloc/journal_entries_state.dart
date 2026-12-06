
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/journal_entry.dart';


part 'journal_entries_state.freezed.dart';

@freezed
sealed class JournalEntriesState with _$JournalEntriesState {
  const factory JournalEntriesState.initial() =
      JournalEntriesInitial;

  const factory JournalEntriesState.loading() =
      JournalEntriesLoading;

  const factory JournalEntriesState.loaded(
    List<JournalEntry> entries,
  ) = JournalEntriesLoaded;

  const factory JournalEntriesState.entryLoaded(
    JournalEntry? entry,
  ) = JournalEntryDetailsLoaded;

  const factory JournalEntriesState.success({
    required String message,
  }) = JournalEntriesSuccess;

  const factory JournalEntriesState.error(
    String message,
  ) = JournalEntriesError;
}
