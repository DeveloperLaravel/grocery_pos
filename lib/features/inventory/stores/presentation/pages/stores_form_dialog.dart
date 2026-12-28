import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/store.dart';
import '../../domain/entities/create_store_params.dart';
import '../../domain/entities/update_store_params.dart';
import '../bloc/stores_bloc.dart';
import '../bloc/stores_event.dart';
import '../bloc/stores_state.dart';

class StoresFormDialog extends StatefulWidget {
  final Store? store;

  const StoresFormDialog({
    super.key,
    this.store,
  });

  bool get isEditing => store != null;

  @override
  State<StoresFormDialog> createState() => _StoresFormDialogState();
}

class _StoresFormDialogState extends State<StoresFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _codeController;
  late final TextEditingController _nameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _addressController;
  late final TextEditingController _cityController;
  late final TextEditingController _notesController;

  bool _isActive = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();

    final store = widget.store;

    _codeController = TextEditingController(
      text: store?.storeCode ?? '',
    );
    _nameController = TextEditingController(
      text: store?.name ?? '',
    );
    _descriptionController = TextEditingController(
      text: store?.description ?? '',
    );
    _phoneController = TextEditingController(
      text: store?.phone ?? '',
    );
    _emailController = TextEditingController(
      text: store?.email ?? '',
    );
    _addressController = TextEditingController(
      text: store?.address ?? '',
    );
    _cityController = TextEditingController(
      text: store?.city ?? '',
    );
    _notesController = TextEditingController(
      text: store?.notes ?? '',
    );

    _isActive = store?.isActive ?? true;
  }

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().length < 2) {
      return 'يجب أن يحتوي الاسم على حرفين على الأقل';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    if (value == null || value.trim().isEmpty) return null;

    final emailRegex = RegExp(
      r'^[^@\s]+@[^@\s]+\.[^@\s]+$',
    );

    if (!emailRegex.hasMatch(value.trim())) {
      return 'البريد الإلكتروني غير صحيح';
    }

    return null;
  }

  Future<void> _save() async {
    if (_saving || !_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _saving = true);

    final bloc = context.read<StoresBloc>();
    final name = _nameController.text.trim();
    final code = _codeController.text.trim();
    final store = widget.store;

    if (store == null) {
      bloc.add(
        StoresEvent.create(
          params: CreateStoreParams(
            storeCode: code.isEmpty ? null : code,
            name: name,
            description: _descriptionController.text.trim(),
            phone: _phoneController.text.trim(),
            email: _emailController.text.trim(),
            address: _addressController.text.trim(),
            city: _cityController.text.trim(),
            isActive: _isActive,
            notes: _notesController.text.trim(),
          ),
        ),
      );
    } else {
      final id = store.id;

      if (id == null) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(
              content: Text('تعذر تعديل المخزن لعدم توفر رقمه.'),
            ),
          );
        return;
      }

      bloc.add(
        StoresEvent.update(
          params: UpdateStoreParams(
            id: id,
            name: name,
            storeCode: code.isEmpty ? null : code,
            description: _descriptionController.text.trim(),
            phone: _phoneController.text.trim(),
            email: _emailController.text.trim(),
            address: _addressController.text.trim(),
            city: _cityController.text.trim(),
            isActive: _isActive,
            isMain: store.isMain,
            notes: _notesController.text.trim(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocListener<StoresBloc, StoresState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (state.successMessage != null) {
          Navigator.of(context).pop();
        } else if (state.errorMessage != null && mounted) {
          setState(() => _saving = false);
        }
      },
      child: Dialog(
        insetPadding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 650,
            maxHeight: 750,
          ),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Icon(
                      widget.isEditing
                          ? Icons.edit_outlined
                          : Icons.add_business_outlined,
                      color: colors.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.isEditing
                            ? 'تعديل بيانات المخزن'
                            : 'إضافة مخزن جديد',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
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
              Expanded(
                child: Form(
                  key: _formKey,
                  child: ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      _sectionTitle('المعلومات الأساسية'),
                      const SizedBox(height: 14),
                      _field(
                        controller: _nameController,
                        label: 'اسم المخزن',
                        icon: Icons.warehouse_outlined,
                        required: true,
                        validator: _requiredValidator,
                      ),
                      const SizedBox(height: 14),
                      _field(
                        controller: _codeController,
                        label: 'كود المخزن',
                        icon: Icons.qr_code_rounded,
                      ),
                      const SizedBox(height: 14),
                      _field(
                        controller: _descriptionController,
                        label: 'وصف المخزن',
                        icon: Icons.description_outlined,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 24),
                      _sectionTitle('بيانات التواصل'),
                      const SizedBox(height: 14),
                      _field(
                        controller: _phoneController,
                        label: 'رقم الهاتف',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 14),
                      _field(
                        controller: _emailController,
                        label: 'البريد الإلكتروني',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: _emailValidator,
                      ),
                      const SizedBox(height: 14),
                      _field(
                        controller: _cityController,
                        label: 'المدينة',
                        icon: Icons.location_city_outlined,
                      ),
                      const SizedBox(height: 14),
                      _field(
                        controller: _addressController,
                        label: 'العنوان',
                        icon: Icons.location_on_outlined,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 24),
                      _sectionTitle('إعدادات المخزن'),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('المخزن نشط'),
                        subtitle: const Text(
                          'السماح باستخدام المخزن في العمليات',
                        ),
                        value: _isActive,
                        onChanged: (value) {
                          setState(() => _isActive = value);
                        },
                      ),
                      const SizedBox(height: 12),
                      _field(
                        controller: _notesController,
                        label: 'ملاحظات إضافية',
                        icon: Icons.notes_outlined,
                        maxLines: 3,
                      ),
                    ],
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
                        onPressed:
                            _saving ? null : () => Navigator.pop(context),
                        child: const Text('إلغاء'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _saving ? null : _save,
                        icon: _saving
                            ? const SizedBox(
                                width: 17,
                                height: 17,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.save_outlined),
                        label: Text(
                          widget.isEditing ? 'حفظ التعديلات' : 'إضافة المخزن',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
        fontSize: 15,
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool required = false,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: required ? '$label *' : label,
        prefixIcon: Icon(icon),
      ),
    );
  }
}
