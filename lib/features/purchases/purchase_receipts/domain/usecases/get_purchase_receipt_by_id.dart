
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_receipt.dart';
import '../repositories/purchase_receipts_repository.dart';

@lazySingleton
class GetPurchaseReceiptById {
  final PurchaseReceiptRepository _repository;

  GetPurchaseReceiptById(this._repository);

  Future<Either<String, PurchaseReceipt>> call(int id) {
    return _repository.getPurchaseReceiptById(id);
  }
}
