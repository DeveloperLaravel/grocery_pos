import 'package:injectable/injectable.dart';

import '../entities/product_barcode.dart';
import '../repositories/product_barcode_repository.dart';


@lazySingleton
class GetProductBarcodesUseCase {
  final ProductBarcodeRepository repository;

  GetProductBarcodesUseCase(this.repository);

  Future<List<ProductBarcode>> call(int productId) {
    return repository.getProductBarcodes(productId);
  }
}