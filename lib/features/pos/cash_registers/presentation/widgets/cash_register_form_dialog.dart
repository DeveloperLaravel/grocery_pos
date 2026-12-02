
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/cash_register.dart';
import '../bloc/cash_registers_bloc.dart';
import '../bloc/cash_registers_event.dart';

class CashRegisterFormDialog extends StatefulWidget {
  final int storeId;
  final int terminalId;
  final CashRegister? register;

  const CashRegisterFormDialog({
    super.key,
    required this.storeId,
    required this.terminalId,
    this.register,
  });

  @override
  State<CashRegisterFormDialog> createState() =>
      _CashRegisterFormDialogState();
}

class _CashRegisterFormDialogState
    extends State<CashRegisterFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _codeController;
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _drawerController;
  late final TextEditingController _notesController;

  late bool _isActive;
  late bool _isDefault;

  bool get _isEditing => widget.register != null;

  @override
  void initState() {
    super.initState();

    final register = widget.register;

    _codeController = TextEditingController(
      text: register?.registerCode ?? '',
    );
    _nameController = TextEditingController(
      text: register?.name ?? '',
    );
    _descriptionController = TextEditingController(
      text: register?.description ?? '',
    );
    _drawerController = TextEditingController(
      text: register?.drawerCode ?? '',
    );
    _notesController = TextEditingController(
      text: register?.notes ?? '',
    );

    _isActive = register?.isActive ?? true;
    _isDefault = register?.isDefault ?? false;
  }

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _drawerController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'هذا الحقل مطلوب.';
    }
    return null;
  }

  void _save() {
    if (_formKey.currentState?.validate() != true) return;

    final now = DateTime.now();
    final old = widget.register;

    final register = CashRegister(
      id: old?.id,
      terminalId: widget.terminalId,
      storeId: widget.storeId,
      registerCode: _codeController.text.trim(),
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      drawerCode: _drawerController.text.trim().isEmpty
          ? null
          : _drawerController.text.trim(),
      isActive: _isActive,
      isDefault: _isDefault,
      createdBy: old?.createdBy,
      updatedBy: old?.updatedBy,
      createdAt: old?.createdAt ?? now,
      updatedAt: _isEditing ? now : null,
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
    );

    final bloc = context.read<CashRegistersBloc>();

    bloc.add(
      _isEditing
          ? CashRegistersEvent.update(register: register)
          : CashRegistersEvent.create(register: register),
    );

    // The Bloc processes the operation asynchronously.
    // Close the form after dispatch; feedback is shown by the page listener.
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        _isEditing ? 'تعديل صندوق الكاشير' : 'إضافة صندوق كاشير',
      ),
      content: SizedBox(
        width: 480,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _formField(
                  controller: _codeController,
                  label: 'رمز الصندوق',
                  hint: 'مثال: REG-000001',
                  validator: _requiredValidator,
                  icon: Icons.qr_code,
                ),
                const SizedBox(height: 14),
                _formField(
                  controller: _nameController,
                  label: 'اسم الصندوق',
                  hint: 'مثال: صندوق الكاشير الرئيسي',
                  validator: _requiredValidator,
                  icon: Icons.point_of_sale,
                ),
                const SizedBox(height: 14),
                _formField(
                  controller: _drawerController,
                  label: 'رمز درج النقود',
                  hint: 'اختياري',
                  icon: Icons.payments_outlined,
                ),
                const SizedBox(height: 14),
                _formField(
                  controller: _descriptionController,
                  label: 'الوصف',
                  hint: 'وصف مختصر للصندوق',
                  icon: Icons.description_outlined,
                  maxLines: 2,
                ),
                const SizedBox(height: 14),
                _formField(
                  controller: _notesController,
                  label: 'ملاحظات',
                  hint: 'ملاحظات إضافية',
                  icon: Icons.notes,
                  maxLines: 2,
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('الصندوق نشط'),
                  value: _isActive,
                  onChanged: (value) {
                    setState(() => _isActive = value);
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('الصندوق الافتراضي'),
                  subtitle: const Text(
                    'سيصبح الصندوق الافتراضي لهذا الجهاز.',
                  ),
                  value: _isDefault,
                  onChanged: (value) {
                    setState(() => _isDefault = value);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton.icon(
          onPressed: _save,
          icon: const Icon(Icons.save_outlined),
          label: Text(_isEditing ? 'حفظ التعديلات' : 'إضافة الصندوق'),
        ),
      ],
    );
  }

  Widget _formField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon == null ? null : Icon(icon),
        border: const OutlineInputBorder(),
      ),
    );
  }
}
