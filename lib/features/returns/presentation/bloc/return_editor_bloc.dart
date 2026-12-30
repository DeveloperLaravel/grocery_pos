import '../../domain/usecases/return_line_input.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/utils/return_plan.dart';
import '../../domain/usecases/returns_workflow_usecases.dart';
part 'return_editor_bloc.freezed.dart';

@freezed
sealed class ReturnEditorEvent with _$ReturnEditorEvent {
  const factory ReturnEditorEvent.recent() = _Recent;
  const factory ReturnEditorEvent.lookup(String invoice) = _Lookup;
  const factory ReturnEditorEvent.all(bool select) = _All;
  const factory ReturnEditorEvent.change(int id, ReturnChoice? choice) =
      _Change;
  const factory ReturnEditorEvent.save(String reason) = _Save;
}

@freezed
abstract class ReturnEditorState with _$ReturnEditorState {
  const factory ReturnEditorState({
    @Default([]) List<InvoiceOption> invoices,
    ReturnPlan? plan,
    @Default({}) Map<int, ReturnChoice> choices,
    @Default(false) bool busy,
    @Default(false) bool saving,
    String? error,
    int? saved,
  }) = _ReturnEditorState;
}

@injectable
class ReturnEditorBloc extends Bloc<ReturnEditorEvent, ReturnEditorState> {
  ReturnEditorBloc(DraftInvoiceReturn workflow)
    : super(const ReturnEditorState()) {
    on<_Recent>((event, emit) async {
      if (state.busy) return;
      emit(const ReturnEditorState(busy: true));
      final result = await workflow.recent().run();
      result.match(
        (e) => emit(ReturnEditorState(error: e)),
        (rows) => emit(ReturnEditorState(invoices: rows)),
      );
    });
    on<_Lookup>((event, emit) async {
      if (state.busy) return;
      if (event.invoice.trim().isEmpty) {
        emit(state.copyWith(error: 'أدخل رقم الفاتورة أو اخترها من القائمة'));
        return;
      }
      emit(state.copyWith(busy: true, error: null));
      final result = await workflow.preview(event.invoice).run();
      result.match(
        (e) => emit(state.copyWith(busy: false, error: e)),
        (plan) => emit(ReturnEditorState(plan: plan)),
      );
    });
    on<_All>((event, emit) {
      final plan = state.plan;
      if (state.busy || plan == null) return;
      _change(emit, {
        if (event.select)
          for (final l in plan.lines)
            l.id: l.selectQuantity(l.available, state.choices[l.id]),
      });
    });
    on<_Change>((event, emit) {
      if (state.busy || state.plan == null) return;
      final next = Map<int, ReturnChoice>.of(state.choices);
      if (event.choice == null) {
        next.remove(event.id);
      } else {
        next[event.id] = event.choice!;
      }
      _change(emit, next);
    });
    on<_Save>((event, emit) async {
      final plan = state.plan;
      if (state.busy ||
          plan == null ||
          state.choices.isEmpty ||
          state.saved != null) {
        return;
      }
      emit(state.copyWith(busy: true, saving: true, error: null));
      final result = await workflow
          .save(plan, state.choices, event.reason)
          .run();
      result.match(
        (e) => emit(state.copyWith(busy: false, saving: false, error: e)),
        (id) => emit(state.copyWith(saved: id, busy: false, saving: false)),
      );
    });
  }
  void _change(Emitter<ReturnEditorState> emit, Map<int, ReturnChoice> next) {
    try {
      state.plan!.summary(next);
      emit(state.copyWith(choices: next, error: null));
    } on StateError catch (e) {
      emit(state.copyWith(error: e.message));
    } on ArgumentError {
      emit(state.copyWith(error: 'راجع دقة الكمية'));
    }
  }
}

extension ReturnDraftDisplay on ReturnEditorState {
  ({int total, int offset, int refund})? get totals => plan?.summary(choices);
  bool get canSave =>
      !busy && saved == null && choices.isNotEmpty && (totals?.total ?? 0) > 0;
}
