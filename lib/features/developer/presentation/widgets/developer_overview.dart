import 'package:flutter/material.dart';
import '../../domain/entities/developer_license.dart';
import 'fingerprint_tile.dart';

class DeveloperOverview extends StatelessWidget {
  const DeveloperOverview(this.info, {required this.onSales, super.key});
  final VoidCallback onSales;
  final PanelInfo info;
  @override
  Widget build(BuildContext context) {
    final license = info.license;
    return Card(
      child: Column(
        children: [
          ListTile(
            title: const Text('نوع الترخيص • مطور'),
            subtitle: Text('تاريخ الانتهاء  ${license.expires}'),
          ),
          FingerprintTile(license.fingerprint),
          const ListTile(
            title: Text('المفتاح العام للمطور • تم التحقق من التوقيع بنجاح'),
          ),
          ListTile(
            title: Text('إصدار التطبيق  ${info.version}'),
            subtitle: Text('قاعدة البيانات  ${info.database}'),
          ),
          ExpansionTile(
            title: const Text('تفاصيل ترخيص المطور'),
            children: [
              ListTile(
                title: Text('تاريخ الإصدار  ${license.issued}'),
                subtitle: Text(
                  license.permissions.map((p) => p.name).join(' • '),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: info.sales ? onSales : null,
              icon: const Icon(Icons.point_of_sale),
              label: const Text('الدخول إلى نظام المبيعات للاختبار'),
            ),
          ),
        ],
      ),
    );
  }
}
