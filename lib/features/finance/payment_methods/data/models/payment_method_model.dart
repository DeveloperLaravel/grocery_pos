
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/payment_method.dart';

part 'payment_method_model.freezed.dart';
part 'payment_method_model.g.dart';

@freezed
abstract class PaymentMethodModel with _$PaymentMethodModel {
  const factory PaymentMethodModel({
    required int id,
    required String name,
    required String code,
    String? description,
    @Default('cash') String type,
    String? accountName,
    String? accountNumber,
    String? bankName,
    @Default(false) bool isDefault,
    @Default(true) bool isActive,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PaymentMethodModel;

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodModelFromJson(json);
}
