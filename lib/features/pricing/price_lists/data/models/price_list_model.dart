
import 'package:freezed_annotation/freezed_annotation.dart';

part 'price_list_model.freezed.dart';

@freezed
abstract class PriceListModel with _$PriceListModel {
  const factory PriceListModel({
    required int id,
    required String name,
    String? code,
    String? description,
    required String listType,
    int? customerId,
    required bool isDefault,
    required bool isActive,
    DateTime? startsAt,
    DateTime? endsAt,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _PriceListModel;
}
