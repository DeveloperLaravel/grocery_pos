import 'package:flutter/material.dart';

class Destination {
  final String name, path, tip;
  final IconData icon;
  const Destination(this.name, this.path, this.icon, this.tip);
}

class Section {
  final String title;
  final List<Destination> items;
  const Section(this.title, this.items);
}

const sections = [
  Section('الرئيسية', [
    Destination('لوحة التحكم', '/home', Icons.dashboard_outlined, 'راجع ملخص اليوم. استخدم البحث للوصول إلى أي قسم.'),
  ]),
  Section('نقطة البيع', [
    Destination('الأجهزة', '/pos', Icons.point_of_sale, 'اختر جهاز البيع لعرض تفاصيله والصناديق المرتبطة به.'),
    Destination('الورديات', '/pos/cashier-shifts', Icons.schedule, 'من الوردية المفتوحة اختر بيع جديد، ثم حدّد العميل وأضف المنتجات وراجع المتبقي قبل طباعة الفاتورة.'),
    Destination('حركات النقدية', '/pos/cash-movements', Icons.payments_outlined, 'لإضافة حركة نقدية، افتح الحركات من الوردية المطلوبة حتى يرتبط المبلغ بالصندوق الصحيح.'),
  ]),
  Section('المبيعات والعملاء', [
    Destination('الفواتير', '/sales', Icons.receipt_long_outlined, 'اختر فاتورة لمراجعة تفاصيل البيع والطباعة.'),
    Destination('المرتجعات', '/manage/returns', Icons.assignment_return_outlined, 'راجع رقم الفاتورة والكميات قبل تأكيد الإرجاع.'),
    Destination('العملاء', '/customers', Icons.people_outline, 'ابحث عن العميل قبل إضافة سجل جديد لتجنب التكرار.'),
  ]),
  Section('المنتجات والتسعير', [
    Destination('المنتجات', '/products', Icons.inventory_2_outlined, 'اختر المنتج لعرض تفاصيله. استخدم التصنيفات والعلامات لتضييق نتائج البحث.'),
    Destination('الباركود', '/products/barcodes', Icons.qr_code, 'ابحث باسم المنتج ثم اختره لإدارة الباركود وطباعة الملصقات.'),
    Destination('التصنيفات', '/products/categories', Icons.category_outlined, 'اجمع المنتجات المتشابهة في تصنيف واحد لتسريع البحث.'),
    Destination('العلامات', '/products/brands', Icons.sell_outlined, 'أضف العلامة التجارية مرة واحدة ثم اربطها بالمنتجات.'),
    Destination('قوائم الأسعار', '/manage/prices', Icons.local_offer_outlined, 'اختر قائمة الأسعار لمراجعة أصنافها وأسعارها.'),
    Destination('الضرائب', '/manage/taxes', Icons.percent, 'راجع النسبة وحالة الضريبة قبل تطبيقها.'),
  ]),
  Section('المشتريات والموردون', [
    Destination('طلبات الشراء', '/purchase-orders', Icons.shopping_bag_outlined, 'اختر الاستلام أو الدفعات بجانب الطلب. اضغط على الطلب لمراجعة تفاصيله.'),
    Destination('الموردون', '/suppliers', Icons.local_shipping_outlined, 'استخدم زر الصندوق بجانب المورد لفتح منتجاته. من قائمة المزيد يمكنك تعديل بياناته.'),
  ]),
  Section('المخزون', [
    Destination('الحركات', '/inventory', Icons.swap_vert, 'حدّد الفترة ونوع الحركة لتتبّع تغيّر الكمية.'),
    Destination('النواقص', '/inventory/low-stock', Icons.warning_amber_rounded, 'راجع الأصناف منخفضة المخزون قبل إنشاء طلب شراء.'),
    Destination('المخازن', '/stores', Icons.store_outlined, 'اختر المخزن لمراجعة أرصدة المنتجات فيه.'),
    Destination('التحويلات', '/inventory/transfers', Icons.sync_alt, 'تأكد من المخزن المصدر والوجهة قبل نقل الكميات.'),
    Destination('الجرد', '/inventory/counts', Icons.fact_check_outlined, 'سجّل الكمية الفعلية ثم قارنها بالرصيد المسجّل.'),
    Destination('التسويات', '/inventory/adjustments', Icons.tune, 'راجع فرق الجرد وسبب التعديل قبل اعتماد التسوية.'),
  ]),
  Section('المصروفات والدفع', [
    Destination('المصروفات', '/expenses', Icons.payments_outlined, 'اختر إضافة مصروف وحدّد التصنيف وطريقة الدفع. فعّل «تم الدفع» عند السداد، أو احفظ المصروف كمسودة.'),
    Destination('تصنيفات المصروفات', '/expense-categories', Icons.folder_outlined, 'خصّص تصنيفًا لكل نوع من المصروفات، مثل الإيجار والنقل.'),
    Destination('طرق الدفع', '/payment-methods', Icons.credit_card, 'راجع طرق الدفع المتاحة وحالة كل طريقة.'),
  ]),
  Section('المحاسبة والتقارير', [
    Destination('التقارير', '/manage/reports', Icons.bar_chart, 'اختر الفترة لمراجعة عدد الفواتير والمبيعات اليومية قبل المرتجعات.'),
    Destination('دليل الحسابات', '/manage/accounts', Icons.account_balance_outlined, 'راجع الحسابات المرتبطة بالعمليات المالية.'),
    Destination('دفتر اليومية', '/manage/journal', Icons.menu_book_outlined, 'اضغط على القيد لعرض بنود المدين والدائن.'),
  ]),
  Section('إعدادات النظام', [
    Destination('الإعدادات', '/manage/settings', Icons.settings_outlined, 'اختر المظهر والعرض المضغوط وراجع حالة المزامنة.'),
    Destination('النسخ الاحتياطي', '/manage/backup', Icons.backup_outlined, 'أنشئ نسخة احتياطية حديثة قبل استعادة أي نسخة سابقة.'),
    Destination('الترخيص', '/manage/license', Icons.verified_user_outlined, 'راجع حالة الترخيص والأجهزة والاشتراك من هنا.'),
  ]),
];
