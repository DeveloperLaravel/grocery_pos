
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sales_report_model.freezed.dart';

@freezed
abstract class SalesReportModel with _$SalesReportModel {
  const factory SalesReportModel({
    @Default(0) int salesCount,
    @Default(0.0) double grossSales,
    @Default(0.0) double discounts,
    @Default(0.0) double salesTotal,
    @Default(0.0) double returnsTotal,
    @Default(0.0) double netSales,
    @Default(0.0) double costOfGoodsSold,
    @Default(0.0) double netProfit,
    @Default(0.0) double averageSale,
  }) = _SalesReportModel;

  factory SalesReportModel.fromMap(Map<String, dynamic> map) {
    double toDouble(dynamic value) =>
        (value as num?)?.toDouble() ?? 0.0;

    int toInt(dynamic value) =>
        (value as num?)?.toInt() ?? 0;

    return SalesReportModel(
      salesCount: toInt(map['sales_count']),
      grossSales: toDouble(map['gross_sales']),
      discounts: toDouble(map['discounts']),
      salesTotal: toDouble(map['sales_total']),
      returnsTotal: toDouble(map['returns_total']),
      netSales: toDouble(map['net_sales']),
      costOfGoodsSold: toDouble(map['cost_of_goods_sold']),
      netProfit: toDouble(map['net_profit']),
      averageSale: toDouble(map['average_sale']),
    );
  }
}
