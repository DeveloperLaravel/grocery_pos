import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_barcode.dart';

part 'product_barcodes_state.freezed.dart';

@freezed
abstract class ProductBarcodesState with _$ProductBarcodesState {
  const factory ProductBarcodesState({
    @Default(false) bool isLoading,
    @Default(false) bool isSaving,
    @Default(false) bool isDeleting,
    @Default(false) bool isSearching,

    @Default([]) List<ProductBarcode> barcodes,

    ProductBarcode? selectedBarcode,

    String? errorMessage,
    String? successMessage,
  }) = _ProductBarcodesState;
}