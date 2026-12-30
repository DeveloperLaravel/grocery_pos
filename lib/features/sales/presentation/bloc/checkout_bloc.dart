import 'dart:async';
import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/counter_checkout.dart';
import 'checkout_models.dart';

typedef ScanFeedback = ({int id, String code, bool askQuantity});

@injectable
class CheckoutBloc extends Bloc<CounterAction, CheckoutState> {
  final CounterCheckout checkout;
  CheckoutBloc(this.checkout) : super(const CheckoutState()) {
    on<CounterAction>(
      _handle,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }
  final _feedback = StreamController<ScanFeedback>.broadcast();
  Stream<ScanFeedback> get scans => _feedback.stream;
  @override
  Future<void> close() async {
    await super.close();
    await _feedback.close();
  }

  Future<void> _handle(CounterAction event, Emitter<CheckoutState> emit) async {
    if (state.saleId != null) return;
    try {
      final draft = state.draft;
      if (event is LoadCounter) {
        emit(const CheckoutState(busy: true));
        emit(CheckoutState(draft: await checkout.start(event.shiftId)));
        return;
      }
      if (draft == null) return;
      switch (event) {
        case ScanBarcode(:final code, :final quantity):
          final key = checkout.resolveBarcode(draft, code);
          if (draft.requiresQuantity(key) && quantity == null) {
            _feedback.add((id: key, code: code, askQuantity: true));
            return;
          }
          if (quantity != null &&
              (!quantity.isFinite ||
                  quantity <= 0 ||
                  !draft.requiresQuantity(key))) {
            throw StateError('راجع كمية الصنف');
          }
          final next = draft.change(key, quantity ?? 1);
          emit(CheckoutState(draft: next));
          _feedback.add((id: key, code: code, askQuantity: false));
          return;
        case ChangeQuantity(:final id, :final delta):
          emit(CheckoutState(draft: draft.change(id, delta)));
        case ChangeAmounts(:final tender, :final discount, :final tax):
          emit(
            CheckoutState(
              draft: draft.copyWith(
                tender: tender ?? draft.tender,
                discount: discount ?? draft.discount,
                tax: tax ?? draft.tax,
              ),
            ),
          );
        case SelectBuyer(:final id, :final refresh):
          if (refresh) emit(state.copyWith(busy: true, error: null));
          emit(
            CheckoutState(
              draft: await checkout.select(draft, id, refresh: refresh),
            ),
          );
        case ConfirmCheckout(:final reviewed):
          if (draft != reviewed) {
            throw StateError('تغيّرت السلة. راجع المبلغ مجددًا');
          }
          emit(state.copyWith(busy: true, error: null));
          final id = await checkout.confirm(draft);
          emit(state.copyWith(saleId: id, busy: false));
        case LoadCounter():
          return;
      }
    } catch (e) {
      if (state.error != null) emit(state.copyWith(error: null));
      emit(
        state.copyWith(
          error: e is StateError
              ? e.message
              : 'تعذر إتمام العملية. راجع بيانات البيع والمخزون.',
          busy: false,
        ),
      );
    }
  }
}
