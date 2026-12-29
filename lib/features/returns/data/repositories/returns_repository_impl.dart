import '../../../../core/utils/return_plan.dart';
import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/return_entity.dart';
import '../../domain/entities/return_item_entity.dart';
import '../../domain/repositories/returns_repository.dart';

import '../datasources/returns_local_data_source.dart';
import '../mappers/return_mapper.dart';
import '../mappers/return_item_mapper.dart';

@LazySingleton(as: ReturnsRepository)
class ReturnsRepositoryImpl implements ReturnsRepository {
  final ReturnsLocalDataSource _local;

  ReturnsRepositoryImpl(this._local);

  TaskEither<String, T> _task<T>(Future<T> Function() action) {
    return TaskEither.tryCatch(
      action,
      (error, stackTrace) =>
          error is StateError && RegExp(r'[؀-ۿ]').hasMatch(error.message)
          ? error.message
          : 'تعذر تنفيذ عملية المرتجع. راجع البيانات وحاول مجدداً',
    );
  }

  Stream<Either<String, T>> _watch<T>(Stream<T> stream) {
    return stream
        .map<Either<String, T>>((value) => Right(value))
        .transform(
          StreamTransformer.fromHandlers(
            handleError: (error, stackTrace, sink) {
              sink.add(Left('تعذر تحديث قائمة المرتجعات'));
            },
          ),
        );
  }

  // =====================================================
  // RETURNS
  // =====================================================

  @override
  TaskEither<String, int> createReturn({
    required String returnNumber,
    required int saleId,
    int? customerId,
    String returnType = 'partial',
    String refundStatus = 'pending',
    String? reason,
    String? notes,
    int? createdBy,
  }) {
    return _task(
      () => _local.createReturn(
        returnNumber: returnNumber,
        saleId: saleId,
        customerId: customerId,
        returnType: returnType,
        refundStatus: refundStatus,
        reason: reason,
        notes: notes,
        createdBy: createdBy,
      ),
    );
  }

  @override
  TaskEither<String, List<ReturnEntity>> getAllReturns() {
    return _task(
      () => _local.getAllReturns(),
    ).map((list) => list.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<Either<String, List<ReturnEntity>>> watchAllReturns() {
    return _watch(_local.watchAllReturns()).map(
      (result) => result.map((list) => list.map((e) => e.toEntity()).toList()),
    );
  }

  @override
  TaskEither<String, ReturnEntity?> getReturnById(int id) {
    return _task(() => _local.getReturnById(id)).map((e) => e?.toEntity());
  }

  @override
  Stream<Either<String, ReturnEntity?>> watchReturnById(int id) {
    return _watch(
      _local.watchReturnById(id),
    ).map((result) => result.map((e) => e?.toEntity()));
  }

  @override
  TaskEither<String, List<ReturnEntity>> getReturnsBySaleId(int saleId) {
    return _task(
      () => _local.getReturnsBySaleId(saleId),
    ).map((list) => list.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<Either<String, List<ReturnEntity>>> watchReturnsBySaleId(int saleId) {
    return _watch(_local.watchReturnsBySaleId(saleId)).map(
      (result) => result.map((list) => list.map((e) => e.toEntity()).toList()),
    );
  }

  @override
  TaskEither<String, List<ReturnEntity>> getReturnsByStatus(String status) {
    return _task(
      () => _local.getReturnsByStatus(status),
    ).map((list) => list.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<String, ReturnEntity?> getByReturnNumber(String number) {
    return _task(
      () => _local.getByReturnNumber(number),
    ).map((e) => e?.toEntity());
  }

  @override
  TaskEither<String, Unit> recalculateReturn(int returnId) {
    return _task(() => _local.recalculateReturn(returnId)).map((_) => unit);
  }

  @override
  TaskEither<String, Unit> confirmReturn({
    required int returnId,
    required int confirmedBy,
  }) {
    return _task(
      () => _local.confirmReturn(returnId: returnId, confirmedBy: confirmedBy),
    ).map((_) => unit);
  }

  @override
  TaskEither<String, Unit> cancelReturn({
    required int returnId,
    required int cancelledBy,
  }) {
    return _task(
      () => _local.cancelReturn(returnId: returnId, cancelledBy: cancelledBy),
    ).map((_) => unit);
  }

  @override
  TaskEither<String, int> deleteDraftReturn(int returnId) {
    return _task(() => _local.deleteDraftReturn(returnId));
  }

  @override
  TaskEither<String, bool> updateReturnNotes({
    required int returnId,
    String? reason,
    String? notes,
  }) {
    return _task(
      () => _local.updateReturnNotes(
        returnId: returnId,
        reason: reason,
        notes: notes,
      ),
    );
  }

  @override
  TaskEither<String, Unit> recordRefund({
    required int returnId,
    required double amount,
    required String operationKey,
    required String method,
    required int? shiftId,
    required int expectedRefundedMillimes,
  }) {
    return _task(
      () => _local.recordRefund(
        returnId: returnId,
        amount: amount,
        operationKey: operationKey,
        method: method,
        shiftId: shiftId,
        expectedRefundedMillimes: expectedRefundedMillimes,
      ),
    ).map((_) => unit);
  }

  @override
  TaskEither<String, int> getReturnsCount() {
    return _task(_local.getReturnsCount);
  }

  @override
  TaskEither<String, double> getTotalReturnedAmount() {
    return _task(_local.getTotalReturnedAmount);
  }

  // =====================================================
  // RETURN ITEMS - QUERY
  // =====================================================

  @override
  TaskEither<String, List<ReturnItemEntity>> getAllItems() {
    return _task(
      () => _local.getAllItems(),
    ).map((list) => list.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<String, ReturnItemEntity?> getItemById(int id) {
    return _task(() => _local.getItemById(id)).map((e) => e?.toEntity());
  }

  @override
  TaskEither<String, List<ReturnItemEntity>> getItemsByReturnId(int returnId) {
    return _task(
      () => _local.getItemsByReturnId(returnId),
    ).map((list) => list.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<Either<String, List<ReturnItemEntity>>> watchItemsByReturnId(
    int returnId,
  ) {
    return _watch(_local.watchItemsByReturnId(returnId)).map(
      (result) => result.map((list) => list.map((e) => e.toEntity()).toList()),
    );
  }

  @override
  TaskEither<String, List<ReturnItemEntity>> getItemsByProductId(
    int productId,
  ) {
    return _task(
      () => _local.getItemsByProductId(productId),
    ).map((list) => list.map((e) => e.toEntity()).toList());
  }

  @override
  TaskEither<String, List<ReturnItemEntity>> getItemsBySaleItemId(
    int saleItemId,
  ) {
    return _task(
      () => _local.getItemsBySaleItemId(saleItemId),
    ).map((list) => list.map((e) => e.toEntity()).toList());
  }

  // =====================================================
  // RETURN ITEMS - CRUD
  // =====================================================

  @override
  TaskEither<String, int> addItem({
    required int returnId,
    required int saleItemId,
    required int productId,
    int? productUnitId,
    required String productName,
    required String unitName,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required String baseUnit,
    required double unitPrice,
    required double originalQuantity,
    required double originalBaseQuantity,
    double discountPercentage = 0,
    double discountAmount = 0,
    double taxPercentage = 0,
    double taxAmount = 0,
    required double subtotal,
    required double totalAmount,
    String itemCondition = 'good',
    String inventoryDisposition = 'restock',
    bool addedToStock = false,
    String? reason,
    String? notes,
  }) {
    return _task(
      () => _local.addItem(
        returnId: returnId,
        saleItemId: saleItemId,
        productId: productId,
        productUnitId: productUnitId,
        productName: productName,
        unitName: unitName,
        quantity: quantity,
        conversionFactor: conversionFactor,
        baseQuantity: baseQuantity,
        baseUnit: baseUnit,
        unitPrice: unitPrice,
        originalQuantity: originalQuantity,
        originalBaseQuantity: originalBaseQuantity,
        discountPercentage: discountPercentage,
        discountAmount: discountAmount,
        taxPercentage: taxPercentage,
        taxAmount: taxAmount,
        subtotal: subtotal,
        totalAmount: totalAmount,
        itemCondition: itemCondition,
        inventoryDisposition: inventoryDisposition,
        addedToStock: addedToStock,
        reason: reason,
        notes: notes,
      ),
    );
  }

  @override
  TaskEither<String, bool> updateItem({
    required int itemId,
    required double quantity,
    required double conversionFactor,
    required double baseQuantity,
    required double unitPrice,
    required double discountPercentage,
    required double discountAmount,
    required double taxPercentage,
    required double taxAmount,
    required double subtotal,
    required double totalAmount,
    required String itemCondition,
    required String inventoryDisposition,
    String? reason,
    String? notes,
  }) {
    return _task(
      () => _local.updateItem(
        itemId: itemId,
        quantity: quantity,
        conversionFactor: conversionFactor,
        baseQuantity: baseQuantity,
        unitPrice: unitPrice,
        discountPercentage: discountPercentage,
        discountAmount: discountAmount,
        taxPercentage: taxPercentage,
        taxAmount: taxAmount,
        subtotal: subtotal,
        totalAmount: totalAmount,
        itemCondition: itemCondition,
        inventoryDisposition: inventoryDisposition,
        reason: reason,
        notes: notes,
      ),
    );
  }

  @override
  TaskEither<String, bool> deleteItem(int itemId) {
    return _task(() => _local.deleteItem(itemId));
  }

  @override
  TaskEither<String, int> deleteItemsByReturnId(int returnId) {
    return _task(() => _local.deleteItemsByReturnId(returnId));
  }

  // =====================================================
  // RETURN ITEMS - QUANTITIES
  // =====================================================

  @override
  TaskEither<String, double> getPreviouslyReturnedQuantity({
    required int saleItemId,
    required int saleId,
  }) {
    return _task(
      () => _local.getPreviouslyReturnedQuantity(
        saleItemId: saleItemId,
        saleId: saleId,
      ),
    );
  }

  @override
  TaskEither<String, double> getAvailableQuantity({
    required int saleItemId,
    required int saleId,
    required double originalQuantity,
  }) {
    return _task(
      () => _local.getAvailableQuantity(
        saleItemId: saleItemId,
        saleId: saleId,
        originalQuantity: originalQuantity,
      ),
    );
  }

  @override
  TaskEither<String, int> getItemsCount(int returnId) {
    return _task(() => _local.getItemsCount(returnId));
  }

  @override
  TaskEither<String, double> getTotalReturnedQuantity(int returnId) {
    return _task(() => _local.getTotalReturnedQuantity(returnId));
  }

  @override
  TaskEither<String, double> getTotalBaseQuantity(int returnId) {
    return _task(() => _local.getTotalBaseQuantity(returnId));
  }

  @override
  TaskEither<String, double> getTotalAmount(int returnId) {
    return _task(() => _local.getTotalAmount(returnId));
  }

  @override
  TaskEither<String, int> draftFromInvoice(
    String invoice,
    String number,
    String disposition,
  ) => _task(() => _local.draftFromInvoice(invoice, number, disposition));

  @override
  TaskEither<String, List<InvoiceOption>> recentInvoices() =>
      _task(() => _local.recentInvoices());

  @override
  TaskEither<String, ReturnPlan> previewInvoice(String invoice) =>
      _task(() => _local.previewInvoice(invoice));

  @override
  TaskEither<String, int> saveSelection(
    String invoice,
    Map<int, ReturnChoice> choices,
    String reason,
    int expectedTotal,
    int expectedOffset,
  ) => _task(
    () => _local.saveSelection(
      invoice,
      choices,
      reason,
      expectedTotal,
      expectedOffset,
    ),
  );
}
