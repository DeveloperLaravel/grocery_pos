part of '../pages/price_lists_pages.dart';

extension _PriceListForm on _PriceListsPageState {
  Future<void> _showPriceListDialog({PriceList? item}) async {
    final bloc = context.read<PriceListsBloc>();
    final formKey = GlobalKey<FormState>();

    final name = TextEditingController(text: item?.name ?? '');
    final code = TextEditingController(text: item?.code ?? '');
    final description = TextEditingController(text: item?.description ?? '');

    String type = item?.listType ?? 'retail';
    bool active = item?.isActive ?? true;
    bool isDefault = item?.isDefault ?? false;

    ModalRoute<dynamic>? route;
    await showDialog(
      context: context,
      builder: (dialogContext) {
        route = ModalRoute.of(dialogContext);
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Text(
                item == null ? 'إضافة قائمة أسعار' : 'تعديل قائمة الأسعار',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              content: SizedBox(
                width: 460,
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _field(
                          name,
                          'اسم القائمة',
                          validator: PriceListRules.nameError,
                        ),
                        const SizedBox(height: 12),
                        _field(code, 'رمز القائمة'),
                        const SizedBox(height: 12),
                        _field(description, 'الوصف', maxLines: 2),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          // ignore: deprecated_member_use
                          value: type,
                          decoration: const InputDecoration(
                            labelText: 'نوع القائمة',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'retail',
                              child: Text('تجزئة'),
                            ),
                            DropdownMenuItem(
                              value: 'wholesale',
                              child: Text('جملة'),
                            ),
                            DropdownMenuItem(
                              value: 'special',
                              child: Text('خاصة'),
                            ),
                            DropdownMenuItem(
                              value: 'promotional',
                              child: Text('عروض'),
                            ),
                          ],
                          onChanged: (v) {
                            if (v != null) {
                              setDialogState(() => type = v);
                            }
                          },
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('القائمة نشطة'),
                          value: active,
                          activeThumbColor: primary,
                          onChanged: (v) {
                            setDialogState(() => active = v);
                          },
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('القائمة الافتراضية'),
                          value: isDefault,
                          activeThumbColor: gold,
                          onChanged: (v) {
                            setDialogState(() => isDefault = v);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('إلغاء'),
                ),
                FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: primary),
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;

                    final priceList = PriceListRules.build(
                      item: item,
                      name: name.text,
                      code: code.text,
                      description: description.text,
                      type: type,
                      isDefault: isDefault,
                      active: active,
                    );

                    if (item == null) {
                      bloc.add(PriceListsEvent.create(priceList: priceList));
                    } else {
                      bloc.add(
                        PriceListsEvent.update(
                          id: item.id,
                          priceList: priceList,
                        ),
                      );
                    }

                    Navigator.pop(dialogContext);
                  },
                  child: Text(item == null ? 'إضافة' : 'حفظ التعديلات'),
                ),
              ],
            );
          },
        );
      },
    );

    await route?.completed;
    name.dispose();
    code.dispose();
    description.dispose();
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
