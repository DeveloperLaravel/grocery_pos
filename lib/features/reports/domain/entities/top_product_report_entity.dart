
import 'package:freezed_annotation/freezed_annotation.dart';

part 'top_product_report_entity.freezed.dart';

@freezed
abstract class TopProductReportEntity
    with _$TopProductReportEntity {
  const factory TopProductReportEntity({
    required int productId,
    required String productName,
    @Default(0.0) double quantitySold,
    @Default(0.0) double salesTotal,
    @Default(0.0) double costTotal,
    @Default(0.0) double grossProfit,
  }) = _TopProductReportEntity;
}
