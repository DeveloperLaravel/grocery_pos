import 'package:grocery_pos/core/utils/sale_posting.dart';

import '../../../../core/database/app_database.dart';

abstract class SalesLocalDataSource {
  // Sales

  Future<int> createSaleWithItems({
    required SalesCompanion sale,
    required List<SaleItemsCompanion> items,
    int? shiftId,
    List<PostingLine> journal = const [],
  });

  Future<bool> updateSale(int saleId, SalesCompanion sale);

  Future<SaleDb?> getSaleById(int saleId);

  Future<SaleDb?> getSaleByInvoiceNumber(String invoiceNumber);

  Future<List<SaleDb>> getAllSales({
    int? limit,
    int? offset,
  });

  Stream<List<SaleDb>> watchAllSales({int? limit});

  Future<List<SaleDb>> getSalesByCustomer(int customerId);

  Stream<List<SaleDb>> watchSalesByCustomer(int customerId);

  Future<List<SaleDb>> getSalesByStore(int storeId);

  Future<List<SaleDb>> searchSales(String keyword);

  Future<List<SaleDb>> getSalesBetweenDates({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<bool> updateSaleStatus({
    required int saleId,
    required String status,
  });

  Future<bool> cancelSale({
    required int saleId,
    required String reason,
  });

  Future<bool> deleteDraftSale(int saleId);

  Future<int> getSalesCount();

  // Sale Items

  Future<int> insertSaleItem(SaleItemsCompanion item);

  Future<List<int>> insertSaleItems(
    List<SaleItemsCompanion> items,
  );

  Future<bool> updateSaleItem({
    required int itemId,
    required SaleItemsCompanion item,
  });

  Future<SaleItemDb?> getSaleItemById(int itemId);

  Future<List<SaleItemDb>> getItemsBySaleId(int saleId);

  Stream<List<SaleItemDb>> watchItemsBySaleId(int saleId);

  Future<List<SaleItemDb>> getItemsByProduct(int productId);

  Future<bool> deleteSaleItem(int itemId);

  Future<int> deleteItemsBySaleId(int saleId);

  Future<int> getItemsCount(int saleId);

  Future<double> calculateSubtotal(int saleId);

  Future<double> calculateTotal(int saleId);

  // Sale Payments

  Future<int> insertPayment(SalePaymentsCompanion payment);

  Future<SalePaymentDb?> getPaymentById(int paymentId);

  Future<List<SalePaymentDb>> getPaymentsBySaleId(int saleId);

  Stream<List<SalePaymentDb>> watchPaymentsBySaleId(int saleId);

  Future<List<SalePaymentDb>> getAllPayments({
    int? limit,
  });

  Future<bool> updatePayment({
    required int paymentId,
    required SalePaymentsCompanion payment,
  });

  Future<bool> updatePaymentStatus({
    required int paymentId,
    required String status,
  });

  Future<bool> deletePayment(int paymentId);

  Future<double> getTotalPaid(int saleId);

  Future<double> getRemainingAmount(int saleId);

  Stream<double> watchTotalPaid(int saleId);
}
