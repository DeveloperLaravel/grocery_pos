import 'package:flutter/material.dart';
import '../../domain/entities/catalog.dart';

bool englishUnits(BuildContext c) =>
    Localizations.localeOf(c).languageCode == 'en';
String trUnit(BuildContext c, String ar, String en) =>
    englishUnits(c) ? en : ar;
List<String> unitNames(BuildContext c, String type) =>
    (englishUnits(c)
        ? const {
            'piece': ['Piece', 'Box', 'Pack', 'Carton', 'Bundle'],
            'weight': ['Gram', 'Kilogram', 'Tonne'],
            'volume': ['Millilitre', 'Litre'],
          }
        : packSuggestions)[type] ??
    const [];
String unitProfit(BuildContext c, double cost, double sale) {
  if (!englishUnits(c)) return profitText(cost, sale);
  final delta = sale - cost;
  final margin = sale > 0 ? '${(100 * delta / sale).toStringAsFixed(1)}%' : '—';
  return 'Profit ${amountText(delta)} LYD • Margin $margin${delta < 0 ? "\nBelow cost" : ""}';
}

String unitFailure(BuildContext c, Object e) {
  final key = e is StateError ? e.message : '';
  return switch (key) {
    'pending' => trUnit(
      c,
      'أغلق مستندات المخزون والشراء والبيع المعلقة لهذا المنتج أولًا',
      'Close open stock documents, orders and held sales for this product first.',
    ),
    'permission' => trUnit(
      c,
      'يلزم تسجيل دخول المدير',
      'Sign in as administrator',
    ),
    'changed' => trUnit(
      c,
      'راجع حالة المنتج وأعد تحميل الأرصدة',
      'Check product status and reload balances',
    ),
    'reserved' => trUnit(
      c,
      'راجع الحجز وقيمة المخزون وحالة المخزن',
      'Check reservations, stock value and warehouse status',
    ),
    'باركود الوحدة مستخدم أو معطّل' || 'باركود مكرر' => trUnit(
      c,
      'الباركود مستخدم أو معطّل',
      'Barcode already used or inactive',
    ),
    'اسم الوحدة فارغ أو مكرر' => trUnit(
      c,
      'اسم الوحدة فارغ أو مكرر',
      'Missing or duplicate unit name',
    ),
    _ => trUnit(
      c,
      'لم يتم الحفظ. راجع الوحدات والأسعار والأرصدة ثم أعد المحاولة.',
      'Nothing saved. Check units, prices and stock before retrying.',
    ),
  };
}

String unitMoney(BuildContext context, double n) =>
    '${amountText(n)} ${trUnit(context, "د.ل", "LYD")}';
