import 'package:flutter/material.dart';

enum Section {
  dashboard('لوحة التحكم', Icons.space_dashboard_outlined),
  customers('العملاء', Icons.people_outline),
  issue('إصدار ترخيص', Icons.add_card),
  renew('تجديد التراخيص', Icons.autorenew),
  devices('الأجهزة', Icons.devices),
  developer('تراخيص المطور', Icons.developer_mode),
  ledger('سجل التراخيص', Icons.history),
  keys('إدارة المفاتيح', Icons.key),
  backup('النسخ والاستعادة', Icons.backup_outlined),
  settings('الإعدادات', Icons.settings_outlined);

  const Section(this.title, this.icon);
  final String title;
  final IconData icon;
}
