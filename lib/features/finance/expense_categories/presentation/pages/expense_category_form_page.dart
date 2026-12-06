import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/expense_category.dart';

import '../bloc/expense_categories_bloc.dart';
import '../bloc/expense_categories_event.dart';
import '../bloc/expense_categories_state.dart';

class ExpenseCategoryFormPage extends StatefulWidget {
  final ExpenseCategory? category;
  final int? categoryId;

  const ExpenseCategoryFormPage({
    super.key,
    this.category,
    this.categoryId,
  });

  bool get isEditing => category != null || categoryId != null;

  @override
  State<ExpenseCategoryFormPage> createState() =>
      _ExpenseCategoryFormPageState();
}

class _ExpenseCategoryFormPageState
    extends State<ExpenseCategoryFormPage> {
  static const primary = Color(0xFF087F5B);

  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _sortOrderController;

  int? _parentId;
  String? _selectedIcon;
  String? _selectedColor;
  ExpenseCategory? _loadedCategory;
  bool _isResolvingCategory = false;
  bool _categoryLoadFailed = false;

  bool _isActive = true;

  final List<Map<String, dynamic>> _icons = [
    {'name': 'category', 'icon': Icons.category},
    {'name': 'restaurant', 'icon': Icons.restaurant},
    {'name': 'local_gas_station', 'icon': Icons.local_gas_station},
    {'name': 'shopping_cart', 'icon': Icons.shopping_cart},
    {'name': 'electric_bolt', 'icon': Icons.electric_bolt},
    {'name': 'home', 'icon': Icons.home},
    {'name': 'directions_car', 'icon': Icons.directions_car},
    {'name': 'medical_services', 'icon': Icons.medical_services},
  ];

  final List<String> _colors = [
    '#087F5B',
    '#246653',
    '#D6A84F',
    '#2196F3',
    '#9C27B0',
    '#E67E22',
    '#E53935',
    '#607D8B',
  ];

  @override
  void initState() {
    super.initState();

    final category = widget.category;
    _loadedCategory = category;
    _isResolvingCategory = category == null && widget.categoryId != null;

    _nameController = TextEditingController(
      text: category?.name ?? '',
    );

    _codeController = TextEditingController(
      text: category?.code ?? '',
    );

    _descriptionController = TextEditingController(
      text: category?.description ?? '',
    );

    _sortOrderController = TextEditingController(
      text: (category?.sortOrder ?? 0).toString(),
    );

    _parentId = category?.parentId;
    _selectedIcon = category?.icon ?? 'category';
    _selectedColor = category?.color ?? '#087F5B';
    _isActive = category?.isActive ?? true;

    if (_isResolvingCategory) {
      context.read<ExpenseCategoriesBloc>().add(
            ExpenseCategoriesEvent.loadDetails(widget.categoryId!),
          );
    } else {
      context.read<ExpenseCategoriesBloc>().add(
            const ExpenseCategoriesEvent.loadParents(),
          );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _descriptionController.dispose();
    _sortOrderController.dispose();
    super.dispose();
  }

  void _loadCategory(ExpenseCategory category) {
    _loadedCategory = category;
    _nameController.text = category.name;
    _codeController.text = category.code;
    _descriptionController.text = category.description ?? '';
    _sortOrderController.text = category.sortOrder.toString();
    _parentId = category.parentId;
    _selectedIcon = category.icon ?? 'category';
    _selectedColor = category.color ?? '#087F5B';
    _isActive = category.isActive;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F8F6),
        appBar: AppBar(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF173B32),
          elevation: 0,
          title: Text(
            widget.isEditing
                ? 'تعديل تصنيف المصروفات'
                : 'إضافة تصنيف جديد',
            style: const TextStyle(
              fontFamily: 'Cairo',
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        body: BlocConsumer<ExpenseCategoriesBloc,
            ExpenseCategoriesState>(
          listener: (context, state) {
            final loadedCategory = state.selectedCategory;
            if (_isResolvingCategory &&
                loadedCategory?.id == widget.categoryId) {
              _loadCategory(loadedCategory!);
              setState(() => _isResolvingCategory = false);
              context.read<ExpenseCategoriesBloc>().add(
                    const ExpenseCategoriesEvent.loadParents(),
                  );
            } else if (_isResolvingCategory &&
                !state.isLoading &&
                state.errorMessage != null) {
              setState(() {
                _isResolvingCategory = false;
                _categoryLoadFailed = true;
              });
            }

            if (state.errorMessage != null) {
              _showMessage(
                state.errorMessage!,
                isError: true,
              );

              context.read<ExpenseCategoriesBloc>().add(
                    const ExpenseCategoriesEvent.clearMessage(),
                  );
            }

            if (state.successMessage != null) {
              _showMessage(state.successMessage!);

              context.read<ExpenseCategoriesBloc>().add(
                    const ExpenseCategoriesEvent.clearMessage(),
                  );

              if (!state.isSaving) {
                context.pop(true);
              }
            }
          },
          builder: (context, state) {
            if (_isResolvingCategory) {
              return const Center(
                child: CircularProgressIndicator(color: primary),
              );
            }

            if (_categoryLoadFailed) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('التصنيف غير موجود'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => context.pop(),
                      child: const Text('رجوع'),
                    ),
                  ],
                ),
              );
            }

            return Form(
              key: _formKey,
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: 850,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildIntro(),
                              const SizedBox(height: 18),

                              _buildSection(
                                title: 'المعلومات الأساسية',
                                icon: Icons.info_outline,
                                child: Column(
                                  children: [
                                    _buildTextField(
                                      controller: _nameController,
                                      label: 'اسم التصنيف',
                                      hint: 'مثال: مصروفات التشغيل',
                                      icon: Icons.category_outlined,
                                      required: true,
                                    ),
                                    const SizedBox(height: 14),
                                    _buildTextField(
                                      controller: _codeController,
                                      label: 'كود التصنيف',
                                      hint: 'مثال: EXP-001',
                                      icon: Icons.qr_code,
                                      required: true,
                                    ),
                                    const SizedBox(height: 14),
                                    _buildTextField(
                                      controller:
                                          _descriptionController,
                                      label: 'الوصف',
                                      hint: 'وصف اختياري للتصنيف',
                                      icon: Icons.description_outlined,
                                      maxLines: 3,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              _buildSection(
                                title: 'التصنيف الهرمي',
                                icon: Icons.account_tree_outlined,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    DropdownButtonFormField<int?>(
                                      // ignore: deprecated_member_use
                                      value: _parentId,
                                      isExpanded: true,
                                      decoration: _decoration(
                                        'التصنيف الأب',
                                        Icons.folder_outlined,
                                      ),
                                      items: [
                                        const DropdownMenuItem<int?>(
                                          value: null,
                                          child: Text(
                                            'تصنيف رئيسي (بدون أب)',
                                            style: TextStyle(
                                              fontFamily: 'Cairo',
                                            ),
                                          ),
                                        ),
                                        ...state.parents
                                            .where((item) =>
                                                item.id !=
                                                _loadedCategory?.id)
                                            .map(
                                              (item) =>
                                                  DropdownMenuItem<int?>(
                                                value: item.id,
                                                child: Text(
                                                  item.name,
                                                  style:
                                                      const TextStyle(
                                                    fontFamily: 'Cairo',
                                                  ),
                                                ),
                                              ),
                                            ),
                                      ],
                                      onChanged: (value) {
                                        setState(() {
                                          _parentId = value;
                                        });
                                      },
                                    ),
                                    const SizedBox(height: 14),
                                    _buildTextField(
                                      controller:
                                          _sortOrderController,
                                      label: 'ترتيب العرض',
                                      hint: '0',
                                      icon: Icons.sort,
                                      keyboardType:
                                          TextInputType.number,
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              _buildSection(
                                title: 'المظهر',
                                icon: Icons.palette_outlined,
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'اختر أيقونة التصنيف',
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: _icons.map((item) {
                                        final selected =
                                            _selectedIcon ==
                                                item['name'];

                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              _selectedIcon =
                                                  item['name'];
                                            });
                                          },
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: Container(
                                            width: 48,
                                            height: 48,
                                            decoration: BoxDecoration(
                                              color: selected
                                                  ? primary.withValues(
                                                      alpha: 0.12)
                                                  : const Color(
                                                      0xFFF5F8F6),
                                              borderRadius:
                                                  BorderRadius.circular(
                                                      12),
                                              border: Border.all(
                                                color: selected
                                                    ? primary
                                                    : Colors.transparent,
                                                width: 1.5,
                                              ),
                                            ),
                                            child: Icon(
                                              item['icon'] as IconData,
                                              color: selected
                                                  ? primary
                                                  : Colors.grey,
                                            ),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                    const SizedBox(height: 22),
                                    const Text(
                                      'لون التصنيف',
                                      style: TextStyle(
                                        fontFamily: 'Cairo',
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: _colors.map((hex) {
                                        final color = _parseColor(hex);
                                        final selected =
                                            _selectedColor == hex;

                                        return InkWell(
                                          onTap: () {
                                            setState(() {
                                              _selectedColor = hex;
                                            });
                                          },
                                          borderRadius:
                                              BorderRadius.circular(30),
                                          child: Container(
                                            width: 36,
                                            height: 36,
                                            decoration: BoxDecoration(
                                              color: color,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                color: selected
                                                    ? Colors.black
                                                    : Colors.transparent,
                                                width: 2,
                                              ),
                                            ),
                                            child: selected
                                                ? const Icon(
                                                    Icons.check,
                                                    color: Colors.white,
                                                    size: 19,
                                                  )
                                                : null,
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              _buildSection(
                                title: 'الإعدادات',
                                icon: Icons.settings_outlined,
                                child: SwitchListTile(
                                  contentPadding: EdgeInsets.zero,
                                  value: _isActive,
                                  activeThumbColor: primary,
                                  title: const Text(
                                    'التصنيف نشط',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: const Text(
                                    'السماح باستخدام هذا التصنيف',
                                    style: TextStyle(
                                      fontFamily: 'Cairo',
                                      fontSize: 12,
                                    ),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      _isActive = value;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  _buildBottomActions(state),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildIntro() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.account_tree_outlined,
            color: Colors.white,
            size: 35,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.isEditing
                      ? 'تحديث بيانات التصنيف'
                      : 'إنشاء تصنيف مصروف جديد',
                  style: const TextStyle(
                    fontFamily: 'Cairo',
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const Text(
                  'نظم مصروفات المتجر بطريقة واضحة',
                  style: TextStyle(
                    fontFamily: 'Cairo',
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE8EFEB),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: primary, size: 20),
              const SizedBox(width: 9),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF173B32),
                ),
              ),
            ],
          ),
          const Divider(height: 25),
          child,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool required = false,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      textDirection: TextDirection.rtl,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: const TextStyle(
        fontFamily: 'Cairo',
        fontSize: 13,
      ),
      decoration: _decoration(label, icon).copyWith(
        hintText: hint,
      ),
      validator: (value) {
        if (required && (value == null || value.trim().isEmpty)) {
          return 'هذا الحقل مطلوب';
        }

        if (label == 'اسم التصنيف' &&
            value != null &&
            value.trim().length > 100) {
          return 'الاسم يجب ألا يتجاوز 100 حرف';
        }

        if (label == 'كود التصنيف' &&
            value != null &&
            value.trim().length > 30) {
          return 'الكود يجب ألا يتجاوز 30 حرفاً';
        }

        if (label == 'ترتيب العرض' &&
            value != null &&
            int.tryParse(value.trim()) == null) {
          return 'أدخل رقماً صحيحاً';
        }

        return null;
      },
    );
  }

  InputDecoration _decoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        fontFamily: 'Cairo',
        fontSize: 12,
      ),
      prefixIcon: Icon(icon, color: primary, size: 20),
      filled: true,
      fillColor: const Color(0xFFFAFCFB),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFFE3EBE6),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFFE3EBE6),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: primary,
          width: 1.5,
        ),
      ),
    );
  }

  Widget _buildBottomActions(
    ExpenseCategoriesState state,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE8EFEB)),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: state.isSaving
                    ? null
                    : () => context.pop(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  side: const BorderSide(color: primary),
                  foregroundColor: primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'إلغاء',
                  style: TextStyle(fontFamily: 'Cairo'),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              flex: 2,
              child: FilledButton.icon(
                onPressed: state.isSaving ? null : _save,
                style: FilledButton.styleFrom(
                  backgroundColor: primary,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: state.isSaving
                    ? const SizedBox(
                        width: 17,
                        height: 17,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.save_outlined),
                label: Text(
                  widget.isEditing ? 'حفظ التعديلات' : 'حفظ التصنيف',
                  style: const TextStyle(fontFamily: 'Cairo'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final bloc = context.read<ExpenseCategoriesBloc>();

    final now = DateTime.now();

    final category = ExpenseCategory(
      id: _loadedCategory?.id ?? 0,
      name: _nameController.text.trim(),
      code: _codeController.text.trim(),
      parentId: _parentId,
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      icon: _selectedIcon,
      color: _selectedColor,
      isActive: _isActive,
      sortOrder: int.parse(
        _sortOrderController.text.trim().isEmpty
            ? '0'
            : _sortOrderController.text.trim(),
      ),
      createdAt: _loadedCategory?.createdAt ?? now,
      updatedAt: now,
    );

    bloc.add(
      widget.isEditing
          ? ExpenseCategoriesEvent.update(category)
          : ExpenseCategoriesEvent.create(category),
    );
  }

  void _showMessage(
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(fontFamily: 'Cairo'),
        ),
        backgroundColor: isError ? Colors.red : primary,
      ),
    );
  }

  Color _parseColor(String value) {
    try {
      return Color(
        int.parse(
          'FF${value.replaceAll('#', '')}',
          radix: 16,
        ),
      );
    } catch (_) {
      return primary;
    }
  }
}