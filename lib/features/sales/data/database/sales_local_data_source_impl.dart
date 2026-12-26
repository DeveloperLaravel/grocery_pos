import 'package:grocery_pos/core/utils/sale_posting.dart';

import 'package:injectable/injectable.dart';

import '../../../../core/database/app_database.dart';
import 'sales_local_data_source.dart';

@LazySingleton(as: SalesLocalDataSource)
class SalesLocalDataSourceImpl implements SalesLocalDataSource {
  final AppDatabase _database;

  SalesLocalDataSourceImpl(this._database);

  // =========================================
  // Sales
  // =========================================

  @override
  Future<int> createSaleWithItems({
    required SalesCompanion sale,
    required List<SaleItemsCompanion> items,
    int? shiftId,
    List<PostingLine> journal = const [],
  }) {
    return _database.salesDao.createSaleWithItems(
      sale: sale,
      items: items,
      shiftId: shiftId,
      journal: List.unmodifiable(journal),
    );
  }

  @override
  Future<bool> updateSale(int saleId, SalesCompanion sale) {
    return _database.salesDao.updateSale(saleId, sale);
  }

  @override
  Future<SaleDb?> getSaleById(int saleId) {
    return _database.salesDao.getSaleById(saleId);
  }

  @override
  Future<SaleDb?> getSaleByInvoiceNumber(String invoiceNumber) {
    return _database.salesDao.getSaleByInvoiceNumber(invoiceNumber);
  }

  @override
  Future<List<SaleDb>> getAllSales({
    int? limit,
    int? offset,
  }) {
    return _database.salesDao.getAllSales(
      limit: limit,
      offset: offset,
    );
  }

  @override
  Stream<List<SaleDb>> watchAllSales({int? limit}) {
    return _database.salesDao.watchAllSales(limit: limit);
  }

  @override
  Future<List<SaleDb>> getSalesByCustomer(int customerId) {
    return _database.salesDao.getSalesByCustomer(customerId);
  }

  @override
  Stream<List<SaleDb>> watchSalesByCustomer(int customerId) {
    return _database.salesDao.watchSalesByCustomer(customerId);
  }

  @override
  Future<List<SaleDb>> getSalesByStore(int storeId) {
    return _database.salesDao.getSalesByStore(storeId);
  }

  @override
  Future<List<SaleDb>> searchSales(String keyword) {
    return _database.salesDao.searchSales(keyword);
  }

  @override
  Future<List<SaleDb>> getSalesBetweenDates({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _database.salesDao.getSalesBetweenDates(
      startDate: startDate,
      endDate: endDate,
    );
  }

  @override
  Future<bool> updateSaleStatus({
    required int saleId,
    required String status,
  }) {
    return _database.salesDao.updateSaleStatus(
      saleId: saleId,
      status: status,
    );
  }

  @override
  Future<bool> cancelSale({
    required int saleId,
    required String reason,
  }) {
    return _database.salesDao.cancelSale(
      saleId: saleId,
      reason: reason,
    );
  }

  @override
  Future<bool> deleteDraftSale(int saleId) {
    return _database.salesDao.deleteDraftSale(saleId);
  }

  @override
  Future<int> getSalesCount() {
    return _database.salesDao.getSalesCount();
  }

  // =========================================
  // Sale Items
  // =========================================

  @override
  Future<int> insertSaleItem(SaleItemsCompanion item) {
    return _database.saleItemsDao.insertSaleItem(item);
  }

  @override
  Future<List<int>> insertSaleItems(
    List<SaleItemsCompanion> items,
  ) {
    return _database.saleItemsDao.insertSaleItems(items);
  }

  @override
  Future<bool> updateSaleItem({
    required int itemId,
    required SaleItemsCompanion item,
  }) {
    return _database.saleItemsDao.updateSaleItem(
      itemId: itemId,
      item: item,
    );
  }

  @override
  Future<SaleItemDb?> getSaleItemById(int itemId) {
    return _database.saleItemsDao.getSaleItemById(itemId);
  }

  @override
  Future<List<SaleItemDb>> getItemsBySaleId(int saleId) {
    return _database.saleItemsDao.getItemsBySaleId(saleId);
  }

  @override
  Stream<List<SaleItemDb>> watchItemsBySaleId(int saleId) {
    return _database.saleItemsDao.watchItemsBySaleId(saleId);
  }

  @override
  Future<List<SaleItemDb>> getItemsByProduct(int productId) {
    return _database.saleItemsDao.getItemsByProduct(productId);
  }

  @override
  Future<bool> deleteSaleItem(int itemId) {
    return _database.saleItemsDao.deleteSaleItem(itemId);
  }

  @override
  Future<int> deleteItemsBySaleId(int saleId) {
    return _database.saleItemsDao.deleteItemsBySaleId(saleId);
  }

  @override
  Future<int> getItemsCount(int saleId) {
    return _database.saleItemsDao.getItemsCount(saleId);
  }

  @override
  Future<double> calculateSubtotal(int saleId) {
    return _database.saleItemsDao.calculateSubtotal(saleId);
  }

  @override
  Future<double> calculateTotal(int saleId) {
    return _database.saleItemsDao.calculateTotal(saleId);
  }

  // =========================================
  // Sale Payments
  // =========================================

  @override
  Future<int> insertPayment(SalePaymentsCompanion payment) {
    return _database.salePaymentsDao.insertPayment(payment);
  }

  @override
  Future<SalePaymentDb?> getPaymentById(int paymentId) {
    return _database.salePaymentsDao.getPaymentById(paymentId);
  }

  @override
  Future<List<SalePaymentDb>> getPaymentsBySaleId(int saleId) {
    return _database.salePaymentsDao.getPaymentsBySaleId(saleId);
  }

  @override
  Stream<List<SalePaymentDb>> watchPaymentsBySaleId(int saleId) {
    return _database.salePaymentsDao.watchPaymentsBySaleId(saleId);
  }

  @override
  Future<List<SalePaymentDb>> getAllPayments({
    int? limit,
  }) {
    return _database.salePaymentsDao.getAllPayments(
      limit: limit,
    );
  }

  @override
  Future<bool> updatePayment({
    required int paymentId,
    required SalePaymentsCompanion payment,
  }) {
    return _database.salePaymentsDao.updatePayment(
      paymentId: paymentId,
      payment: payment,
    );
  }

  @override
  Future<bool> updatePaymentStatus({
    required int paymentId,
    required String status,
  }) {
    return _database.salePaymentsDao.updatePaymentStatus(
      paymentId: paymentId,
      status: status,
    );
  }

  @override
  Future<bool> deletePayment(int paymentId) {
    return _database.salePaymentsDao.deletePayment(paymentId);
  }

  @override
  Future<double> getTotalPaid(int saleId) {
    return _database.salePaymentsDao.getTotalPaid(saleId);
  }

  @override
  Future<double> getRemainingAmount(int saleId) {
    return _database.salePaymentsDao.getRemainingAmount(saleId);
  }

  @override
  Stream<double> watchTotalPaid(int saleId) {
    return _database.salePaymentsDao.watchTotalPaid(saleId);
  }
}
