
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sale_tax.dart';


part 'sale_taxes_state.freezed.dart';

@freezed
abstract class SaleTaxesState with _$SaleTaxesState {
  const factory SaleTaxesState({
    @Default([]) List<SaleTax> taxes,
    @Default([]) List<SaleTax> productTaxes,
    SaleTax? selectedTax,
    @Default(0.0) double totalTax,
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isWatching,
    String? errorMessage,
    String? successMessage,
  }) = _SaleTaxesState;
}
