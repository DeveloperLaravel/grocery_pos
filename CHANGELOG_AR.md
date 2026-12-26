# سجل التغييرات
- license_manager/lib/issuer.dart يولّد المفاتيح ويحمي البذرة ويوقّع نص JSON المتوافق مع تطبيق البيع.
- history.dart يحفظ ملفات الإصدار عبر Drift. manager_bloc.dart يدير أوامر الإصدار والاستعادة والتصدير. main.dart يقدّم نموذجاً عربياً وسجل بحث واختيار لإعادة الإصدار.
- tool/fixture.dart وverify_license.ps1 يولّدان ملف اختبار ومفتاحاً عاماً مؤقتين للتحقق عبر test/license_test.dart. لا يُكتب المفتاح الخاص للاختبار.
- استُبدل اختبار العدّاد في test/widget_test.dart وأضيف posting_test.dart وdatabase_upgrade_test.dart.
- أضيفت أدلة التشغيل والترخيص وقاعدة البيانات وسكربتات Windows. نُفذ تنسيق شامل على lib وtest وقد يشمل ملفات معدلة محلياً قبل هذه الجلسة.
- أضيف نسخ معرّف التثبيت والتنبيه لملف الإعداد في offline_activation_page.dart وlicense_public_key.dart وتنبيه الأسبوع الأخير في license_entity.dart وlicense_status_page.dart. استخدم ملصق الباركود خط Cairo للأرقام أيضاً. أضيفت اختبارات transaction_guards_test.dart وissuer_test.dart. أصبح توقيع Android عبر متغيرات البيئة في android/app/build.gradle.kts.
- رفع app_database.dart المخطط إلى 13 بعد أن كشف اختبار فعلي قبول مرتجع يتيم. أضيفت فهارس وحماية الكتابة والحذف واختبار منع حذف قيد مرحّل. روجع استيراد أداة الاختبار في مدير التراخيص.
- أُعيد توليد lib/app/di/injection.config.dart عبر LibraryGenerator وأضيف test/injection_test.dart. عولجت ملاحظات الأقواس في قاعدة البيانات والمحاسبة والمرتجعات والتراخيص والضرائب والمشتريات.
- استُبعدت ملفات التوقيع والتراخيص المحلية من التتبع عبر .gitignore. أُرفقت نسخة Windows للمدير داخل Release.

## جولة استكمال الترحيل والتراخيص
- أضيفت قواعد الحسابات والتوزيع إلى sale_posting.dart وpostTrade إلى journal_entries_dao.dart. استُخدمت في sales_dao.dart وsale_payments_dao.dart وreturns_dao.dart وpurchase_transactions_dao.dart وpurchase_receipts_local_datasource.dart. أضيفت اختبارات التكامل في test/trade_cycle_test.dart.
- جُمّع صافي الوردية بالمليم في cash_movements_dao.dart واستُخدم عند الإغلاق في cashier_shifts_dao.dart.
- أنشأت أدوات المدير provision.dart وprovision_windows.ps1 المفتاح المشفّر خارج المشروع ونسخة الإعداد السابق. أضيفت نافذة الوصول المحلية issuer_access.cmd وtool/issuer_access.ps1. لا تُضمَّن مواد التوقيع الخاصة في أي حزمة.
- يدعم issuer.dart تشفير النسخ باستخدام AES-GCM واشتقاق مفتاح مستقل، ويتحقق history.dart من توقيعات الملفات قبل الدمج. حُدّث ManagerBloc والواجهة والاختبارات.
- أضيف build_android_test.cmd لنسخة منفصلة، مع ضبط تسمية التطبيق ونشاط التشغيل في Gradle وAndroidManifest.xml.
