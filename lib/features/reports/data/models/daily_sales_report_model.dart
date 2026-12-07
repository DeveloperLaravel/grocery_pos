
import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_sales_report_model.freezed.dart';

@freezed
abstract class DailySalesReportModel
    with _$DailySalesReportModel {
  const factory DailySalesReportModel({
    required String saleDate,
    @Default(0) int salesCount,
    @Default(0.0) double totalSales,
  }) = _DailySalesReportModel;

  factory DailySalesReportModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return DailySalesReportModel(
      saleDate: map['sale_date']?.toString() ?? '',
      salesCount:
          (map['sales_count'] as num?)?.toInt() ?? 0,
      totalSales:
          (map['total_sales'] as num?)?.toDouble() ?? 0.0,
    );
  }
}
