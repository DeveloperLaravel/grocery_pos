
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/payment_method.dart';

part 'payment_methods_event.freezed.dart';

@freezed
abstract class PaymentMethodsEvent with _$PaymentMethodsEvent {
  // LOAD
  const factory PaymentMethodsEvent.load() = LoadPaymentMethods;

  const factory PaymentMethodsEvent.loadById(int id) =
      LoadPaymentMethodById;

  const factory PaymentMethodsEvent.loadDefault() =
      LoadDefaultPaymentMethod;

  // WATCH
  const factory PaymentMethodsEvent.watchAll() =
      WatchAllPaymentMethodsEvent;

  const factory PaymentMethodsEvent.watchActive() =
      WatchActivePaymentMethodsEvent;
const factory PaymentMethodsEvent.watchResult(
  Either<String, List<PaymentMethod>> result,
) = WatchPaymentMethodsResultEvent;
  // CREATE / UPDATE
  const factory PaymentMethodsEvent.create(
    PaymentMethod method,
  ) = CreatePaymentMethodEvent;

  const factory PaymentMethodsEvent.update(
    PaymentMethod method,
  ) = UpdatePaymentMethodEvent;

  // SEARCH
  const factory PaymentMethodsEvent.search(String query) =
      SearchPaymentMethodsEvent;

  // DEFAULT
  const factory PaymentMethodsEvent.setDefault(int id) =
      SetDefaultPaymentMethodEvent;

  // ACTIVATE / DEACTIVATE
  const factory PaymentMethodsEvent.activate(int id) =
      ActivatePaymentMethodEvent;

  const factory PaymentMethodsEvent.deactivate(int id) =
      DeactivatePaymentMethodEvent;

  // DELETE
  const factory PaymentMethodsEvent.delete(int id) =
      DeletePaymentMethodEvent;

  // VALIDATION
  const factory PaymentMethodsEvent.checkCode({
    required String code,
    int? excludeId,
  }) = CheckPaymentMethodCodeEvent;

  // COUNT
  const factory PaymentMethodsEvent.count() =
      CountPaymentMethodsEvent;

  // RESET
  const factory PaymentMethodsEvent.resetMessage() =
      ResetPaymentMethodsMessageEvent;
}