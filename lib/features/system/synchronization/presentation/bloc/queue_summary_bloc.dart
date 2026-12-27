import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/sync_queue_usecases.dart';
import 'queue_summary_state.dart';

class RefreshQueue {
  const RefreshQueue();
}

@injectable
class QueueSummaryBloc extends Bloc<RefreshQueue, QueueSummaryState> {
  QueueSummaryBloc(ReadQueueSummary read) : super(const QueueSummaryState()) {
    on<RefreshQueue>((event, emit) async {
      if (state.loading) return;
      emit(state.copyWith(loading: true, failed: false));
      try {
        emit(QueueSummaryState(value: await read()));
      } catch (_) {
        emit(state.copyWith(loading: false, failed: true));
      }
    });
  }
}
