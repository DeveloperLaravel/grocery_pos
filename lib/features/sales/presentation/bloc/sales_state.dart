import '../../domain/usecases/invoice_summary.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/sale.dart';
import '../../domain/entities/sale_item.dart';

part 'sales_state.freezed.dart';

@freezed
abstract class SalesState with _$SalesState {
  const SalesState._();

  const factory SalesState({
    @Default([]) List<Sale> sales,
    Sale? selectedSale,
    @Default(<SaleItem>[]) List<SaleItem> selectedItems,
    @Default('') String searchQuery,
    @Default(100) int limit,
    @Default(false) bool isLoading,
    @Default(false) bool isWatching,
    @Default(false) bool isLoadingDetails,
    @Default(false) bool isCancelling,
    String? errorMessage,
    String? successMessage,
  }) = _SalesState;

  List<Sale> get filteredSales => sales.matchingInvoices(searchQuery);
  int get totalSales => filteredSales.length;
  double get totalAmount => filteredSales.invoiced;
  double get totalPaid => filteredSales.paid;
  double get totalRemaining => filteredSales.outstanding;
  bool get hasMore => sales.length >= limit;
  int get nextLimit => limit + 100;
  bool get hasQuery => searchQuery.trim().isNotEmpty;

  // مسح الفاتورة المحددة
  SalesState clearSelectedSale() {
    return copyWith(
      selectedSale: null,
      selectedItems: const [],
      isLoadingDetails: false,
    );
  }
}
