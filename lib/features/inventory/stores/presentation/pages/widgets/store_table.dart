import 'package:flutter/material.dart';

import '../../../domain/entities/store.dart';
import 'store_main_badge.dart';
import 'store_status_badge.dart';

class StoreTable extends StatelessWidget {
  final List<Store> stores;

  final ValueChanged<Store> onDetails;
  final ValueChanged<Store> onEdit;
  final ValueChanged<Store> onSetMain;
  final ValueChanged<Store> onToggleStatus;

  const StoreTable({
    super.key,
    required this.stores,
    required this.onDetails,
    required this.onEdit,
    required this.onSetMain,
    required this.onToggleStatus,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(
            colors.surfaceContainerLow,
          ),
          columnSpacing: 28,
          horizontalMargin: 20,
          columns: const [
            DataColumn(label: Text('المخزن')),
            DataColumn(label: Text('الرمز')),
            DataColumn(label: Text('المدينة')),
            DataColumn(label: Text('الهاتف')),
            DataColumn(label: Text('الحالة')),
            DataColumn(label: Text('النوع')),
            DataColumn(label: Text('الإجراءات')),
          ],
          rows: stores.map((store) {
            return DataRow(
              cells: [
                DataCell(
                  SizedBox(
                    width: 150,
                    child: Text(
                      store.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                DataCell(Text(store.storeCode ?? '—')),
                DataCell(Text(store.city ?? '—')),
                DataCell(Text(store.phone ?? '—')),
                DataCell(
                  StoreStatusBadge(isActive: store.isActive),
                ),
                DataCell(
                  store.isMain
                      ? const StoreMainBadge()
                      : const Text('فرعي'),
                ),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'التفاصيل',
                        onPressed: () => onDetails(store),
                        icon: const Icon(Icons.visibility_outlined),
                      ),
                      IconButton(
                        tooltip: 'تعديل',
                        onPressed: () => onEdit(store),
                        icon: const Icon(Icons.edit_outlined),
                      ),
                      if (store.isActive && !store.isMain)
                        IconButton(
                          tooltip: 'تعيين كمخزن رئيسي',
                          onPressed: () => onSetMain(store),
                          icon: const Icon(Icons.star_outline),
                        ),
                      IconButton(
                        tooltip: store.isActive ? 'تعطيل' : 'تفعيل',
                        onPressed: () => onToggleStatus(store),
                        icon: Icon(
                          store.isActive
                              ? Icons.pause_circle_outline
                              : Icons.check_circle_outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}