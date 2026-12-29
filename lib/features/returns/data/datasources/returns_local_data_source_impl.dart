import '../../../../core/utils/return_plan.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/database/daos/returns/returns_dao.dart';
import '../../../../core/database/daos/returns/return_items_dao.dart';

import '../mappers/return_item_mapper.dart';
import '../mappers/return_mapper.dart';
import '../models/return_item_model.dart';
import '../models/return_model.dart';
import 'returns_local_data_source.dart';

@LazySingleton(as: ReturnsLocalDataSource)
class ReturnsLocalDataSourceImpl implements ReturnsLocalDataSource {
  final ReturnsDao _returnsDao;
  final ReturnItemsDao _itemsDao;

  ReturnsLocalDataSourceImpl(this._returnsDao, this._itemsDao);

  // =====================================================
  // RETURNS
  // =====================================================

  @override
  Future<int> createReturn({
    required String returnNumber,
    required int saleId,
    int? customerId,
    String returnType = 'partial',
    String refundStatus = 'pending',
    String? reason,
    String? notes,
    int? createdBy,
  }) {
    return _returnsDao.createReturn(
      returnNumber: returnNumber,
      saleId: saleId,
      customerId: customerId,
      returnType: returnType,
      refundStatus: refundStatus,
      reason: reason,
      notes: notes,
      createdBy: createdBy,
    );
  }

  @override
  Future<List<ReturnModel>> getAllReturns() async {
    final rows = await _returnsDao.getAllReturns();
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<ReturnModel>> watchAllReturns() {
    return _returnsDao.watchAllReturns().map(
      (rows) => rows.map((e) => e.toModel()).toList(),
    );
  }

  @override
  Future<ReturnModel?> getReturnById(int id) async {
    final row = await _returnsDao.getReturnById(id);
    return row?.toModel();
  }

  @override
  Stream<ReturnModel?> watchReturnById(int id) {
    return _returnsDao.watchReturnById(id).map((row) => row?.toModel());
  }

  @override
  Future<List<ReturnModel>> getReturnsBySaleId(int saleId) async {
    final rows = await _returnsDao.getReturnsBySaleId(saleId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<ReturnModel>> watchReturnsBySaleId(int saleId) {
    return _returnsDao
        .watchReturnsBySaleId(saleId)
        .map((rows) => rows.map((e) => e.toModel()).toList());
  }

  @override
  Future<List<ReturnModel>> getReturnsByStatus(String status) async {
    final rows = await _returnsDao.getReturnsByStatus(status);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<ReturnModel?> getByReturnNumber(String number) async {
    final row = await _returnsDao.getByReturnNumber(number);
    return row?.toModel();
  }

  @override
  Future<void> recalculateReturn(int returnId) {
    return _returnsDao.recalculateReturn(returnId);
  }

  @override
  Future<void> confirmReturn({
    required int returnId,
    required int confirmedBy,
  }) {
    return _returnsDao.confirmReturn(
      returnId: returnId,
      confirmedBy: confirmedBy,
    );
  }

  @override
  Future<void> cancelReturn({required int returnId, required int cancelledBy}) {
    return _returnsDao.cancelReturn(
      returnId: returnId,
      cancelledBy: cancelledBy,
    );
  }

  @override
  Future<int> deleteDraftReturn(int returnId) {
    return _returnsDao.deleteDraftReturn(returnId);
  }

  @override
  Future<bool> updateReturnNotes({
    required int returnId,
    String? reason,
    String? notes,
  }) {
    return _returnsDao.updateReturnNotes(
      returnId: returnId,
      reason: reason,
      notes: notes,
    );
  }

  @override
  Future<void> recordRefund({
    required int returnId,
    required double amount,
    required String operationKey,
    required String method,
    required int? shiftId,
    required int expectedRefundedMillimes,
  }) {
    return _returnsDao.recordRefund(
      returnId: returnId,
      amount: amount,
      operationKey: operationKey,
      method: method,
      shiftId: shiftId,
      expectedRefundedMillimes: expectedRefundedMillimes,
    );
  }

  @override
  Future<int> getReturnsCount() {
    return _returnsDao.getReturnsCount();
  }

  @override
  Future<double> getTotalReturnedAmount() {
    return _returnsDao.getTotalReturnedAmount();
  }

  // =====================================================
  // RETURN ITEMS
  // =====================================================

  @override
  Future<List<ReturnItemModel>> getAllItems() async {
    final rows = await _itemsDao.getAllItems();
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<ReturnItemModel?> getItemById(int id) async {
    final row = await _itemsDao.getItemById(id);
    return row?.toModel();
  }

  @override
  Future<List<ReturnItemModel>> getItemsByReturnId(int returnId) async {
    final rows = await _itemsDao.getItemsByReturnId(returnId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<ReturnItemModel>> watchItemsByReturnId(int returnId) {
    return _itemsDao
        .watchItemsByReturnId(returnId)
        .map((rows) => rows.map((e) => e.toModel()).toList());
  }

  @override
  Future<List<ReturnItemModel>> getItemsByProductId(int productId) async {
    final rows = await _itemsDao.getItemsByProductId(productId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<List<ReturnItemModel>> getItemsBySaleItemId(int saleItemId) async {
    final rows = await _itemsDao.getItemsBySaleItemId(saleItemId);
    return rows.map((e) => e.toModel()).toList();
  }

  @override
  Future<int> addItem({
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
    return _itemsDao.addItem(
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
    );
  }

  @override
  Future<bool> updateItem({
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
    return _itemsDao.updateItem(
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
    );
  }

  @override
  Future<bool> deleteItem(int itemId) {
    return _itemsDao.deleteItem(itemId);
  }

  @override
  Future<int> deleteItemsByReturnId(int returnId) {
    return _itemsDao.deleteItemsByReturnId(returnId);
  }

  @override
  Future<double> getPreviouslyReturnedQuantity({
    required int saleItemId,
    required int saleId,
  }) {
    return _itemsDao.getPreviouslyReturnedQuantity(
      saleItemId: saleItemId,
      saleId: saleId,
    );
  }

  @override
  Future<double> getAvailableQuantity({
    required int saleItemId,
    required int saleId,
    required double originalQuantity,
  }) {
    return _itemsDao.getAvailableQuantity(
      saleItemId: saleItemId,
      saleId: saleId,
      originalQuantity: originalQuantity,
    );
  }

  @override
  Future<int> getItemsCount(int returnId) {
    return _itemsDao.getItemsCount(returnId);
  }

  @override
  Future<double> getTotalReturnedQuantity(int returnId) {
    return _itemsDao.getTotalReturnedQuantity(returnId);
  }

  @override
  Future<double> getTotalBaseQuantity(int returnId) {
    return _itemsDao.getTotalBaseQuantity(returnId);
  }

  @override
  Future<double> getTotalAmount(int returnId) {
    return _itemsDao.getTotalAmount(returnId);
  }

  @override
  Future<int> draftFromInvoice(
    String invoice,
    String number,
    String disposition,
  ) => _returnsDao.draftFromInvoice(invoice, number, disposition);

  @override
  Future<List<InvoiceOption>> recentInvoices() => _returnsDao.recentInvoices();

  @override
  Future<ReturnPlan> previewInvoice(String invoice) =>
      _returnsDao.previewInvoice(invoice);

  @override
  Future<int> saveSelection(
    String invoice,
    Map<int, ReturnChoice> choices,
    String reason,
    int expectedTotal,
    int expectedOffset,
  ) => _returnsDao.saveSelection(
    invoice,
    choices,
    reason,
    expectedTotal,
    expectedOffset,
  );
}
