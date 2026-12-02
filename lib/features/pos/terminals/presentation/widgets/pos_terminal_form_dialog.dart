
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pos_terminal.dart';
import '../bloc/pos_terminals_bloc.dart';
import '../bloc/pos_terminals_event.dart';

class PosTerminalFormDialog extends StatefulWidget {
  final int? storeId;
  final PosTerminal? terminal;

  const PosTerminalFormDialog({
    super.key,
    this.storeId,
    this.terminal,
  });

  @override
  State<PosTerminalFormDialog> createState() =>
      _PosTerminalFormDialogState();
}

class _PosTerminalFormDialogState
    extends State<PosTerminalFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _storeIdController;
  late final TextEditingController _codeController;
  late final TextEditingController _nameController;
  late final TextEditingController _deviceIdController;
  late final TextEditingController _deviceNameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _osController;
  late final TextEditingController _versionController;
  late final TextEditingController _notesController;

  late bool _isActive;
  late bool _isDefault;

  bool get _isEditing => widget.terminal != null;

  @override
  void initState() {
    super.initState();

    final terminal = widget.terminal;

    _storeIdController = TextEditingController(
      text: (terminal?.storeId ?? widget.storeId)?.toString() ?? '',
    );

    _codeController = TextEditingController(
      text: terminal?.terminalCode ?? '',
    );

    _nameController = TextEditingController(
      text: terminal?.name ?? '',
    );

    _deviceIdController = TextEditingController(
      text: terminal?.deviceId ?? '',
    );

    _deviceNameController = TextEditingController(
      text: terminal?.deviceName ?? '',
    );

    _descriptionController = TextEditingController(
      text: terminal?.description ?? '',
    );

    _osController = TextEditingController(
      text: terminal?.operatingSystem ?? '',
    );

    _versionController = TextEditingController(
      text: terminal?.appVersion ?? '',
    );

    _notesController = TextEditingController(
      text: terminal?.notes ?? '',
    );

    _isActive = terminal?.isActive ?? true;
    _isDefault = terminal?.isDefault ?? false;
  }

  @override
  void dispose() {
    _storeIdController.dispose();
    _codeController.dispose();
    _nameController.dispose();
    _deviceIdController.dispose();
    _deviceNameController.dispose();
    _descriptionController.dispose();
    _osController.dispose();
    _versionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'هذا الحقل مطلوب';
    }
    return null;
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final storeId = int.tryParse(
      _storeIdController.text.trim(),
    );

    if (storeId == null || storeId <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('رقم المتجر غير صحيح'),
        ),
      );
      return;
    }

    final bloc = context.read<PosTerminalsBloc>();

    if (_isEditing) {
      final terminal = widget.terminal!;

      bloc.add(
        PosTerminalsEvent.update(
          terminal: terminal.copyWith(
            storeId: storeId,
            terminalCode: _codeController.text.trim(),
            name: _nameController.text.trim(),
            deviceId: _nullable(_deviceIdController.text),
            deviceName: _nullable(_deviceNameController.text),
            description: _nullable(_descriptionController.text),
            operatingSystem: _nullable(_osController.text),
            appVersion: _nullable(_versionController.text),
            isActive: _isActive,
            isDefault: _isDefault,
            notes: _nullable(_notesController.text),
            updatedAt: DateTime.now(),
          ),
        ),
      );
    } else {
      bloc.add(
        PosTerminalsEvent.create(
          storeId: storeId,
          terminalCode: _codeController.text.trim(),
          name: _nameController.text.trim(),
          deviceId: _nullable(_deviceIdController.text),
          deviceName: _nullable(_deviceNameController.text),
          description: _nullable(_descriptionController.text),
          operatingSystem: _nullable(_osController.text),
          appVersion: _nullable(_versionController.text),
          isActive: _isActive,
          isDefault: _isDefault,
          notes: _nullable(_notesController.text),
        ),
      );
    }

    Navigator.pop(context);
  }

  String? _nullable(String value) {
    final result = value.trim();
    return result.isEmpty ? null : result;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 650,
          maxHeight: 850,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                22, 18, 12, 14,
              ),
              child: Row(
                children: [
                  Icon(
                    _isEditing
                        ? Icons.edit_rounded
                        : Icons.add_business_rounded,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _isEditing
                          ? 'تعديل نقطة البيع'
                          : 'إضافة نقطة بيع جديدة',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Flexible(
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      _sectionTitle('المعلومات الأساسية'),
                      const SizedBox(height: 14),

                      _field(
                        controller: _storeIdController,
                        label: 'رقم المتجر',
                        icon: Icons.store_rounded,
                        required: true,
                        keyboardType: TextInputType.number,
                      ),

                      const SizedBox(height: 14),

                      _field(
                        controller: _codeController,
                        label: 'كود نقطة البيع',
                        icon: Icons.qr_code_rounded,
                        required: true,
                        enabled: !_isEditing,
                      ),

                      const SizedBox(height: 14),

                      _field(
                        controller: _nameController,
                        label: 'اسم نقطة البيع',
                        icon: Icons.point_of_sale_rounded,
                        required: true,
                      ),

                      const SizedBox(height: 24),

                      _sectionTitle('معلومات الجهاز'),
                      const SizedBox(height: 14),

                      _field(
                        controller: _deviceIdController,
                        label: 'معرف الجهاز Device ID',
                        icon: Icons.fingerprint_rounded,
                      ),

                      const SizedBox(height: 14),

                      _field(
                        controller: _deviceNameController,
                        label: 'اسم الجهاز',
                        icon: Icons.devices_rounded,
                      ),

                      const SizedBox(height: 14),

                      _field(
                        controller: _osController,
                        label: 'نظام التشغيل',
                        icon: Icons.computer_rounded,
                      ),

                      const SizedBox(height: 14),

                      _field(
                        controller: _versionController,
                        label: 'إصدار التطبيق',
                        icon: Icons.info_outline_rounded,
                      ),

                      const SizedBox(height: 24),

                      _sectionTitle('معلومات إضافية'),
                      const SizedBox(height: 14),

                      _field(
                        controller: _descriptionController,
                        label: 'الوصف',
                        icon: Icons.description_outlined,
                        maxLines: 2,
                      ),

                      const SizedBox(height: 14),

                      _field(
                        controller: _notesController,
                        label: 'ملاحظات',
                        icon: Icons.notes_rounded,
                        maxLines: 3,
                      ),

                      const SizedBox(height: 22),

                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('نقطة البيع نشطة'),
                        subtitle: const Text(
                          'السماح باستخدام نقطة البيع',
                        ),
                        value: _isActive,
                        onChanged: (value) {
                          setState(() => _isActive = value);
                        },
                      ),

                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('نقطة البيع الافتراضية'),
                        subtitle: const Text(
                          'تعيين هذه النقطة كافتراضية للمتجر',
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
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('إلغاء'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _save,
                      icon: const Icon(Icons.save_rounded),
                      label: Text(
                        _isEditing ? 'حفظ التعديلات' : 'إضافة',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Theme.of(context).colorScheme.primary,
        fontSize: 14,
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool required = false,
    bool enabled = true,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return TextFormField(
      controller: controller,
      enabled: enabled,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: required ? _requiredValidator : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
    );
  }
}
