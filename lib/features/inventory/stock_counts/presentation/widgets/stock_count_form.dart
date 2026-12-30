part of '../pages/stock_counts_page.dart';

extension _StockCountForm on _StockCountsViewState {
  Future<void> _showCreateDialog(BuildContext context) async {
    final numberController = TextEditingController(
      text: StockCountRules.nextNumber(DateTime.now()),
    );

    final storeController = TextEditingController();

    DateTime countDate = DateTime.now();
    bool blindCount = false;
    bool freezeStock = false;

    ModalRoute<dynamic>? route;
    final result = await showDialog<({String number, int storeId})>(
      context: context,
      builder: (dialogContext) {
        route = ModalRoute.of(dialogContext);
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('إنشاء عملية جرد'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: numberController,
                      decoration: const InputDecoration(
                        labelText: 'رقم الجرد',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: storeController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رقم المخزن',
                        prefixIcon: Icon(Icons.warehouse_outlined),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.calendar_month),
                      title: const Text('تاريخ الجرد'),
                      subtitle: Text(
                        DateFormat('yyyy/MM/dd').format(countDate),
                      ),
                      onTap: () async {
                        final selected = await showDatePicker(
                          context: context,
                          initialDate: countDate,
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2100),
                        );

                        if (selected != null && context.mounted) {
                          setDialogState(() {
                            countDate = selected;
                          });
                        }
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('الجرد الأعمى'),
                      subtitle: const Text('إخفاء رصيد النظام أثناء العد'),
                      value: blindCount,
                      onChanged: (value) {
                        setDialogState(() {
                          blindCount = value;
                        });
                      },
                    ),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('تجميد المخزون'),
                      subtitle: const Text('منع حركات المخزون أثناء الجرد'),
                      value: freezeStock,
                      onChanged: (value) {
                        setDialogState(() {
                          freezeStock = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('إلغاء'),
                ),
                FilledButton.icon(
                  onPressed: () {
                    final input = StockCountRules.parse(
                      numberController.text,
                      storeController.text,
                    );
                    if (input == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('أدخل رقم الجرد ورقم مخزن صحيح'),
                        ),
                      );
                      return;
                    }

                    Navigator.pop(dialogContext, input);
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('إنشاء'),
                ),
              ],
            );
          },
        );
      },
    );

    if (context.mounted && result != null) {
      context.read<StockCountsBloc>().add(
        StockCountsEvent.create(
          countNumber: result.number,
          storeId: result.storeId,

          countDate: countDate,
          isBlindCount: blindCount,
          freezeStock: freezeStock,
        ),
      );
    }

    await route?.completed;
    numberController.dispose();
    storeController.dispose();
  }
}
