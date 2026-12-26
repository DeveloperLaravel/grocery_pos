import 'package:grocery_pos/core/utils/sale_posting.dart';

import 'package:fpdart/fpdart.dart';

import '../entities/sale.dart';
import '../entities/sale_item.dart';
import '../entities/sale_payment.dart';

abstract class SalesRepository {
  // =========================================
  // Sales
  // =========================================

  Future<Either<Exception, int>> createSale({
    required Sale sale,
    required List<SaleItem> items,
    int? shiftId,
    List<PostingLine> journal = const [],
  });

  Future<Either<Exception, bool>> updateSale({
    required int saleId,
    required Sale sale,
  });

  Future<Either<Exception, Sale?>> getSaleById(int saleId);

  Future<Either<Exception, Sale?>> getSaleByInvoiceNumber(
    String invoiceNumber,
  );

  Future<Either<Exception, List<Sale>>> getAllSales({
    int? limit,
    int? offset,
  });

  Stream<List<Sale>> watchAllSales({int? limit});

  Future<Either<Exception, List<Sale>>> getSalesByCustomer(
    int customerId,
  );

  Stream<List<Sale>> watchSalesByCustomer(int customerId);

  Future<Either<Exception, List<Sale>>> getSalesByStore(
    int storeId,
  );

  Future<Either<Exception, List<Sale>>> searchSales(
    String keyword,
  );

  Future<Either<Exception, List<Sale>>> getSalesBetweenDates({
    required DateTime startDate,
    required DateTime endDate,
  });

  Future<Either<Exception, bool>> updateSaleStatus({
    required int saleId,
    required String status,
  });

  Future<Either<Exception, bool>> cancelSale({
    required int saleId,
    required String reason,
  });

  Future<Either<Exception, bool>> deleteDraftSale(int saleId);

  Future<Either<Exception, int>> getSalesCount();

  // =========================================
  // Sale Items
  // =========================================

  Future<Either<Exception, int>> addSaleItem(
    SaleItem item,
  );

  Future<Either<Exception, List<int>>> addSaleItems(
    List<SaleItem> items,
  );

  Future<Either<Exception, bool>> updateSaleItem({
    required int itemId,
    required SaleItem item,
  });

  Future<Either<Exception, SaleItem?>> getSaleItemById(
    int itemId,
  );

  Future<Either<Exception, List<SaleItem>>> getItemsBySaleId(
    int saleId,
  );

  Stream<List<SaleItem>> watchItemsBySaleId(int saleId);

  Future<Either<Exception, List<SaleItem>>> getItemsByProduct(
    int productId,
  );

  Future<Either<Exception, bool>> deleteSaleItem(int itemId);

  Future<Either<Exception, int>> deleteItemsBySaleId(int saleId);

  Future<Either<Exception, int>> getItemsCount(int saleId);

  Future<Either<Exception, double>> calculateSubtotal(int saleId);

  Future<Either<Exception, double>> calculateSaleTotal(int saleId);

  // =========================================
  // Sale Payments
  // =========================================

  Future<Either<Exception, int>> addPayment(
    SalePayment payment,
  );

  Future<Either<Exception, SalePayment?>> getPaymentById(
    int paymentId,
  );

  Future<Either<Exception, List<SalePayment>>> getPaymentsBySaleId(
    int saleId,
  );

  Stream<List<SalePayment>> watchPaymentsBySaleId(int saleId);

  Future<Either<Exception, List<SalePayment>>> getAllPayments({
    int? limit,
  });

  Future<Either<Exception, bool>> updatePayment({
    required int paymentId,
    required SalePayment payment,
  });

  Future<Either<Exception, bool>> updatePaymentStatus({
    required int paymentId,
    required String status,
  });

  Future<Either<Exception, bool>> deletePayment(int paymentId);

  Future<Either<Exception, double>> getTotalPaid(int saleId);

  Future<Either<Exception, double>> getRemainingAmount(int saleId);

  Stream<double> watchTotalPaid(int saleId);
}
