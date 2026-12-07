
import 'package:freezed_annotation/freezed_annotation.dart';

part 'daily_sales_report_entity.freezed.dart';

@freezed
abstract class DailySalesReportEntity
    with _$DailySalesReportEntity {
  const factory DailySalesReportEntity({
    required DateTime saleDate,
    @Default(0) int salesCount,
    @Default(0.0) double totalSales,
  }) = _DailySalesReportEntity;
}
