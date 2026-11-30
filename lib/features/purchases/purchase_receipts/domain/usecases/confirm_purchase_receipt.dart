
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_receipt.dart';
import '../repositories/purchase_receipts_repository.dart';

@lazySingleton
class ConfirmPurchaseReceipt {
  final PurchaseReceiptRepository _repository;

  ConfirmPurchaseReceipt(this._repository);

  Future<Either<String, PurchaseReceipt>> call(
    int receiptId,
  ) {
    return _repository.confirmPurchaseReceipt(receiptId);
  }
}
