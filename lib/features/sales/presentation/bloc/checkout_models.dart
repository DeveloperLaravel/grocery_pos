import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/checkout.dart';
part 'checkout_models.freezed.dart';

@freezed
sealed class CheckoutEvent with _$CheckoutEvent {
  const factory CheckoutEvent.load(int shiftId) = LoadCounter;
  const factory CheckoutEvent.change(int id, int delta) = ChangeQuantity;
  const factory CheckoutEvent.select(int? id, {@Default(false) bool refresh}) =
      SelectBuyer;
  const factory CheckoutEvent.amounts({
    String? discount,
    String? tax,
    String? tender,
  }) = ChangeAmounts;
  const factory CheckoutEvent.confirm(Checkout reviewed) = ConfirmCheckout;
}

@freezed
abstract class CheckoutState with _$CheckoutState {
  const factory CheckoutState({
    Checkout? draft,
    @Default(false) bool busy,
    String? error,
    int? saleId,
  }) = _CheckoutState;
}
