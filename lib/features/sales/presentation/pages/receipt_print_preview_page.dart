import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../../../app/di/injection.dart';
import '../../domain/entities/sale.dart';
import '../../domain/entities/sale_item.dart';
import '../../domain/repositories/sales_repository.dart';

class ReceiptPrintPreviewPage extends StatefulWidget {
  final int saleId;

  const ReceiptPrintPreviewPage({
    super.key,
    required this.saleId,
  });

  @override
  State<ReceiptPrintPreviewPage> createState() =>
      _ReceiptPrintPreviewPageState();
}

class _ReceiptPrintPreviewPageState
    extends State<ReceiptPrintPreviewPage> {
  final SalesRepository _repository = getIt<SalesRepository>();
  Sale? _sale;
  List<SaleItem> _items = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (!mounted) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    final saleResult = await _repository.getSaleById(widget.saleId);
    final sale = saleResult.fold<Sale?>(
      (failure) {
        _error = failure.toString();
        return null;
      },
      (value) => value,
    );

    if (_error != null) {
      if (mounted) setState(() => _loading = false);
      return;
    }

    if (sale == null) {
      if (mounted) {
        setState(() {
          _error = 'الفاتورة غير موجودة';
          _loading = false;
        });
      }
      return;
    }

    final itemsResult = await _repository.getItemsBySaleId(widget.saleId);
    final items = itemsResult.fold<List<SaleItem>>(
      (failure) {
        _error = failure.toString();
        return [];
      },
      (value) => value,
    );

    if (!mounted) return;
    setState(() {
      _sale = sale;
      _items = items;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('معاينة الفاتورة'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!))
              : PdfPreview(
                  canChangePageFormat: false,
                  canChangeOrientation: false,
                  allowSharing: true,
                  allowPrinting: true,
                  initialPageFormat: PdfPageFormat.roll80,
                  build: (_) => _buildPdf(),
                ),
    );
  }

  Future<Uint8List> _buildPdf() async {
    final sale = _sale!;
    final fontData = await rootBundle.load(
      'assets/fonts/Cairo-VariableFont_slnt,wght.ttf',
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
              DateFormat('yyyy/MM/dd - hh:mm a').format(sale.createdAt),
              textAlign: pw.TextAlign.center,
              style: const pw.TextStyle(fontSize: 10),
            ),
            pw.Divider(),
            ..._items.map(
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
                          '${item.quantity} × ${item.unitPrice.toStringAsFixed(2)}',
                        ),
                        pw.Text('${item.total.toStringAsFixed(2)} د.ل'),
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
                  '${sale.total.toStringAsFixed(2)} د.ل',
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return pdf.save();
  }
}
