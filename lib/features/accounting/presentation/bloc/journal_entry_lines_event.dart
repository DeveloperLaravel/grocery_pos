
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/journal_entry_line.dart';


part 'journal_entry_lines_event.freezed.dart';

@freezed
sealed class JournalEntryLinesEvent
    with _$JournalEntryLinesEvent {
  const factory JournalEntryLinesEvent.load(int entryId) =
      JournalEntryLinesLoadRequested;

  const factory JournalEntryLinesEvent.watch(int entryId) =
      JournalEntryLinesWatchRequested;

  const factory JournalEntryLinesEvent.watchData(
    List<JournalEntryLine> lines,
  ) = JournalEntryLinesWatchDataReceived;

  const factory JournalEntryLinesEvent.watchError(
    String message,
  ) = JournalEntryLinesWatchErrorReceived;

  const factory JournalEntryLinesEvent.insert(
    JournalEntryLine line,
  ) = JournalEntryLineInsertRequested;

  const factory JournalEntryLinesEvent.insertMultiple(
    List<JournalEntryLine> lines,
  ) = JournalEntryLinesInsertMultipleRequested;

  const factory JournalEntryLinesEvent.delete(int entryId) =
      JournalEntryLinesDeleteRequested;

  const factory JournalEntryLinesEvent.getTotalDebit(int entryId) =
      JournalEntryLinesGetTotalDebitRequested;

  const factory JournalEntryLinesEvent.getTotalCredit(int entryId) =
      JournalEntryLinesGetTotalCreditRequested;
}
