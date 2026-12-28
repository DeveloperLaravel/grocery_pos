import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/purchase_receipt.dart';
import '../../domain/entities/purchase_receipt_item.dart';
import '../../domain/repositories/purchase_receipts_repository.dart';
import '../datasources/purchase_receipts_local_datasource.dart';
import '../mappers/purchase_receipt_mapper.dart';

@LazySingleton(as: PurchaseReceiptRepository)
class PurchaseReceiptRepositoryImpl implements PurchaseReceiptRepository {
  final PurchaseReceiptsLocalDataSource _localDataSource;
  final PurchaseReceiptMapper _mapper;

  PurchaseReceiptRepositoryImpl(
    this._localDataSource,
  ) : _mapper = const PurchaseReceiptMapper();

  // =========================================================
  // CREATE RECEIPT
  // =========================================================

  @override
  Future<Either<String, int>> createPurchaseReceipt({
    required PurchaseReceipt receipt,
    required List<PurchaseReceiptItem> items,
  }) async {
    try {
      final id = await _localDataSource.createPurchaseReceipt(
        receipt: receipt,
        items: items,
      );

      return Right(id);
    } catch (e) {
      return Left(_getErrorMessage(e));
    }
  }

  // =========================================================
  // RECEIVE PURCHASE ITEMS
  // =========================================================

  @override
  Future<Either<String, Unit>> receivePurchaseItems({
    required int receiptId,
    required List<PurchaseReceiptItem> items,
  }) async {
    try {
      await _localDataSource.receivePurchaseItems(
        receiptId: receiptId,
        items: items,
      );

      return const Right(unit);
    } catch (e) {
      return Left(_getErrorMessage(e));
    }
  }

  // =========================================================
  // GET ALL
  // =========================================================
  @override
  Future<Either<String, PurchaseReceipt>> confirmPurchaseReceipt(
    int receiptId,
  ) async {
    try {
      if (receiptId <= 0) {
        return const Left('رقم سند الاستلام غير صحيح.');
      }

      final model = await _localDataSource.confirmPurchaseReceipt(
        receiptId,
      );

      if (model == null) {
        return const Left('تعذر العثور على سند الاستلام بعد التأكيد.');
      }

      return Right(_mapper.toEntity(model));
    } catch (e) {
      return Left(_getErrorMessage(e));
    }
  }

  @override
  Future<Either<String, List<PurchaseReceipt>>> getPurchaseReceipts() async {
    try {
      final models = await _localDataSource.getPurchaseReceipts();

      return Right(_mapper.toEntities(models));
    } catch (e) {
      return Left(_getErrorMessage(e));
    }
  }

  // =========================================================
  // WATCH ALL
  // =========================================================

  @override
  Stream<List<PurchaseReceipt>> watchPurchaseReceipts() {
    return _localDataSource.watchPurchaseReceipts().map(
          _mapper.toEntities,
        );
  }

  // =========================================================
  // GET BY ID
  // =========================================================

  @override
  Future<Either<String, PurchaseReceipt>> getPurchaseReceiptById(int id) async {
    try {
      if (id <= 0) {
        return const Left('رقم سند الاستلام غير صحيح.');
      }

      final model = await _localDataSource.getPurchaseReceiptById(
        id,
      );

      if (model == null) {
        return const Left('سند الاستلام غير موجود.');
      }

      return Right(_mapper.toEntity(model));
    } catch (e) {
      return Left(_getErrorMessage(e));
    }
  }

  // =========================================================
  // GET BY PURCHASE ORDER
  // =========================================================

  @override
  Future<Either<String, List<PurchaseReceipt>>> getReceiptsByPurchaseOrder(
      int purchaseOrderId) async {
    try {
      final models =
          await _localDataSource.getReceiptsByPurchaseOrder(purchaseOrderId);

      return Right(_mapper.toEntities(models));
    } catch (e) {
      return Left(_getErrorMessage(e));
    }
  }

  // =========================================================
  // WATCH BY PURCHASE ORDER
  // =========================================================

  @override
  Stream<List<PurchaseReceipt>> watchReceiptsByPurchaseOrder(
    int purchaseOrderId,
  ) {
    return _localDataSource
        .watchReceiptsByPurchaseOrder(purchaseOrderId)
        .map(_mapper.toEntities);
  }

  // =========================================================
  // ERROR HANDLING
  // =========================================================

  String _getErrorMessage(Object error) {
    final message = error.toString();

    if (message.contains('UNIQUE constraint failed')) {
      return 'رقم سند الاستلام مستخدم مسبقاً.';
    }

    if (message.contains('FOREIGN KEY constraint failed')) {
      return 'تعذر تنفيذ العملية بسبب ارتباط البيانات بسجلات أخرى.';
    }

    if (message.contains('CHECK constraint failed')) {
      return 'البيانات المدخلة غير مطابقة لشروط قاعدة البيانات.';
    }

    return message.startsWith('Exception: ')
        ? message.substring('Exception: '.length)
        : message;
  }
}
