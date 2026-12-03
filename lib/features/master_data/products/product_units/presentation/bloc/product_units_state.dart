
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_unit.dart';

part 'product_units_state.freezed.dart';

@freezed
abstract class ProductUnitsState with _$ProductUnitsState {
  const factory ProductUnitsState({
    @Default([]) List<ProductUnit> units,

    @Default(false) bool isLoading,

    @Default(false) bool isSaving,

    @Default(false) bool isWatching,

    @Default(false) bool isDeleting,

    int? productId,

    ProductUnit? selectedUnit,

    String? errorMessage,

    String? successMessage,
  }) = _ProductUnitsState;

  factory ProductUnitsState.initial() =>
      const ProductUnitsState();
}
