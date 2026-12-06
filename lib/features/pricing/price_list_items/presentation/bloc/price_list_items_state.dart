
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/price_list_item.dart';

part 'price_list_items_state.freezed.dart';

enum PriceListItemsStatus {
  initial,
  loading,
  loaded,
  failure,
}

@freezed
abstract class PriceListItemsState with _$PriceListItemsState {
  const factory PriceListItemsState({
    @Default(PriceListItemsStatus.initial)
    PriceListItemsStatus status,

    @Default([])
    List<PriceListItem> items,

    PriceListItem? selectedItem,

    PriceListItem? applicablePrice,

    @Default(false)
    bool isSubmitting,

    @Default(false)
    bool isChecking,

    bool? exists,

    String? errorMessage,

    String? successMessage,
  }) = _PriceListItemsState;

  const PriceListItemsState._();

  bool get isLoading => status == PriceListItemsStatus.loading;

  bool get hasError => errorMessage != null;

  bool get hasData => items.isNotEmpty;
}
