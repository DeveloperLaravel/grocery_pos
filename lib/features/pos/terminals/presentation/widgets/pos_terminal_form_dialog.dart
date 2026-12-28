import 'package:grocery_pos/app/di/injection.dart';

import '../bloc/terminal_device_bloc.dart';
import '../bloc/terminal_device_state.dart';
import '../bloc/pos_terminals_state.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/pos_terminal.dart';
import '../bloc/pos_terminals_bloc.dart';
import '../bloc/pos_terminals_event.dart';

class PosTerminalFormDialog extends StatefulWidget {
  final int? storeId;
  final PosTerminal? terminal;

  const PosTerminalFormDialog({super.key, this.storeId, this.terminal});

  @override
  State<PosTerminalFormDialog> createState() => _PosTerminalFormDialogState();
}

class _PosTerminalFormDialogState extends State<PosTerminalFormDialog> {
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

  late final TerminalDeviceBloc _device;
  bool _manual = false;
  bool _saving = false;
  bool _pending = true;
  bool _blocked = false;
  bool _applied = false;
  String? _status;
  final _suggested = <TextEditingController, String>{};
  bool _link = false;
  void _detect() {
    _pending = true;
    _blocked = false;
    _status = null;
    _device.add(
      DetectTerminalDevice(
        editingId: _link ? null : widget.terminal?.id,
        savedId: widget.terminal?.deviceId,
      ),
    );
  }

  void _detected(BuildContext context, TerminalDeviceState state) {
    if (_manual || state.loading) return;
    setState(() {
      _pending = false;
      _blocked = state.blocked;
      _status = state.message;
      if (_storeIdController.text.isEmpty && state.stores.length == 1) {
        _storeIdController.text = state.stores.single.id.toString();
      }
      if (_link && state.blocked) {
        _link = false;
        return;
      }
      final d = state.device;
      if (d == null) return;
      _applied = true;
      void fill(
        TextEditingController field,
        String value, {
        bool refresh = false,
      }) {
        if (value.isEmpty) return;
        if (field.text.trim().isEmpty ||
            field.text == _suggested[field] ||
            refresh) {
          field.text = value;
          _suggested[field] = value;
        }
      }

      fill(_deviceIdController, d.id);
      fill(_deviceNameController, d.name, refresh: _isEditing);
      fill(_osController, d.system, refresh: _isEditing);
      fill(_versionController, d.version, refresh: _isEditing);
      if (!_isEditing) {
        fill(_nameController, String.fromCharCodes(d.name.runes.take(100)));
        if (d.id.startsWith('POS-') && d.id.length >= 16) {
          fill(_codeController, d.id.substring(0, 16).toUpperCase());
        }
      }
    });
  }

  void _manualEntry() {
    setState(() {
      _manual = true;
      _pending = false;
      _blocked = false;
      _status = null;
      if (!_isEditing) {
        for (final entry in _suggested.entries) {
          if (entry.key.text == entry.value) entry.key.clear();
        }
        _suggested.clear();
      }
    });
  }

  bool get _isEditing => widget.terminal != null;

  @override
  void initState() {
    super.initState();

    final terminal = widget.terminal;

    _storeIdController = TextEditingController(
      text: (terminal?.storeId ?? widget.storeId)?.toString() ?? '',
    );

    _codeController = TextEditingController(text: terminal?.terminalCode ?? '');

    _nameController = TextEditingController(text: terminal?.name ?? '');

    _deviceIdController = TextEditingController(text: terminal?.deviceId ?? '');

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

    _notesController = TextEditingController(text: terminal?.notes ?? '');

    _isActive = terminal?.isActive ?? true;
    _isDefault = terminal?.isDefault ?? false;
    _device = getIt<TerminalDeviceBloc>();
    _detect();
  }

  @override
  void dispose() {
    _device.close();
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

    final storeId = int.tryParse(_storeIdController.text.trim());

    if (storeId == null || !_device.state.stores.any((s) => s.id == storeId)) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('اختر مخزنًا نشطًا')));
      return;
    }

    final bloc = context.read<PosTerminalsBloc>();
    if (_saving || _blocked || _pending || bloc.state.isSaving) return;
    setState(() => _saving = true);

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
  }

  String? _nullable(String value) {
    final result = value.trim();
    return result.isEmpty ? null : result;
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocListener<TerminalDeviceBloc, TerminalDeviceState>(
      bloc: _device,
      listener: _detected,
      child: BlocListener<PosTerminalsBloc, PosTerminalsState>(
        listenWhen: (a, b) => a.isSaving && !b.isSaving,
        listener: (context, state) {
          if (!_saving) return;
          if (state.successMessage != null) {
            Navigator.pop(context);
            return;
          }
          setState(() {
            _saving = false;
            _status = 'تعذر الحفظ. راجع المخزن وكود نقطة البيع ومعرّف الجهاز.';
          });
        },
        child: PopScope(
          canPop: !_saving,
          child: Dialog(
            insetPadding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 650, maxHeight: 850),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(22, 18, 12, 14),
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
                          onPressed: _saving
                              ? null
                              : () => Navigator.pop(context),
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: colors.surfaceContainerHigh,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  if (_pending) const LinearProgressIndicator(),
                                  Text(
                                    _pending
                                        ? 'جارٍ قراءة إعدادات الجهاز…'
                                        : _manual
                                        ? 'إدخال يدوي'
                                        : _applied
                                        ? 'بيانات هذا الجهاز'
                                        : 'بيانات الجهاز المسجّل',
                                    style: TextStyle(
                                      color: colors.primary,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  if (_status != null)
                                    Text(
                                      _status!,
                                      style: TextStyle(
                                        color: _blocked
                                            ? colors.error
                                            : colors.onSurface,
                                      ),
                                    ),
                                  if (!_pending && !_saving)
                                    Wrap(
                                      children: [
                                        if (_isEditing &&
                                            !_applied &&
                                            !_manual &&
                                            (widget.terminal?.deviceId ?? '')
                                                .trim()
                                                .isEmpty)
                                          TextButton(
                                            onPressed: () => setState(() {
                                              _link = true;
                                              _detect();
                                            }),
                                            child: const Text(
                                              'ربط بهذا الجهاز عند الحفظ',
                                            ),
                                          ),
                                        if (!_manual && _blocked)
                                          TextButton(
                                            onPressed: () => setState(_detect),
                                            child: const Text('إعادة المحاولة'),
                                          ),
                                        if (!_manual &&
                                            (!_isEditing || _blocked))
                                          TextButton(
                                            onPressed: _manualEntry,
                                            child: Text(
                                              _isEditing
                                                  ? 'إدخال يدوي'
                                                  : 'تسجيل جهاز آخر يدويًا',
                                            ),
                                          ),
                                        if (_manual && !_isEditing)
                                          TextButton(
                                            onPressed: () => setState(() {
                                              _manual = false;
                                              for (final field in [
                                                _deviceIdController,
                                                _deviceNameController,
                                                _osController,
                                                _versionController,
                                              ]) {
                                                field.clear();
                                              }
                                              _detect();
                                            }),
                                            child: const Text(
                                              'استخدام هذا الجهاز',
                                            ),
                                          ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            _sectionTitle('المعلومات الأساسية'),
                            const SizedBox(height: 14),
                            BlocBuilder<
                              TerminalDeviceBloc,
                              TerminalDeviceState
                            >(
                              bloc: _device,
                              builder: (context, state) {
                                if (state.loading) {
                                  return const LinearProgressIndicator();
                                }
                                final value = int.tryParse(
                                  _storeIdController.text,
                                );
                                final valid = state.stores.any(
                                  (s) => s.id == value,
                                );
                                if (state.stores.isEmpty) {
                                  return Text(
                                    'لا يوجد مخزن متاح. راجع المخازن النشطة ثم أعد فتح النموذج.',
                                    style: TextStyle(color: colors.error),
                                  );
                                }
                                return DropdownButtonFormField<int>(
                                  key: ValueKey((value, state.stores.length)),
                                  initialValue: valid ? value : null,
                                  isExpanded: true,
                                  decoration: const InputDecoration(
                                    labelText: 'المخزن النشط',
                                    prefixIcon: Icon(Icons.store_rounded),
                                  ),
                                  items: [
                                    for (final store in state.stores)
                                      DropdownMenuItem(
                                        value: store.id,
                                        child: Text(
                                          store.label,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                  ],
                                  validator: (id) =>
                                      id == null ? 'اختر مخزنًا نشطًا' : null,
                                  onChanged: _saving
                                      ? null
                                      : (id) => _storeIdController.text =
                                            id?.toString() ?? '',
                                );
                              },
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
                              enabled:
                                  !_pending &&
                                  (_manual || (!_applied && !_isEditing)),
                              label: 'معرّف الجهاز',
                              icon: Icons.fingerprint_rounded,
                            ),
                            const SizedBox(height: 14),
                            _field(
                              controller: _deviceNameController,
                              enabled: !_pending,
                              label: 'اسم الجهاز',
                              icon: Icons.devices_rounded,
                            ),
                            const SizedBox(height: 14),
                            _field(
                              controller: _osController,
                              enabled: !_pending,
                              label: 'نظام التشغيل',
                              icon: Icons.computer_rounded,
                            ),
                            const SizedBox(height: 14),
                            _field(
                              controller: _versionController,
                              enabled: !_pending,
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
                            onPressed: _saving
                                ? null
                                : () => Navigator.pop(context),
                            child: const Text('إلغاء'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: FilledButton.icon(
                            onPressed: _saving || _pending || _blocked
                                ? null
                                : _save,
                            icon: const Icon(Icons.save_rounded),
                            label: Text(_isEditing ? 'حفظ التعديلات' : 'إضافة'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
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
      enabled: enabled && !_saving,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: required ? _requiredValidator : null,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
    );
  }
}
