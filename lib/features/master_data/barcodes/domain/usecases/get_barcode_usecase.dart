import 'package:injectable/injectable.dart';

import '../entities/product_barcode.dart';
import '../repositories/product_barcode_repository.dart';


@lazySingleton
class GetBarcodeUseCase {
  final ProductBarcodeRepository repository;

  GetBarcodeUseCase(this.repository);

  Future<ProductBarcode?> call(String barcode) {
    return repository.getBarcode(barcode);
  }
}