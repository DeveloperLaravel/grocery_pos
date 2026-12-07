
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sales_report.freezed.dart';

@freezed
abstract class SalesReportEntity with _$SalesReportEntity {
  const factory SalesReportEntity({
    @Default(0) int salesCount,
    @Default(0.0) double grossSales,
    @Default(0.0) double discounts,
    @Default(0.0) double salesTotal,
    @Default(0.0) double returnsTotal,
    @Default(0.0) double netSales,
    @Default(0.0) double costOfGoodsSold,
    @Default(0.0) double netProfit,
    @Default(0.0) double averageSale,
  }) = _SalesReportEntity;
}
