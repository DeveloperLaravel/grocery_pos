import '../../domain/entities/sales_report.dart';
import '../../domain/entities/top_product_report_entity.dart';
import '../../domain/entities/daily_sales_report_entity.dart';

import '../models/sales_report_model.dart';
import '../models/daily_sales_report_model.dart';
import '../models/top_product_report_model.dart';

extension SalesReportMapper on SalesReportModel {
  SalesReportEntity toEntity() {
    return SalesReportEntity(
      salesCount: salesCount,
      grossSales: grossSales,
      discounts: discounts,
      salesTotal: salesTotal,
      returnsTotal: returnsTotal,
      netSales: netSales,
      costOfGoodsSold: costOfGoodsSold,
      netProfit: netProfit,
      averageSale: averageSale,
    );
  }
}

extension TopProductReportMapper on TopProductReportModel {
  TopProductReportEntity toEntity() {
    return TopProductReportEntity(
      productId: productId,
      productName: productName,
      quantitySold: quantitySold,
      salesTotal: salesTotal,
      costTotal: costTotal,
      grossProfit: grossProfit,
    );
  }
}

extension DailySalesReportMapper on DailySalesReportModel {
  DailySalesReportEntity toEntity() {
    final parsedDate = DateTime.tryParse(saleDate);

    if (parsedDate == null) {
      throw FormatException(
        'تاريخ المبيعات غير صالح: $saleDate',
      );
    }

    return DailySalesReportEntity(
      saleDate: DateTime(
        parsedDate.year,
        parsedDate.month,
        parsedDate.day,
      ),
      salesCount: salesCount,
      totalSales: totalSales,
    );
  }
}
