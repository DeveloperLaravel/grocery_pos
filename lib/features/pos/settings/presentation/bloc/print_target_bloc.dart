import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/resolve_print_target.dart';

enum PrintRequest { load }

sealed class PrintTargetState {
  const PrintTargetState();
}

final class FindingTerminal extends PrintTargetState {
  const FindingTerminal();
}

final class LookupFailed extends PrintTargetState {
  const LookupFailed();
}

final class TargetsReady extends PrintTargetState {
  final PrintTargets targets;
  const TargetsReady(this.targets);
}

class PrintTargetBloc extends Bloc<PrintRequest, PrintTargetState> {
  PrintTargetBloc(ResolvePrintTarget resolve) : super(const FindingTerminal()) {
    on<PrintRequest>((event, emit) async {
      emit(const FindingTerminal());
      try {
        final targets = await resolve();
        if (!emit.isDone) {
          emit(TargetsReady(targets));
        }
      } catch (_) {
        if (!emit.isDone) {
          emit(const LookupFailed());
        }
      }
    });
  }
}
