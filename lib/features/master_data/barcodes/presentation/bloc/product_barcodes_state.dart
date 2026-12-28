import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/product_barcode.dart';

part 'product_barcodes_state.freezed.dart';

@freezed
abstract class ProductBarcodesState with _$ProductBarcodesState {
  const ProductBarcodesState._();
  List<ProductBarcode> get visible {
    if (this.query.trim().isEmpty) {
      return barcodes;
    }

    final query = this.query.trim().toLowerCase();

    return barcodes.where((barcode) {
      return barcode.barcode.toLowerCase().contains(query) ||
          barcode.barcodeType.toLowerCase().contains(query) ||
          (barcode.source ?? '').toLowerCase().contains(query);
    }).toList(growable: false);
  }

  const factory ProductBarcodesState({
    @Default('') String query,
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
