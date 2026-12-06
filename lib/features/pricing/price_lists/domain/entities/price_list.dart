
import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_list.freezed.dart';

@freezed
abstract class PriceList with _$PriceList {
  const factory PriceList({
    required int id,
    required String name,
    String? code,
    String? description,
    @Default('retail') String listType,
    int? customerId,
    @Default(false) bool isDefault,
    @Default(true) bool isActive,
    DateTime? startsAt,
    DateTime? endsAt,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PriceList;
}
