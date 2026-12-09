import 'dart:async';

import 'package:flutter/material.dart';

import '../../../barcodes/data/models/product_barcode_model.dart';
import '../../../barcodes/domain/entities/product_barcode.dart';
import '../../../barcodes/domain/repositories/product_barcode_repository.dart';

class ProductBarcodesPage extends StatefulWidget {
  final int productId;
  final String? productName;
  final ProductBarcodeRepository repository;

  const ProductBarcodesPage({
    super.key,
    required this.productId,
    required this.repository,
    this.productName,
  });

  @override
  State<ProductBarcodesPage> createState() => _ProductBarcodesPageState();
}

class _ProductBarcodesPageState extends State<ProductBarcodesPage> {
  StreamSubscription<List<ProductBarcode>>? _subscription;
  List<ProductBarcode> _barcodes = const [];
  String? _errorMessage;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _watchBarcodes();
  }

  void _watchBarcodes() {
    try {
      _subscription = widget.repository
          .watchProductBarcodes(widget.productId)
          .listen(
        (barcodes) {
          if (!mounted) return;
          setState(() {
            _barcodes = barcodes;
            _isLoading = false;
            _errorMessage = null;
          });
        },
        onError: (Object error) {
          if (!mounted) return;
          setState(() {
            _isLoading = false;
            _errorMessage = error.toString();
          });
        },
      );
    } catch (error) {
      _isLoading = false;
      _errorMessage = error.toString();
    }
  }

  Future<void> _addBarcode() async {
    final controller = TextEditingController();
    final barcode = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('إضافة باركود'),
        content: TextField(
          controller: controller,
          autofocus: true,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(
            labelText: 'الباركود',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (value) {
            final normalized = value.trim();
            if (normalized.isNotEmpty) {
              Navigator.pop(dialogContext, normalized);
            }
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () {
              final normalized = controller.text.trim();
              if (normalized.isNotEmpty) {
                Navigator.pop(dialogContext, normalized);
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (!mounted || barcode == null || barcode.isEmpty) return;

    final now = DateTime.now();
    final newBarcode = ProductBarcodeModel(
      id: 0,
      productId: widget.productId,
      barcode: barcode,
      barcodeType: 'internal',
      source: 'manual',
      isDefault: _barcodes.isEmpty,
      isActive: true,
      createdAt: now,
      updatedAt: now,
    );

    await _runAction(
      () async {
        await widget.repository.insertProductBarcode(newBarcode);
      },
      successMessage: 'تمت إضافة الباركود',
    );
  }

  Future<void> _setDefault(ProductBarcode barcode) {
    return _runAction(
      () => widget.repository.setDefaultBarcode(
        productId: widget.productId,
        barcodeId: barcode.id,
      ),
      successMessage: 'تم تعيين الباركود الافتراضي',
    );
  }

  Future<void> _toggleActive(
    ProductBarcode barcode,
    bool isActive,
  ) {
    return _runAction(
      () async {
        final updated = await widget.repository.toggleProductBarcode(
          id: barcode.id,
          isActive: isActive,
        );
        if (!updated) {
          throw StateError('تعذر تحديث حالة الباركود');
        }
      },
      successMessage: isActive
          ? 'تم تفعيل الباركود'
          : 'تم إيقاف الباركود',
    );
  }

  Future<void> _deleteBarcode(ProductBarcode barcode) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الباركود'),
        content: Text('هل تريد حذف الباركود "${barcode.barcode}"؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (!mounted || confirmed != true) return;

    await _runAction(
      () async {
        final deleted =
            await widget.repository.deleteProductBarcode(barcode.id);
        if (!deleted) {
          throw StateError('لم يتم العثور على الباركود لحذفه');
        }
      },
      successMessage: 'تم حذف الباركود',
    );
  }

  Future<void> _runAction(
    Future<void> Function() action, {
    required String successMessage,
  }) async {
    try {
      await action();
      if (mounted) _showMessage(successMessage);
    } catch (error) {
      if (mounted) _showMessage('تعذر تنفيذ العملية: $error', isError: true);
    }
  }

  void _showMessage(String message, {bool isError = false}) {
    final colors = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? colors.error : colors.primary,
        ),
      );
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.productName == null
              ? 'باركود المنتج'
              : 'باركود ${widget.productName}',
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      _errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : _barcodes.isEmpty
                  ? const Center(child: Text('لا توجد باركودات لهذا المنتج'))
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: _barcodes.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: 8),
                      itemBuilder: (context, index) {
                        final barcode = _barcodes[index];
                        return Card(
                          child: ListTile(
                            leading: Icon(
                              Icons.qr_code_2_rounded,
                              color: barcode.isActive
                                  ? colors.primary
                                  : colors.onSurfaceVariant,
                            ),
                            title: Text(
                              barcode.barcode,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Text(
                              [
                                barcode.barcodeType,
                                if (barcode.isDefault) 'افتراضي',
                                if (!barcode.isActive) 'متوقف',
                              ].join(' • '),
                            ),
                            trailing: PopupMenuButton<String>(
                              tooltip: 'إجراءات الباركود',
                              onSelected: (action) {
                                switch (action) {
                                  case 'default':
                                    _setDefault(barcode);
                                  case 'toggle':
                                    _toggleActive(
                                      barcode,
                                      !barcode.isActive,
                                    );
                                  case 'delete':
                                    _deleteBarcode(barcode);
                                }
                              },
                              itemBuilder: (context) => [
                                if (!barcode.isDefault)
                                  const PopupMenuItem(
                                    value: 'default',
                                    child: Text('تعيين كافتراضي'),
                                  ),
                                PopupMenuItem(
                                  value: 'toggle',
                                  child: Text(
                                    barcode.isActive ? 'إيقاف' : 'تفعيل',
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Text('حذف'),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'product-barcodes-add',
        onPressed: _addBarcode,
        icon: const Icon(Icons.add),
        label: const Text('إضافة باركود'),
      ),
    );
  }
}
