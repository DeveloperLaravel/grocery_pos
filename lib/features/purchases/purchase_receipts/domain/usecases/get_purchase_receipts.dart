
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/purchase_receipt.dart';
import '../repositories/purchase_receipts_repository.dart';

@lazySingleton
class GetPurchaseReceipts {
  final PurchaseReceiptRepository _repository;

  GetPurchaseReceipts(this._repository);

  Future<Either<String, List<PurchaseReceipt>>> call() {
    return _repository.getPurchaseReceipts();
  }

  Stream<List<PurchaseReceipt>> watch() {
    return _repository.watchPurchaseReceipts();
  }

  Future<Either<String, List<PurchaseReceipt>>> byPurchaseOrder(
    int purchaseOrderId,
  ) {
    return _repository.getReceiptsByPurchaseOrder(
      purchaseOrderId,
    );
  }

  Stream<List<PurchaseReceipt>> watchByPurchaseOrder(
    int purchaseOrderId,
  ) {
    return _repository.watchReceiptsByPurchaseOrder(
      purchaseOrderId,
    );
  }
}
