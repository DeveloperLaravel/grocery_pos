import 'package:injectable/injectable.dart';

import '../entities/product_barcode.dart';
import '../repositories/product_barcode_repository.dart';


@lazySingleton
class InsertProductBarcodeUseCase {
  final ProductBarcodeRepository repository;

  InsertProductBarcodeUseCase(this.repository);

  Future<int> call(ProductBarcode barcode) {
    return repository.insertProductBarcode(barcode);
  }
}