import 'package:flutter/material.dart';
import 'navigation_item.dart';

const workspaceLinks = [
  WorkspaceLink('دليل الحسابات', '/accounts', Icons.account_balance),
  WorkspaceLink('دفتر اليومية', '/journal', Icons.menu_book),
  WorkspaceLink('المبيعات', '/sales', Icons.receipt_long),
  WorkspaceLink('المرتجعات', '/returns', Icons.assignment_return),
  WorkspaceLink('قوائم الأسعار', '/prices', Icons.sell_outlined),
  WorkspaceLink('التقارير', '/reports', Icons.bar_chart),
  WorkspaceLink(
      'حالة الترخيص', '/license/status', Icons.verified_user_outlined),
  WorkspaceLink('الإعدادات', '/settings', Icons.settings_outlined),
];
