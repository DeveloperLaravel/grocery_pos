import 'package:injectable/injectable.dart';

import '../entities/product_barcode.dart';
import '../repositories/product_barcode_repository.dart';


@lazySingleton
class UpdateProductBarcodeUseCase {
  final ProductBarcodeRepository repository;

  UpdateProductBarcodeUseCase(this.repository);

  Future<bool> call(ProductBarcode barcode) {
    return repository.updateProductBarcode(barcode);
  }
}