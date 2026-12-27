import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:grocery_pos/app/di/injection.dart';

import '../../domain/entities/pos_settings.dart';
import '../bloc/pos_settings_bloc.dart';
import '../bloc/pos_settings_event.dart';
import '../bloc/pos_settings_state.dart';

class PosSettingsPage extends StatelessWidget {
  final int terminalId;
  final int storeId;

  const PosSettingsPage({
    super.key,
    required this.terminalId,
    required this.storeId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PosSettingsBloc>(),
      child: _PosSettingsView(
        terminalId: terminalId,
        storeId: storeId,
      ),
    );
  }
}

class _PosSettingsView extends StatefulWidget {
  final int terminalId;
  final int storeId;

  const _PosSettingsView({
    required this.terminalId,
    required this.storeId,
  });

  @override
  State<_PosSettingsView> createState() => _PosSettingsViewState();
}

class _PosSettingsViewState extends State<_PosSettingsView>
    with SingleTickerProviderStateMixin {
  late PosSetting _draft;
  PosSetting? _lastSynced;

  late final TextEditingController _currencyCodeController;
  late final TextEditingController _currencySymbolController;
  late final TextEditingController _maxDiscountController;

  late final TabController _tabController;

  @override
  void initState() {
    super.initState();

    _draft = _defaultSettings();

    _currencyCodeController = TextEditingController(
      text: _draft.currencyCode,
    );

    _currencySymbolController = TextEditingController(
      text: _draft.currencySymbol,
    );

    _maxDiscountController = TextEditingController(
      text: _draft.maxDiscountPercent.toString(),
    );

    _tabController = TabController(
      length: 6,
      vsync: this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<PosSettingsBloc>().add(
            PosSettingsEvent.watch(
              terminalId: widget.terminalId,
            ),
          );
    });
  }

  PosSetting _defaultSettings() {
    return PosSetting(
      id: 0,
      terminalId: widget.terminalId,
      storeId: widget.storeId,
      createdAt: DateTime.now(),
    );
  }

  @override
  void dispose() {
    _currencyCodeController.dispose();
    _currencySymbolController.dispose();
    _maxDiscountController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  // =========================================================
  // Update Draft
  // =========================================================

  void _updateDraft(PosSetting settings) {
    setState(() {
      _draft = settings;
    });
  }

  void _syncControllers(PosSetting settings) {
    if (_currencyCodeController.text != settings.currencyCode) {
      _currencyCodeController.text = settings.currencyCode;
    }

    if (_currencySymbolController.text != settings.currencySymbol) {
      _currencySymbolController.text = settings.currencySymbol;
    }

    final discount = settings.maxDiscountPercent.toString();

    if (_maxDiscountController.text != discount) {
      _maxDiscountController.text = discount;
    }
  }

  // =========================================================
  // Save Settings
  // =========================================================

  void _saveSettings() {
    FocusScope.of(context).unfocus();

    final discount = double.tryParse(
      _maxDiscountController.text.trim(),
    );

    if (discount == null || !discount.isFinite || discount < 0 || discount > 100) {
      _showMessage(
        'نسبة الخصم يجب أن تكون بين 0 و100.',
        isError: true,
      );
      return;
    }

    final settings = _draft.copyWith(
      currencyCode: _currencyCodeController.text.trim(),
      currencySymbol: _currencySymbolController.text.trim(),
      maxDiscountPercent: discount,
      terminalId: widget.terminalId,
      storeId: widget.storeId,
    );

    final bloc = context.read<PosSettingsBloc>();

    if (bloc.state.isSaving || bloc.state.isUpdating) {
      return;
    }

    if (bloc.state.settings == null) {
      bloc.add(
        PosSettingsEvent.save(
          settings: settings,
        ),
      );
    } else {
      bloc.add(
        PosSettingsEvent.update(
          settings: settings.copyWith(
            id: bloc.state.settings!.id,
            createdAt: bloc.state.settings!.createdAt,
          ),
        ),
      );
    }
  }

  // =========================================================
  // SnackBar
  // =========================================================

  void _showMessage(
    String message, {
    bool isError = false,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
          backgroundColor: isError
              ? Theme.of(context).colorScheme.error
              : Theme.of(context).colorScheme.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  // =========================================================
  // Build
  // =========================================================

  @override
  Widget build(BuildContext context) {
    // final colors = Theme.of(context).colorScheme;

    return BlocConsumer<PosSettingsBloc, PosSettingsState>(
      listenWhen: (before, after) =>
          before.settings != after.settings ||
          before.successMessage != after.successMessage ||
          before.errorMessage != after.errorMessage,
      listener: (context, state) {
        if (state.settings != null && !state.isSaving &&
            !state.isUpdating && state.errorMessage == null &&
            (_lastSynced != state.settings || state.successMessage != null)) {
          _lastSynced = state.settings;
          _draft = state.settings!;
          _syncControllers(_draft);
        }

        if (state.successMessage != null) {
          _showMessage(state.successMessage!);

          context.read<PosSettingsBloc>().add(
                const PosSettingsEvent.clearMessages(),
              );
        }

        if (state.errorMessage != null) {
          _showMessage(
            state.errorMessage!,
            isError: true,
          );

          context.read<PosSettingsBloc>().add(
                const PosSettingsEvent.clearMessages(),
              );
        }
      },
      builder: (context, state) {
        final isBusy = state.isSaving || state.isUpdating;

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            title: const Text('إعدادات نقطة البيع'),
            actions: [
              IconButton(
                tooltip: 'تحديث الإعدادات',
                onPressed: state.isLoading || isBusy
                    ? null
                    : () {
                        context.read<PosSettingsBloc>().add(
                              PosSettingsEvent.watch(
                                terminalId: widget.terminalId,
                              ),
                            );
                      },
                icon: const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 8),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(58),
              child: _buildTabs(),
            ),
          ),
          body: Column(
            children: [
              _buildHeader(state),
              if (state.isLoading) const LinearProgressIndicator(minHeight: 2),
              Expanded(
                child: AbsorbPointer(absorbing: isBusy || state.isLoading, child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildGeneralTab(),
                    _buildReceiptTab(),
                    _buildSalesTab(),
                    _buildShiftsTab(),
                    _buildPaymentsTab(),
                    _buildBarcodeTab(),
                  ],
                )),
              ),
            ],
          ),
          bottomNavigationBar: _buildSaveBar(
            isBusy: isBusy,
            state: state,
          ),
        );
      },
    );
  }

  // =========================================================
  // Tabs
  // =========================================================

  Widget _buildTabs() {
    return TabBar(
      controller: _tabController,
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.transparent,
      labelStyle: const TextStyle(
        fontFamily: 'Cairo',
        fontWeight: FontWeight.bold,
        fontSize: 12,
      ),
      unselectedLabelStyle: const TextStyle(
        fontFamily: 'Cairo',
        fontSize: 12,
      ),
      tabs: const [
        Tab(
          icon: Icon(Icons.tune_rounded),
          text: 'عام',
        ),
        Tab(
          icon: Icon(Icons.receipt_long_rounded),
          text: 'الفواتير',
        ),
        Tab(
          icon: Icon(Icons.shopping_cart_rounded),
          text: 'المبيعات',
        ),
        Tab(
          icon: Icon(Icons.access_time_rounded),
          text: 'الورديات',
        ),
        Tab(
          icon: Icon(Icons.account_balance_wallet_rounded),
          text: 'المدفوعات',
        ),
        Tab(
          icon: Icon(Icons.qr_code_scanner_rounded),
          text: 'الباركود',
        ),
      ],
    );
  }

  // =========================================================
  // Header
  // =========================================================

  Widget _buildHeader(PosSettingsState state) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 14, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.point_of_sale_rounded,
              color: colors.primary,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'إعدادات جهاز نقطة البيع',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Cairo',
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'الجهاز #${widget.terminalId}  •  المخزن #${widget.storeId}',
                  style: TextStyle(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                    fontFamily: 'Cairo',
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: state.settings != null
                  ? colors.primaryContainer
                  : colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              state.settings != null ? 'محفوظ' : 'إعدادات جديدة',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
                color: state.settings != null
                    ? colors.onPrimaryContainer
                    : colors.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // General Tab
  // =========================================================

  Widget _buildGeneralTab() {
    return _tabContent(
      children: [
        _section(
          title: 'إعدادات العملة',
          subtitle: 'حدد العملة المستخدمة في فواتير ومبيعات المتجر',
          icon: Icons.currency_exchange_rounded,
          children: [
            _textField(
              controller: _currencyCodeController,
              label: 'رمز العملة',
              hint: 'LYD',
              icon: Icons.language_rounded,
              onChanged: (value) {
                _draft = _draft.copyWith(
                  currencyCode: value,
                );
              },
            ),
            _textField(
              controller: _currencySymbolController,
              label: 'علامة العملة',
              hint: 'د.ل',
              icon: Icons.attach_money_rounded,
              onChanged: (value) {
                _draft = _draft.copyWith(
                  currencySymbol: value,
                );
              },
            ),
          ],
        ),
        _section(
          title: 'إعدادات تأكيد العمليات',
          subtitle: 'التحكم في سلوك النظام أثناء البيع',
          icon: Icons.settings_suggest_rounded,
          children: [
            _switchTile(
              title: 'مراجعة البيع النقدي المباشر',
              subtitle: 'عند الإيقاف يتطلب الدفع النقدي المطابق ضغطة اعتماد واحدة. تبقى المراجعة عند اختيار عميل أو وجود باقي أو خصم أو ضريبة.',
              value: _draft.confirmBeforeSale,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(confirmBeforeSale: value),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================
  // Receipt Tab
  // =========================================================

  Widget _buildReceiptTab() {
    return _tabContent(
      children: [
        _section(
          title: 'تنسيق الفاتورة',
          subtitle: 'اختر حجم الفاتورة المستخدم عند الطباعة',
          icon: Icons.receipt_long_rounded,
          children: [
            _dropdown<String>(
              label: 'حجم الفاتورة',
              value: _draft.receiptFormat,
              items: const [
                DropdownMenuItem(
                  value: 'thermal58',
                  child: Text('حراري 58mm'),
                ),
                DropdownMenuItem(
                  value: 'thermal80',
                  child: Text('حراري 80mm'),
                ),
                DropdownMenuItem(
                  value: 'A4',
                  child: Text('ورق A4'),
                ),
              ],
              onChanged: (value) {
                if (value == null) return;

                _updateDraft(
                  _draft.copyWith(receiptFormat: value),
                );
              },
            ),
          ],
        ),
        _section(
          title: 'خيارات الطباعة',
          subtitle: 'إدارة طباعة الفواتير ومحتوياتها',
          icon: Icons.print_rounded,
          children: [
            _switchTile(
              title: 'الطباعة التلقائية',
              subtitle: 'تفعيل الطباعة التلقائية للفواتير',
              value: _draft.autoPrintReceipt,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(autoPrintReceipt: value),
                );
              },
            ),
            _switchTile(
              title: 'الطباعة بعد الدفع',
              subtitle: 'طباعة الفاتورة مباشرة بعد إتمام الدفع',
              value: _draft.printAfterPayment,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(printAfterPayment: value),
                );
              },
            ),
            _switchTile(
              title: 'إظهار شعار المتجر',
              subtitle: 'إظهار شعار المتجر في الفاتورة',
              value: _draft.showLogo,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(showLogo: value),
                );
              },
            ),
            _switchTile(
              title: 'إظهار باركود الفاتورة',
              subtitle: 'طباعة باركود الفاتورة',
              value: _draft.showBarcode,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(showBarcode: value),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================
  // Sales Tab
  // =========================================================

  Widget _buildSalesTab() {
    return _tabContent(
      children: [
        _section(
          title: 'إعدادات البيع',
          subtitle: 'التحكم في السماح بتنفيذ عمليات البيع',
          icon: Icons.shopping_cart_rounded,
          children: [
            _switchTile(
              title: 'السماح بالمخزون السالب',
              subtitle: 'السماح بالبيع حتى عند نفاد المخزون',
              value: _draft.allowNegativeStock,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(allowNegativeStock: value),
                );
              },
            ),
            _switchTile(
              title: 'السماح بتعديل السعر',
              subtitle: 'السماح للكاشير بتغيير سعر المنتج',
              value: _draft.allowPriceEdit,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(allowPriceEdit: value),
                );
              },
            ),
            _switchTile(
              title: 'اشتراط اختيار العميل',
              subtitle: 'منع إتمام البيع دون تحديد العميل',
              value: _draft.requireCustomer,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(requireCustomer: value),
                );
              },
            ),
          ],
        ),
        _section(
          title: 'الخصومات',
          subtitle: 'تحديد صلاحيات الخصم والحد الأقصى',
          icon: Icons.discount_rounded,
          children: [
            _switchTile(
              title: 'السماح بالخصومات',
              subtitle: 'تفعيل الخصم على المنتجات والفواتير',
              value: _draft.allowDiscount,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(allowDiscount: value),
                );
              },
            ),
            _textField(
              controller: _maxDiscountController,
              label: 'أقصى نسبة خصم',
              hint: '100',
              icon: Icons.percent_rounded,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*\.?\d*'),
                ),
              ],
              onChanged: (value) {
                final parsed = double.tryParse(value);

                if (parsed != null) {
                  _draft = _draft.copyWith(
                    maxDiscountPercent: parsed,
                  );
                }
              },
            ),
            const _InfoTile(
              message: 'يجب أن تكون نسبة الخصم بين 0 و100.',
            ),
          ],
        ),
        _section(
          title: 'الفواتير المعلقة',
          subtitle: 'إدارة عمليات البيع المؤجلة',
          icon: Icons.pause_circle_outline_rounded,
          children: [
            _switchTile(
              title: 'السماح بتعليق الفواتير',
              subtitle: 'حفظ السلة لاستكمال البيع لاحقاً',
              value: _draft.allowHeldSales,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(allowHeldSales: value),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================
  // Shifts Tab
  // =========================================================

  Widget _buildShiftsTab() {
    return _tabContent(
      children: [
        _section(
          title: 'إدارة الورديات',
          subtitle: 'التحكم في فتح وإغلاق ورديات الكاشير',
          icon: Icons.access_time_filled_rounded,
          children: [
            _switchTile(
              title: 'اشتراط فتح وردية',
              subtitle: 'منع البيع قبل فتح وردية الكاشير',
              value: _draft.requireOpenShift,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(requireOpenShift: value),
                );
              },
            ),
            _switchTile(
              title: 'اشتراط عد النقدية عند الإغلاق',
              subtitle: 'إلزام الكاشير بإدخال النقدية الفعلية',
              value: _draft.requireClosingCount,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(requireClosingCount: value),
                );
              },
            ),
            _switchTile(
              title: 'السماح بورديات متعددة',
              subtitle: 'السماح بأكثر من وردية حسب إعدادات النظام',
              value: _draft.allowMultipleShifts,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(allowMultipleShifts: value),
                );
              },
            ),
          ],
        ),
        _section(
          title: 'تنبيهات الورديات',
          subtitle: 'تذكير بإجراءات الوردية',
          icon: Icons.notifications_active_outlined,
          children: const [
            _InfoTile(
              message:
                  'تفعيل اشتراط فتح الوردية يساعد على ضبط الحركات النقدية وربطها بالكاشير.',
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================
  // Payments Tab
  // =========================================================

  Widget _buildPaymentsTab() {
    return _tabContent(
      children: [
        _section(
          title: 'طريقة الدفع الافتراضية',
          subtitle: 'تحديد وسيلة الدفع المحددة تلقائياً',
          icon: Icons.account_balance_wallet_rounded,
          children: [
            _dropdown<String>(
              label: 'طريقة الدفع',
              value: _draft.defaultPaymentMethod,
              items: const [
                DropdownMenuItem(
                  value: 'cash',
                  child: Text('نقدي'),
                ),
                DropdownMenuItem(
                  value: 'card',
                  child: Text('بطاقة مصرفية'),
                ),
                DropdownMenuItem(
                  value: 'bank_transfer',
                  child: Text('تحويل مصرفي'),
                ),
              ],
              onChanged: (value) {
                if (value == null) return;

                _updateDraft(
                  _draft.copyWith(
                    defaultPaymentMethod: value,
                  ),
                );
              },
            ),
          ],
        ),
        _section(
          title: 'خيارات الدفع',
          subtitle: 'التحكم في طرق تحصيل قيمة الفواتير',
          icon: Icons.payments_rounded,
          children: [
            _switchTile(
              title: 'السماح بالدفع المختلط',
              subtitle: 'الدفع باستخدام أكثر من طريقة',
              value: _draft.allowMixedPayments,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(allowMixedPayments: value),
                );
              },
            ),
            _switchTile(
              title: 'السماح بالبيع الآجل',
              subtitle: 'السماح بتسجيل فواتير غير مدفوعة بالكامل',
              value: _draft.allowCreditSales,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(allowCreditSales: value),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================
  // Barcode Tab
  // =========================================================

  Widget _buildBarcodeTab() {
    return _tabContent(
      children: [
        _section(
          title: 'إعدادات الباركود',
          subtitle: 'التحكم في البحث عن المنتجات بالباركود',
          icon: Icons.qr_code_scanner_rounded,
          children: [
            _switchTile(
              title: 'الإضافة بالباركود عند الضغط على Enter',
              subtitle: 'عند الإيقاف تظهر نتيجة البحث وتضيف المنتج بالضغط عليه.',
              value: _draft.autoSearchBarcode,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(autoSearchBarcode: value),
                );
              },
            ),
          ],
        ),
        _section(
          title: 'إعدادات سلة البيع',
          subtitle: 'التحكم في سلوك السلة بعد إتمام البيع',
          icon: Icons.shopping_basket_outlined,
          children: [
            _switchTile(
              title: 'تفريغ السلة بعد البيع',
              subtitle: 'حذف المنتجات من السلة بعد إتمام الفاتورة',
              value: _draft.clearCartAfterSale,
              onChanged: (value) {
                _updateDraft(
                  _draft.copyWith(clearCartAfterSale: value),
                );
              },
            ),
          ],
        ),
      ],
    );
  }

  // =========================================================
  // Common Tab Content
  // =========================================================

  Widget _tabContent({
    required List<Widget> children,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth > 900 ? 850.0 : double.infinity;

        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: maxWidth,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: children,
              ),
            ),
          ),
        );
      },
    );
  }

  // =========================================================
  // Section
  // =========================================================

  Widget _section({
    required String title,
    required String subtitle,
    required IconData icon,
    required List<Widget> children,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: colors.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: colors.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontFamily: 'Cairo',
                        fontSize: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(
            color: colors.outlineVariant.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  // =========================================================
  // Switch Tile
  // =========================================================

  Widget _switchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    final colors = Theme.of(context).colorScheme;

    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 2),
      value: value,
      onChanged: onChanged,
      // ignore: deprecated_member_use
      activeColor: colors.primary,
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 11,
          color: colors.onSurfaceVariant,
        ),
      ),
    );
  }

  // =========================================================
  // Text Field
  // =========================================================

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required ValueChanged<String> onChanged,
    TextInputType keyboardType = TextInputType.text,
    List<TextInputFormatter>? inputFormatters,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        style: const TextStyle(
          fontFamily: 'Cairo',
          fontSize: 13,
        ),
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon),
        ),
      ),
    );
  }

  // =========================================================
  // Dropdown
  // =========================================================

  Widget _dropdown<T>({
    required String label,
    required T value,
    required List<DropdownMenuItem<T>> items,
    required ValueChanged<T?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<T>(
        // ignore: deprecated_member_use
        value: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: label,
        ),
        items: items,
        onChanged: onChanged,
      ),
    );
  }

  // =========================================================
  // Save Bar
  // =========================================================

  Widget _buildSaveBar({
    required bool isBusy,
    required PosSettingsState state,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          top: BorderSide(
            color: colors.outlineVariant.withValues(alpha: 0.6),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 850,
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: isBusy
                        ? null
                        : () {
                            _updateDraft(_defaultSettings());

                            _currencyCodeController.text = 'LYD';
                            _currencySymbolController.text = 'د.ل';
                            _maxDiscountController.text = '100';

                            _showMessage(
                              'تمت إعادة القيم الافتراضية في الصفحة. اضغط حفظ لتطبيقها.',
                            );
                          },
                    icon: const Icon(Icons.restart_alt_rounded),
                    label: const Text(
                      'استعادة الافتراضي',
                      style: TextStyle(
                        fontFamily: 'Cairo',
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: isBusy || state.isLoading ? null : _saveSettings,
                    icon: isBusy
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              
                            ),
                          )
                        : const Icon(Icons.save_rounded),
                    label: Text(
                      isBusy ? 'جارٍ الحفظ...' : 'حفظ الإعدادات',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// =============================================================
// Information Tile
// =============================================================

class _InfoTile extends StatelessWidget {
  final String message;

  const _InfoTile({
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            size: 19,
            color: colors.primary,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                color: colors.onSurface,
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
