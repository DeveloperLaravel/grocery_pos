import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:injectable/injectable.dart';
import '../../features/sales/domain/entities/sale.dart';
import '../../features/sales/domain/entities/sale_item.dart';

@lazySingleton
class PdfReceiptService {
  Future<Uint8List> build(Sale sale, List<SaleItem> items) async {
    final fontData = await rootBundle.load(
      'assets/fonts/cairo/Cairo-Regular.ttf',
    );
    final font = pw.Font.ttf(fontData);
    final pdf = pw.Document(
      title: 'فاتورة ${sale.invoiceNumber}',
      author: 'Grocery POS',
    );

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.roll80,
        textDirection: pw.TextDirection.rtl,
        theme: pw.ThemeData.withFont(base: font, bold: font),
        margin: const pw.EdgeInsets.all(16),
        build: (_) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.stretch,
          children: [
            pw.Text(
              'فاتورة مبيعات',
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                fontSize: 18,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 8),
            pw.Text(
              sale.invoiceNumber,
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
            ),
            pw.Text(
              DateFormat('yyyy/MM/dd - hh:mm a').format(sale.saleDate),
              textAlign: pw.TextAlign.center,
              style: const pw.TextStyle(fontSize: 10),
            ),
            pw.Divider(),
            ...items.map(
              (item) => pw.Padding(
                padding: const pw.EdgeInsets.symmetric(vertical: 4),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.stretch,
                  children: [
                    pw.Text(
                      item.productName,
                      style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                    ),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          '${item.quantity} × ${item.unitPrice.toStringAsFixed(3)}',
                        ),
                        pw.Text('${item.total.toStringAsFixed(3)} د.ل'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            pw.Divider(),
            pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  'الإجمالي',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
                pw.Text(
                  '${sale.total.toStringAsFixed(3)} د.ل',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
              ],
            ),
            if (sale.note?.startsWith('POS_ACCOUNT\n') == true)
              ...sale.note!.split('\n').skip(1).map((line) => pw.Text(line)),
          ],
        ),
      ),
    );

    return pdf.save();
  }
}
