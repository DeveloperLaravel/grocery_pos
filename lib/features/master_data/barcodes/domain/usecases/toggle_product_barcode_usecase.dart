import 'package:injectable/injectable.dart';

import '../repositories/product_barcode_repository.dart';


@lazySingleton
class ToggleProductBarcodeUseCase {
  final ProductBarcodeRepository repository;

  ToggleProductBarcodeUseCase(this.repository);

  Future<bool> call({
    required int id,
    required bool isActive,
  }) {
    return repository.toggleProductBarcode(
      id: id,
      isActive: isActive,
    );
  }
}