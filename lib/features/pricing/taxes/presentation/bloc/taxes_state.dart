
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/tax.dart';

part 'taxes_state.freezed.dart';

@freezed
abstract class TaxesState with _$TaxesState {
  const factory TaxesState({
    @Default([]) List<Tax> taxes,

    Tax? selectedTax,

    @Default(false) bool isLoading,

    @Default(false) bool isWatching,

    String? errorMessage,

    String? successMessage,
  }) = _TaxesState;
}