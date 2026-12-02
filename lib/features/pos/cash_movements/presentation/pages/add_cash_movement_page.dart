
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/theme/app_colors.dart';
import '../bloc/cash_movements_bloc.dart';
import '../bloc/cash_movements_event.dart';
import '../bloc/cash_movements_state.dart';

class AddCashMovementPage extends StatefulWidget {
  final int shiftId;
  final int registerId;

  const AddCashMovementPage({
    super.key,
    required this.shiftId,
    required this.registerId,
  });

  @override
  State<AddCashMovementPage> createState() =>
      _AddCashMovementPageState();
}

class _AddCashMovementPageState
    extends State<AddCashMovementPage> {
  final _formKey = GlobalKey<FormState>();

  final _amountController = TextEditingController();
  final _reasonController = TextEditingController();
  final _descriptionController = TextEditingController();

  String _movementType = 'cash_in';
  String _paymentMethod = 'cash';

  bool _submitted = false;

  static const _movementTypes = [
    ('cash_in', 'إيداع نقدي', Icons.south_west_rounded),
    ('cash_out', 'سحب نقدي', Icons.north_east_rounded),
    ('expense', 'مصروف', Icons.shopping_bag_outlined),
    ('refund', 'استرجاع مبلغ', Icons.reply_rounded),
    ('adjustment', 'تسوية نقدية', Icons.tune_rounded),
  ];

  static const _paymentMethods = [
    ('cash', 'نقدي'),
    ('card', 'بطاقة'),
    ('bank_transfer', 'تحويل مصرفي'),
    ('other', 'أخرى'),
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _reasonController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String _generateMovementNumber() {
    return 'CM-${DateTime.now().microsecondsSinceEpoch}';
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final amount = double.tryParse(
      _amountController.text.trim(),
    );

    if (amount == null || amount <= 0) return;

    setState(() => _submitted = true);

    context.read<CashMovementsBloc>().add(
          CashMovementsEvent.create(
            shiftId: widget.shiftId,
            registerId: widget.registerId,
            movementNumber: _generateMovementNumber(),
            movementType: _movementType,
            amount: amount,
            reason: _reasonController.text.trim(),
            description: _descriptionController.text.trim().isEmpty
                ? null
                : _descriptionController.text.trim(),
            paymentMethod: _paymentMethod,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('إضافة حركة نقدية'),
      ),
      body: BlocConsumer<CashMovementsBloc, CashMovementsState>(
        listenWhen: (previous, current) =>
            previous.isCreating != current.isCreating ||
            previous.successMessage != current.successMessage ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          if (state.successMessage != null &&
              state.successMessage!.isNotEmpty &&
              _submitted) {
            _submitted = false;

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: AppColors.success,
              ),
            );

            Navigator.of(context).pop(true);
          }

          if (state.errorMessage != null &&
              state.hasError) {
            _submitted = false;

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildHeader(colors),

                const SizedBox(height: 22),

                _sectionTitle('نوع الحركة'),

                const SizedBox(height: 12),

                _buildMovementTypes(),

                const SizedBox(height: 22),

                _sectionTitle('بيانات الحركة'),

                const SizedBox(height: 12),

                TextFormField(
                  controller: _amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'^\d*\.?\d{0,3}'),
                    ),
                  ],
                  decoration: const InputDecoration(
                    labelText: 'المبلغ',
                    hintText: '0.000',
                    prefixIcon: Icon(Icons.payments_outlined),
                    suffixText: 'د.ل',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'أدخل المبلغ.';
                    }

                    final amount = double.tryParse(value);

                    if (amount == null || amount <= 0) {
                      return 'أدخل مبلغاً صحيحاً أكبر من صفر.';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _reasonController,
                  maxLength: 250,
                  decoration: const InputDecoration(
                    labelText: 'سبب الحركة',
                    hintText: 'أدخل سبب تسجيل الحركة',
                    prefixIcon: Icon(Icons.edit_note_rounded),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'سبب الحركة مطلوب.';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10),

                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'الوصف الإضافي',
                    hintText: 'ملاحظات إضافية (اختياري)',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.notes_rounded),
                  ),
                ),

                const SizedBox(height: 20),

                _sectionTitle('طريقة الدفع'),

                const SizedBox(height: 12),

                _buildPaymentMethods(),

                const SizedBox(height: 20),

                _buildInformationCard(colors),

                const SizedBox(height: 24),

                SizedBox(
                  height: 52,
                  child: FilledButton.icon(
                    onPressed: state.isCreating ? null : _submit,
                    icon: state.isCreating
                        ? const SizedBox(
                            width: 19,
                            height: 19,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.check_circle_outline),
                    label: Text(
                      state.isCreating
                          ? 'جارٍ تسجيل الحركة...'
                          : 'تسجيل الحركة النقدية',
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader(ColorScheme colors) {
    final isIn = _movementType == 'cash_in';

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: (isIn ? AppColors.success : AppColors.warning)
            .withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: (isIn ? AppColors.success : AppColors.warning)
              .withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isIn
                ? Icons.add_card_rounded
                : Icons.account_balance_wallet_rounded,
            size: 32,
            color: isIn ? AppColors.success : AppColors.warning,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'تسجيل حركة جديدة',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'الوردية رقم ${widget.shiftId} • الصندوق رقم ${widget.registerId}',
                  style: TextStyle(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildMovementTypes() {
    final colors = Theme.of(context).colorScheme;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _movementTypes.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.5,
      ),
      itemBuilder: (context, index) {
        final item = _movementTypes[index];
        final selected = _movementType == item.$1;

        return InkWell(
          borderRadius: BorderRadius.circular(13),
          onTap: () {
            setState(() => _movementType = item.$1);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: selected
                  ? colors.primary.withValues(alpha: 0.10)
                  : colors.surface,
              borderRadius: BorderRadius.circular(13),
              border: Border.all(
                color: selected
                    ? colors.primary
                    : colors.outlineVariant,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  item.$3,
                  size: 20,
                  color: selected
                      ? colors.primary
                      : colors.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.$2,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight:
                          selected ? FontWeight.bold : FontWeight.w500,
                      color: selected
                          ? colors.primary
                          : colors.onSurface,
                    ),
                  ),
                ),
                if (selected)
                  Icon(
                    Icons.check_circle_rounded,
                    size: 16,
                    color: colors.primary,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildPaymentMethods() {
    return DropdownButtonFormField<String>(
      initialValue: _paymentMethod,
      decoration: const InputDecoration(
        labelText: 'طريقة الدفع',
        prefixIcon: Icon(Icons.credit_card_rounded),
      ),
      items: _paymentMethods.map((method) {
        return DropdownMenuItem(
          value: method.$1,
          child: Text(method.$2),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() => _paymentMethod = value);
        }
      },
    );
  }

  Widget _buildInformationCard(ColorScheme colors) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: colors.primary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'سيتم تسجيل الحركة في سجل الصندوق. لا يمكن تعديلها أو حذفها بعد التسجيل، ويمكن إلغاؤها مع الاحتفاظ بسجلها.',
              style: TextStyle(
                fontSize: 11,
                height: 1.8,
                color: colors.onSurface,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
