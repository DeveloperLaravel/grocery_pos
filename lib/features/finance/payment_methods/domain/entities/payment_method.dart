
import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_method.freezed.dart';

enum PaymentMethodType {
  cash,
  card,
  bankTransfer,
  cheque,
  wallet,
  other,
}

@freezed
abstract class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod({
    required int id,
    required String name,
    required String code,
    String? description,
    @Default(PaymentMethodType.cash) PaymentMethodType type,
    String? accountName,
    String? accountNumber,
    String? bankName,
    @Default(false) bool isDefault,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PaymentMethod;
}
