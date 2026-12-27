import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/repositories/system_repository.dart';
part 'queue_summary_state.freezed.dart';

@freezed
abstract class QueueSummaryState with _$QueueSummaryState {
  const factory QueueSummaryState({
    QueueSummary? value,
    @Default(false) bool loading,
    @Default(false) bool failed,
  }) = _QueueSummaryState;
}
