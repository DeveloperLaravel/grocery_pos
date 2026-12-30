part of '../pages/price_list_items_page.dart';

extension _PriceItemForm on _PriceListItemsPageState {
  Future<void> _showItemDialog({PriceListItem? item}) async {
    final bloc = context.read<PriceListItemsBloc>();
    final formKey = GlobalKey<FormState>();

    final productId = TextEditingController(
      text: item?.productId.toString() ?? '',
    );

    final unitId = TextEditingController(
      text: item?.productUnitId?.toString() ?? '',
    );

    final price = TextEditingController(text: item?.price.toString() ?? '');

    final minimum = TextEditingController(
      text: item?.minimumQuantity.toString() ?? '1',
    );

    final maximum = TextEditingController(
      text: item?.maximumQuantity?.toString() ?? '',
    );

    bool active = item?.isActive ?? true;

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
                item == null ? 'إضافة سعر منتج' : 'تعديل سعر المنتج',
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
                        TextFormField(
                          controller: productId,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'رقم المنتج',
                            helperText: 'أدخل معرف المنتج من قاعدة البيانات',
                            prefixIcon: Icon(Icons.inventory_2_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: PriceListItemRules.productError,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: unitId,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'رقم وحدة المنتج (اختياري)',
                            helperText: 'اتركه فارغاً للوحدة الأساسية',
                            prefixIcon: Icon(Icons.straighten),
                            border: OutlineInputBorder(),
                          ),
                          validator: PriceListItemRules.unitError,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: price,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'سعر البيع (د.ل)',
                            prefixIcon: Icon(Icons.payments_outlined),
                            border: OutlineInputBorder(),
                          ),
                          validator: PriceListItemRules.priceError,
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: minimum,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                decoration: const InputDecoration(
                                  labelText: 'أقل كمية',
                                  border: OutlineInputBorder(),
                                ),
                                validator: PriceListItemRules.minimumError,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                controller: maximum,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                decoration: const InputDecoration(
                                  labelText: 'أعلى كمية',
                                  hintText: 'مفتوح',
                                  border: OutlineInputBorder(),
                                ),
                                validator: (value) =>
                                    PriceListItemRules.maximumError(
                                      value,
                                      minimum.text,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('السعر نشط'),
                          value: active,
                          activeThumbColor: primary,
                          onChanged: (value) {
                            setDialogState(() => active = value);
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

                    final entity = PriceListItemRules.build(
                      item: item,
                      priceListId: widget.priceListId,
                      productId: productId.text,
                      unitId: unitId.text,
                      price: price.text,
                      minimum: minimum.text,
                      maximum: maximum.text,
                      active: active,
                    );

                    if (item == null) {
                      bloc.add(PriceListItemsEvent.create(item: entity));
                    } else {
                      bloc.add(
                        PriceListItemsEvent.update(id: item.id, item: entity),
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
    productId.dispose();
    unitId.dispose();
    price.dispose();
    minimum.dispose();
    maximum.dispose();
  }
}
