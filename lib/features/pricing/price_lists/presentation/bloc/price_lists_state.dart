
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/price_list.dart';

part 'price_lists_state.freezed.dart';

enum PriceListsStatus {
  initial,
  loading,
  loaded,
  failure,
}

@freezed
abstract class PriceListsState with _$PriceListsState {
  const factory PriceListsState({
    @Default(PriceListsStatus.initial)
    PriceListsStatus status,

    @Default([])
    List<PriceList> priceLists,

    PriceList? selectedPriceList,

    PriceList? defaultPriceList,

    @Default([])
    List<PriceList> searchResults,

    @Default(false)
    bool isSearching,

    @Default(false)
    bool isSubmitting,

    String? errorMessage,

    String? successMessage,
  }) = _PriceListsState;

  const PriceListsState._();

  bool get isLoading => status == PriceListsStatus.loading;

  bool get hasError => errorMessage != null;

  bool get hasData => priceLists.isNotEmpty;
}
