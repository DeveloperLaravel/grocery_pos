
import 'package:freezed_annotation/freezed_annotation.dart';

part 'top_product_report_model.freezed.dart';

@freezed
abstract class TopProductReportModel
    with _$TopProductReportModel {
  const factory TopProductReportModel({
    required int productId,
    required String productName,
    @Default(0.0) double quantitySold,
    @Default(0.0) double salesTotal,
    @Default(0.0) double costTotal,
    @Default(0.0) double grossProfit,
  }) = _TopProductReportModel;

  factory TopProductReportModel.fromMap(
    Map<String, dynamic> map,
  ) {
    double toDouble(dynamic value) =>
        (value as num?)?.toDouble() ?? 0.0;

    int toInt(dynamic value) =>
        (value as num?)?.toInt() ?? 0;

    return TopProductReportModel(
      productId: toInt(map['product_id']),
      productName: map['product_name']?.toString() ?? '',
      quantitySold: toDouble(map['quantity_sold']),
      salesTotal: toDouble(map['sales_total']),
      costTotal: toDouble(map['cost_total']),
      grossProfit: toDouble(map['gross_profit']),
    );
  }
}
