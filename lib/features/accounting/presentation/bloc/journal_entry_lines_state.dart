import '../../domain/entities/journal_review.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/journal_entry_line.dart';

part 'journal_entry_lines_state.freezed.dart';

@freezed
sealed class JournalEntryLinesState with _$JournalEntryLinesState {
  const factory JournalEntryLinesState.initial() = JournalEntryLinesInitial;

  const factory JournalEntryLinesState.loading() = JournalEntryLinesLoading;

  const factory JournalEntryLinesState.loaded(List<JournalEntryLine> lines) =
      JournalEntryLinesLoaded;

  const factory JournalEntryLinesState.totalDebitLoaded(int total) =
      JournalEntryLinesTotalDebitLoaded;

  const factory JournalEntryLinesState.totalCreditLoaded(int total) =
      JournalEntryLinesTotalCreditLoaded;

  const factory JournalEntryLinesState.success({required String message}) =
      JournalEntryLinesSuccess;

  const factory JournalEntryLinesState.error(String message) =
      JournalEntryLinesError;
}

extension LoadedJournalReview on JournalEntryLinesLoaded {
  JournalReview get review => JournalReview.of(lines);
}
