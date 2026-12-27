import '../../../../app/di/injection.dart';
import '../../../../core/printer/pdf_receipt_service.dart';
import 'package:flutter/material.dart';

import 'package:pdf/pdf.dart';

import 'package:printing/printing.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sales_bloc.dart';
import '../widgets/invoice_scope.dart';
import '../bloc/sales_state.dart';

class ReceiptPrintPreviewPage extends StatelessWidget {
  final int saleId;
  const ReceiptPrintPreviewPage({super.key, required this.saleId});

  @override
  Widget build(BuildContext context) => InvoiceScope(
    saleId: saleId,
    child: Scaffold(
      appBar: AppBar(title: const Text('معاينة الفاتورة')),
      body: BlocBuilder<SalesBloc, SalesState>(builder: (context, state) {
        if (state.awaitingInvoice) {
          return const Center(child: CircularProgressIndicator());
        }
        final sale = state.selectedSale;
        if (state.errorMessage != null || sale == null) {
          return Center(child: TextButton(
            onPressed: () => InvoiceScope.refresh(context, saleId),
            child: Text('${state.errorMessage ?? "الفاتورة غير موجودة"} • إعادة المحاولة'),
          ));
        }
        return PdfPreview(
          canChangePageFormat: false,
          canChangeOrientation: false,
          allowSharing: true,
          allowPrinting: true,
          initialPageFormat: PdfPageFormat.roll80,
          build: (_) => getIt<PdfReceiptService>().build(sale, state.selectedItems),
        );
      }),
    ),
  );
}
