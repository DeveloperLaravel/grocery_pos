import 'package:flutter/widgets.dart';

extension StoreStrings on BuildContext {
  bool get storeEnglish => Localizations.localeOf(this).languageCode == 'en';
  String ui(String label) => storeEnglish ? storeEnglishLabel(label) : label;
}

String storeEnglishLabel(String key) => _labels[key] ?? key;
const _labels = <String, String>{
  'نقطة البيع والورديات': 'Point of sale and shifts',
  'المبيعات والعملاء والمرتجعات': 'Sales, customers and returns',
  'التقارير والحسابات': 'Reports and accounts',
  'حسابي': 'My account',
  'إعادة المحاولة': 'Retry',
  'إنشاء مدير المتجر لأول مرة': 'Create the first store manager',
  'تسجيل الدخول': 'Sign in',
  'اسم الدخول': 'Username',
  'كلمة المرور • 12 حرفًا على الأقل': 'Password • at least 12 characters',
  'كلمة المرور': 'Password',
  'تأكيد كلمة المرور': 'Confirm password',
  'إنشاء المدير والدخول': 'Create manager and sign in',
  'دخول': 'Sign in',
  'الأدوار': 'Roles',
  'صلاحيات الأقسام': 'Section permissions',
  'المستخدمون': 'Users',
  'سجل النشاط': 'Activity log',
  'تغيير كلمة المرور': 'Change password',
  'الحالية': 'Current password',
  'الجديدة • 12 حرفًا على الأقل': 'New password • at least 12 characters',
  'حفظ وتسجيل الخروج': 'Save and sign out',
  'تسجيل الخروج': 'Sign out',
  'إضافة مستخدم': 'Add user',
  'تعديل مستخدم': 'Edit user',
  'اختر الدور': 'Select role',
  'تنبيه • مدير النظام له جميع الصلاحيات':
      'System managers have all permissions',
  'نشط': 'Active',
  'متوقف': 'Disabled',
  'حفظ المستخدم': 'Save user',
  'اسم الدور مثل كاشير': 'Role name, e.g. Cashier',
  'إضافة دور': 'Add role',
  'حفظ الاسم': 'Save name',
  'الدور الجديد يبدأ دون صلاحيات أقسام. افتح صلاحيات الأقسام بعد الحفظ.':
      'New roles start without access. Assign section permissions after saving.',
  'كل تغيير يُحفظ مباشرة. الصفحة الرئيسية متاحة لجميع الموظفين.':
      'Changes save automatically. All employees can open Home.',
  'آخر 200 حركة • بحث بالاسم أو الوصف':
      'Last 200 events • search name or description',
  'لا توجد حركات مطابقة': 'No matching events',
  'تم الخروج وتعذر حفظ سجل النشاط':
      'Signed out. The audit log could not be saved.',
  'تعذر إتمام العملية': 'Operation failed',
  'أدخل اسمًا من 1 إلى 64 حرفًا': 'Enter a name of 1–64 characters',
  'أدخل كلمة المرور': 'Enter your password',
  'اختر كلمة مرور من 12 إلى 128 حرفًا':
      'Choose a password of 12–128 characters',
  'كلمتا المرور غير متطابقتين': 'Passwords do not match',
  'تحقق من بيانات الدخول أو حاول لاحقًا':
      'Check your credentials or try again later',
  'كلمة المرور الحالية غير صحيحة': 'Incorrect current password',
  'أعد تسجيل الدخول': 'Sign in again',
  'سجّل الدخول': 'Sign in',
  'تم إعداد المدير بالفعل': 'Manager already configured',
  'تعذر بدء جلسة أخرى': 'Cannot start another session',
  'هذه العملية لمدير النظام فقط': 'Only system managers can do this',
  'تعذر إتمام العملية. تحقق من الترخيص والبيانات ثم أعد المحاولة':
      'Check your license and details and try again',
  'صلاحية غير متاحة': 'Permission unavailable',
  'اسم الدخول مستخدم': 'Username taken',
  'لا تعدّل دور حسابك الحالي': 'You cannot edit your own account',
  'الدور موجود': 'Role already exists',
  'دور المدير محمي': 'Manager role is protected',
  'رقم غير صحيح': 'Invalid ID',
  'الرئيسية': 'Home',
  'نقطة البيع': 'Point of sale',
  'المبيعات والعملاء': 'Sales and customers',
  'المنتجات والتسعير': 'Products and pricing',
  'المشتريات والموردون': 'Purchases and suppliers',
  'المخزون': 'Inventory',
  'المصروفات والدفع': 'Expenses and payments',
  'المحاسبة والتقارير': 'Accounting and reports',
  'إعدادات النظام': 'System settings',
  'لوحة التحكم': 'Dashboard',
  'راجع ملخص اليوم. استخدم البحث للوصول إلى أي قسم.':
      'Review today’s figures or search for a section.',
  'الأجهزة': 'Devices',
  'اختر جهاز البيع لعرض تفاصيله والصناديق المرتبطة به.':
      'Choose a terminal to see its details and linked registers.',
  'الورديات': 'Shifts',
  'من الوردية المفتوحة اختر بيع جديد، ثم حدّد العميل وأضف المنتجات وراجع المتبقي قبل طباعة الفاتورة.':
      'Start a sale from an open shift. Choose a customer, add products and check the balance before printing.',
  'حركات النقدية': 'Cash movements',
  'لإضافة حركة نقدية، افتح الحركات من الوردية المطلوبة حتى يرتبط المبلغ بالصندوق الصحيح.':
      'Open the shift first so the movement is linked to the correct register.',
  'الفواتير': 'Invoices',
  'اختر فاتورة لمراجعة تفاصيل البيع والطباعة.':
      'Choose an invoice to review or print it.',
  'المرتجعات': 'Returns',
  'راجع رقم الفاتورة والكميات قبل تأكيد الإرجاع.':
      'Check the invoice number and quantities before confirming a return.',
  'العملاء': 'Customers',
  'ابحث عن العميل قبل إضافة سجل جديد لتجنب التكرار.':
      'Search before adding a customer to avoid duplicates.',
  'المنتجات': 'Products',
  'اختر المنتج لعرض تفاصيله. استخدم التصنيفات والعلامات لتضييق نتائج البحث.':
      'Choose a product for details. Filter by category or brand.',
  'الباركود': 'Barcodes',
  'ابحث باسم المنتج ثم اختره لإدارة الباركود وطباعة الملصقات.':
      'Search for a product to manage its barcodes and print labels.',
  'التصنيفات': 'Categories',
  'اجمع المنتجات المتشابهة في تصنيف واحد لتسريع البحث.':
      'Group similar products to make them easier to find.',
  'العلامات': 'Brands',
  'أضف العلامة التجارية مرة واحدة ثم اربطها بالمنتجات.':
      'Create a brand once and link it to products.',
  'قوائم الأسعار': 'Price lists',
  'اختر قائمة الأسعار لمراجعة أصنافها وأسعارها.':
      'Choose a price list to review its products and prices.',
  'الضرائب': 'Taxes',
  'راجع النسبة وحالة الضريبة قبل تطبيقها.':
      'Check the rate and status before applying a tax.',
  'طلبات الشراء': 'Purchase orders',
  'اختر الاستلام أو الدفعات بجانب الطلب. اضغط على الطلب لمراجعة تفاصيله.':
      'Select receipts or payments beside an order, or open it for details.',
  'الموردون': 'Suppliers',
  'استخدم زر الصندوق بجانب المورد لفتح منتجاته. من قائمة المزيد يمكنك تعديل بياناته.':
      'Use the box icon to view products. Open the menu to edit a supplier.',
  'الحركات': 'Movements',
  'حدّد الفترة ونوع الحركة لتتبّع تغيّر الكمية.':
      'Choose a period and movement type to track stock changes.',
  'النواقص': 'Low stock',
  'راجع الأصناف منخفضة المخزون قبل إنشاء طلب شراء.':
      'Check low stock before placing a purchase order.',
  'المخازن': 'Stores',
  'اختر المخزن لمراجعة أرصدة المنتجات فيه.':
      'Select a store to review its product balances.',
  'التحويلات': 'Transfers',
  'تأكد من المخزن المصدر والوجهة قبل نقل الكميات.':
      'Verify the source and destination before moving stock.',
  'الجرد': 'Stock counts',
  'سجّل الكمية الفعلية ثم قارنها بالرصيد المسجّل.':
      'Record actual quantities and compare them with the system balance.',
  'التسويات': 'Adjustments',
  'راجع فرق الجرد وسبب التعديل قبل اعتماد التسوية.':
      'Review the difference and reason before approving an adjustment.',
  'المصروفات': 'Expenses',
  'اختر إضافة مصروف وحدّد التصنيف وطريقة الدفع. فعّل «تم الدفع» عند السداد، أو احفظ المصروف كمسودة.':
      'Select a category and payment method. Mark as paid or save a draft.',
  'تصنيفات المصروفات': 'Expense categories',
  'خصّص تصنيفًا لكل نوع من المصروفات، مثل الإيجار والنقل.':
      'Create a category for each expense type, such as rent or transport.',
  'طرق الدفع': 'Payment methods',
  'راجع طرق الدفع المتاحة وحالة كل طريقة.':
      'Review payment methods and their status.',
  'التقارير': 'Reports',
  'اختر الفترة لمراجعة عدد الفواتير والمبيعات اليومية قبل المرتجعات.':
      'Select dates to check invoice counts and daily sales before returns.',
  'دليل الحسابات': 'Chart of accounts',
  'راجع الحسابات المرتبطة بالعمليات المالية.':
      'Review the accounts linked to transactions.',
  'دفتر اليومية': 'Journal',
  'اضغط على القيد لعرض بنود المدين والدائن.':
      'Open an entry to see debit and credit lines.',
  'الإعدادات': 'Settings',
  'اختر المظهر والعرض المضغوط وراجع حالة المزامنة.':
      'Choose appearance settings and check synchronization.',
  'النسخ الاحتياطي': 'Backup',
  'أنشئ نسخة احتياطية حديثة قبل استعادة أي نسخة سابقة.':
      'Create a new backup before restoring an older one.',
  'الترخيص': 'License',
  'راجع حالة الترخيص والأجهزة والاشتراك من هنا.':
      'Review your license, devices and subscription.',
  'العودة إلى لوحة المطور': 'Back to developer dashboard',
  'الأقسام': 'Sections',
  'رجوع': 'Back',
  'حسابي وتسجيل الخروج': 'Account and sign out',
  'ابحث عن أمر أو قسم': 'Search actions or sections',
  'دليل': 'Guide',
  'البيع': 'Sell',
  'المزيد': 'More',
  'البحث في الأوامر': 'Search actions',
  'جرّب الدفعات أو الجرد أو الطباعة': 'Try payments, stock counts or printing',
  'لم نجد هذا الأمر. جرّب كلمة أقصر.': 'No matches. Try a shorter search.',
  'القسم الحالي': 'Current section',
  'الصفحة غير موجودة': 'Page not found',
  'العودة للرئيسية': 'Back to home',
  'بيانات المسار غير صالحة': 'Invalid route parameters',
  'تعذر عرض الحسابات': 'Unable to load accounts',
  'لا توجد حسابات': 'No accounts',
  'إنشاء قيد عكسي مستقل؟': 'Create a separate reversal?',
  'اعتماد المسودة؟': 'Post this draft?',
  'سبب العكس': 'Reason for reversal',
  'اكتب سبب عكس القيد': 'Enter a reversal reason',
  'بعد الاعتماد لن يمكن تعديل البنود مباشرة.':
      'Posted lines cannot be edited directly.',
  'إلغاء': 'Cancel',
  'تأكيد': 'Confirm',
  'تعذرت العملية. راجع الحسابات وتوازن القيد وحالته.':
      'Check the accounts, entry balance and status.',
  'تعذر عرض القيود • إعادة المحاولة': 'Unable to load entries • Retry',
  'لم تُسجل قيود بعد': 'No entries yet',
  'بنود القيد': 'Journal lines',
  'تعذر عرض التفاصيل': 'Unable to load details',
  'تعذر تحميل الفاتورة المرتبطة': 'Unable to load the linked invoice',
  'فاتورة البيع الأصلية': 'Original sales invoice',
  'قيمة الفاتورة': 'Invoice amount',
  'غير نشط': 'Inactive',
  'متاح للترحيل': 'Posting allowed',
  'تجميعي': 'Group account',
  'غير متاح للترحيل': 'Posting disabled',
  'مسودة': 'Draft',
  'مرحّل': 'Posted',
  'معكوس': 'Reversed',
  'إجمالي المدين': 'Total debit',
  'عكس': 'Reverse',
  'اعتماد': 'Post',
  'متوازن': 'Balanced',
  'غير مكتمل أو غير متوازن': 'Incomplete or unbalanced',
  'مدين': 'Debit',
  'دائن': 'Credit',
  'حساب': 'Account',
  'بند': 'Line',
  'تم حفظ القيد رقم': 'Saved entry',
  'تم إنشاء قيد اليومية بنجاح': 'Journal entry created',
  'تم تعديل القيد بنجاح': 'Entry updated',
  'تم حذف مسودة القيد بنجاح': 'Draft deleted',
  'لوحة المطور': 'Developer dashboard',
  'تشخيص قاعدة البيانات': 'Database diagnostics',
  'أخطاء المزامنة': 'Sync errors',
  'إدارة التراخيص': 'License management',
  'معلومات الجهاز': 'Device information',
  'إعدادات المطور': 'Developer settings',
  'إعادة التحقق': 'Recheck',
  'حالة المطور • الترخيص ساري': 'Developer status • Valid license',
  'اختبار المبيعات مصرح به': 'Sales testing allowed',
  'ترخيص المطور لا يشمل اختبار المبيعات':
      'Sales testing is not included in this license',
  'عرض مضغوط لهذه الجلسة': 'Compact view for this session',
  'لا توجد سجلات': 'No records',
  'تفاصيل الترخيص': 'License details',
  'تفعيل أو استيراد ترخيص': 'Activate or import a license',
  'اختر إحدى الأدوات المتاحة حسب الصلاحيات الموقّعة.':
      'Choose a tool allowed by your signed permissions.',
  'نوع الترخيص • مطور': 'License type • Developer',
  'تاريخ الانتهاء': 'Expires',
  'بصمة الجهاز': 'Device fingerprint',
  'نسخ البصمة': 'Copy fingerprint',
  'تم نسخ البصمة': 'Fingerprint copied',
  'المفتاح العام للمطور • تم التحقق من التوقيع بنجاح':
      'Developer public key • Signature verified',
  'إصدار التطبيق': 'App version',
  'قاعدة البيانات': 'Database',
  'تفاصيل ترخيص المطور': 'Developer license details',
  'تاريخ الإصدار': 'Issued',
  'الدخول إلى نظام المبيعات للاختبار': 'Open point of sale for testing',
};
