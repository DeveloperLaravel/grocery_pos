import 'package:grocery_pos/core/utils/sale_posting.dart';

import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/sale.dart';
import '../../domain/entities/sale_item.dart';
import '../../domain/entities/sale_payment.dart';
import '../../domain/repositories/sales_repository.dart';

import '../datasources/sales_local_data_source.dart';
import '../mappers/sale_mapper.dart';
import '../mappers/sale_item_mapper.dart';
import '../mappers/sale_payment_mapper.dart';

@LazySingleton(as: SalesRepository)
class SalesRepositoryImpl implements SalesRepository {
  final SalesLocalDataSource _localDataSource;

  SalesRepositoryImpl(this._localDataSource);

  // =========================================
  // Error Handler
  // =========================================

  Future<Either<Exception, T>> _guard<T>(
    Future<T> Function() action,
  ) async {
    try {
      return Right(await action());
    } catch (e) {
      return Left(
        e is Exception ? e : Exception(e.toString()),
      );
    }
  }

  // =========================================
  // Sales
  // =========================================

  @override
  Future<Either<Exception, int>> createSale({
    required Sale sale,
    required List<SaleItem> items,
    int? shiftId,
    List<PostingLine> journal = const [],
  }) {
    return _guard(() {
      if (items.isEmpty) {
        throw ArgumentError('لا يمكن إنشاء فاتورة بدون منتجات');
      }

      final saleCompanion = SaleMapper.toCompanion(sale);

      final itemCompanions = items
          .map(
            (item) => SaleItemMapper.toCompanion(item),
          )
          .toList();

      return _localDataSource.createSaleWithItems(
        sale: saleCompanion,
        items: itemCompanions,
        shiftId: shiftId,
        journal: List.unmodifiable(journal),
      );
    });
  }

  @override
  Future<Either<Exception, bool>> updateSale({
    required int saleId,
    required Sale sale,
  }) {
    return _guard(
      () => _localDataSource.updateSale(
        saleId,
        SaleMapper.toUpdateCompanion(sale),
      ),
    );
  }

  @override
  Future<Either<Exception, Sale?>> getSaleById(int saleId) {
    return _guard(() async {
      final db = await _localDataSource.getSaleById(saleId);

      return db == null ? null : SaleMapper.toEntity(db);
    });
  }

  @override
  Future<Either<Exception, Sale?>> getSaleByInvoiceNumber(
    String invoiceNumber,
  ) {
    return _guard(() async {
      final db = await _localDataSource.getSaleByInvoiceNumber(
        invoiceNumber,
      );

      return db == null ? null : SaleMapper.toEntity(db);
    });
  }

  @override
  Future<Either<Exception, List<Sale>>> getAllSales({
    int? limit,
    int? offset,
  }) {
    return _guard(() async {
      final result = await _localDataSource.getAllSales(
        limit: limit,
        offset: offset,
      );

      return result.map(SaleMapper.toEntity).toList();
    });
  }

  @override
  Stream<List<Sale>> watchAllSales({int? limit}) {
    return _localDataSource.watchAllSales(limit: limit).map(
          (rows) => rows.map(SaleMapper.toEntity).toList(),
        );
  }

  @override
  Future<Either<Exception, List<Sale>>> getSalesByCustomer(
    int customerId,
  ) {
    return _guard(() async {
      final result = await _localDataSource.getSalesByCustomer(
        customerId,
      );

      return result.map(SaleMapper.toEntity).toList();
    });
  }

  @override
  Stream<List<Sale>> watchSalesByCustomer(int customerId) {
    return _localDataSource.watchSalesByCustomer(customerId).map(
          (rows) => rows.map(SaleMapper.toEntity).toList(),
        );
  }

  @override
  Future<Either<Exception, List<Sale>>> getSalesByStore(
    int storeId,
  ) {
    return _guard(() async {
      final result = await _localDataSource.getSalesByStore(storeId);

      return result.map(SaleMapper.toEntity).toList();
    });
  }

  @override
  Future<Either<Exception, List<Sale>>> searchSales(
    String keyword,
  ) {
    return _guard(() async {
      final result = await _localDataSource.searchSales(keyword);

      return result.map(SaleMapper.toEntity).toList();
    });
  }

  @override
  Future<Either<Exception, List<Sale>>> getSalesBetweenDates({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return _guard(() async {
      final result = await _localDataSource.getSalesBetweenDates(
        startDate: startDate,
        endDate: endDate,
      );

      return result.map(SaleMapper.toEntity).toList();
    });
  }

  @override
  Future<Either<Exception, bool>> updateSaleStatus({
    required int saleId,
    required String status,
  }) {
    return _guard(
      () => _localDataSource.updateSaleStatus(
        saleId: saleId,
        status: status,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> cancelSale({
    required int saleId,
    required String reason,
  }) {
    return _guard(
      () => _localDataSource.cancelSale(
        saleId: saleId,
        reason: reason,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> deleteDraftSale(int saleId) {
    return _guard(
      () => _localDataSource.deleteDraftSale(saleId),
    );
  }

  @override
  Future<Either<Exception, int>> getSalesCount() {
    return _guard(_localDataSource.getSalesCount);
  }

  // =========================================
  // Sale Items
  // =========================================

  @override
  Future<Either<Exception, int>> addSaleItem(SaleItem item) {
    return _guard(
      () => _localDataSource.insertSaleItem(
        SaleItemMapper.toCompanion(item),
      ),
    );
  }

  @override
  Future<Either<Exception, List<int>>> addSaleItems(
    List<SaleItem> items,
  ) {
    return _guard(
      () => _localDataSource.insertSaleItems(
        items.map(SaleItemMapper.toCompanion).toList(),
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> updateSaleItem({
    required int itemId,
    required SaleItem item,
  }) {
    return _guard(
      () => _localDataSource.updateSaleItem(
        itemId: itemId,
        item: SaleItemMapper.toCompanion(item),
      ),
    );
  }

  @override
  Future<Either<Exception, SaleItem?>> getSaleItemById(
    int itemId,
  ) {
    return _guard(() async {
      final db = await _localDataSource.getSaleItemById(itemId);

      return db == null ? null : SaleItemMapper.toEntity(db);
    });
  }

  @override
  Future<Either<Exception, List<SaleItem>>> getItemsBySaleId(
    int saleId,
  ) {
    return _guard(() async {
      final result = await _localDataSource.getItemsBySaleId(saleId);

      return result.map(SaleItemMapper.toEntity).toList();
    });
  }

  @override
  Stream<List<SaleItem>> watchItemsBySaleId(int saleId) {
    return _localDataSource.watchItemsBySaleId(saleId).map(
          (rows) => rows.map(SaleItemMapper.toEntity).toList(),
        );
  }

  @override
  Future<Either<Exception, List<SaleItem>>> getItemsByProduct(
    int productId,
  ) {
    return _guard(() async {
      final result = await _localDataSource.getItemsByProduct(
        productId,
      );

      return result.map(SaleItemMapper.toEntity).toList();
    });
  }

  @override
  Future<Either<Exception, bool>> deleteSaleItem(int itemId) {
    return _guard(
      () => _localDataSource.deleteSaleItem(itemId),
    );
  }

  @override
  Future<Either<Exception, int>> deleteItemsBySaleId(int saleId) {
    return _guard(
      () => _localDataSource.deleteItemsBySaleId(saleId),
    );
  }

  @override
  Future<Either<Exception, int>> getItemsCount(int saleId) {
    return _guard(
      () => _localDataSource.getItemsCount(saleId),
    );
  }

  @override
  Future<Either<Exception, double>> calculateSubtotal(int saleId) {
    return _guard(
      () => _localDataSource.calculateSubtotal(saleId),
    );
  }

  @override
  Future<Either<Exception, double>> calculateSaleTotal(int saleId) {
    return _guard(
      () => _localDataSource.calculateTotal(saleId),
    );
  }

  // =========================================
  // Sale Payments
  // =========================================

  @override
  Future<Either<Exception, int>> addPayment(
    SalePayment payment,
  ) {
    return _guard(
      () => _localDataSource.insertPayment(
        SalePaymentMapper.toCompanion(payment),
      ),
    );
  }

  @override
  Future<Either<Exception, SalePayment?>> getPaymentById(
    int paymentId,
  ) {
    return _guard(() async {
      final db = await _localDataSource.getPaymentById(paymentId);

      return db == null ? null : SalePaymentMapper.toEntity(db);
    });
  }

  @override
  Future<Either<Exception, List<SalePayment>>> getPaymentsBySaleId(
    int saleId,
  ) {
    return _guard(() async {
      final result = await _localDataSource.getPaymentsBySaleId(
        saleId,
      );

      return result.map(SalePaymentMapper.toEntity).toList();
    });
  }

  @override
  Stream<List<SalePayment>> watchPaymentsBySaleId(int saleId) {
    return _localDataSource.watchPaymentsBySaleId(saleId).map(
          (rows) => rows.map(SalePaymentMapper.toEntity).toList(),
        );
  }

  @override
  Future<Either<Exception, List<SalePayment>>> getAllPayments({
    int? limit,
  }) {
    return _guard(() async {
      final result = await _localDataSource.getAllPayments(
        limit: limit,
      );

      return result.map(SalePaymentMapper.toEntity).toList();
    });
  }

  @override
  Future<Either<Exception, bool>> updatePayment({
    required int paymentId,
    required SalePayment payment,
  }) {
    return _guard(
      () => _localDataSource.updatePayment(
        paymentId: paymentId,
        payment: SalePaymentMapper.toCompanion(payment),
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> updatePaymentStatus({
    required int paymentId,
    required String status,
  }) {
    return _guard(
      () => _localDataSource.updatePaymentStatus(
        paymentId: paymentId,
        status: status,
      ),
    );
  }

  @override
  Future<Either<Exception, bool>> deletePayment(int paymentId) {
    return _guard(
      () => _localDataSource.deletePayment(paymentId),
    );
  }

  @override
  Future<Either<Exception, double>> getTotalPaid(int saleId) {
    return _guard(
      () => _localDataSource.getTotalPaid(saleId),
    );
  }

  @override
  Future<Either<Exception, double>> getRemainingAmount(int saleId) {
    return _guard(
      () => _localDataSource.getRemainingAmount(saleId),
    );
  }

  @override
  Stream<double> watchTotalPaid(int saleId) {
    return _localDataSource.watchTotalPaid(saleId);
  }
}
