import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/counter_checkout.dart';
import 'checkout_models.dart';

@injectable
class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  final CounterCheckout checkout;
  CheckoutBloc(this.checkout) : super(const CheckoutState()) {
    on<CheckoutEvent>(
      _handle,
      transformer: (events, mapper) => events.asyncExpand(mapper),
    );
  }
  Future<void> _handle(CheckoutEvent event, Emitter<CheckoutState> emit) async {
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
