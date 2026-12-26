import '../../../../app/di/injection.dart';
import '../../../../core/printer/pdf_receipt_service.dart';
import 'package:flutter/material.dart';

import 'package:pdf/pdf.dart';

import 'package:printing/printing.dart';

import '../../domain/entities/sale.dart';
import '../../domain/entities/sale_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sales_bloc.dart';
import '../bloc/sales_event.dart';
import '../bloc/sales_state.dart';

class ReceiptPrintPreviewPage extends StatelessWidget {
  final int saleId;
  const ReceiptPrintPreviewPage({super.key, required this.saleId});

  @override
  Widget build(BuildContext context) => BlocProvider(
        key: ValueKey(saleId),
        create: (_) =>
            getIt<SalesBloc>()..add(SalesEvent.detailsRequested(saleId)),
        child: _InvoiceView(saleId),
      );
}

class _InvoiceView extends StatefulWidget {
  final int saleId;
  const _InvoiceView(this.saleId);

  @override
  State<_InvoiceView> createState() => _InvoiceViewState();
}

class _InvoiceViewState extends State<_InvoiceView> {
  SalesState get _state => context.read<SalesBloc>().state;
  Sale? get _sale => _state.selectedSale;
  List<SaleItem> get _items => _state.selectedItems;
  bool get _loading =>
      _state.isLoadingDetails || (_sale == null && _error == null);
  String? get _error => _state.errorMessage;

  Future<void> _loadSale() async {
    final bloc = context.read<SalesBloc>();
    final done = bloc.stream
        .firstWhere((s) => !s.isLoadingDetails, orElse: () => bloc.state);
    bloc.add(SalesEvent.detailsRequested(widget.saleId));
    await done;
  }

  @override
  Widget build(BuildContext context) {
    context.watch<SalesBloc>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('معاينة الفاتورة'),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: TextButton(
                  onPressed: _loadSale,
                  child: Text('$_error • إعادة المحاولة'),
                ))
              : PdfPreview(
                  canChangePageFormat: false,
                  canChangeOrientation: false,
                  allowSharing: true,
                  allowPrinting: true,
                  initialPageFormat: PdfPageFormat.roll80,
                  build: (_) =>
                      getIt<PdfReceiptService>().build(_sale!, _items),
                ),
    );
  }
}
