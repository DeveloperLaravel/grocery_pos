# تقرير إعادة هيكلة مشروع Grocery POS

تاريخ التنفيذ 2 يناير 2027. بدأ العمل على الفرع main من شجرة عمل نظيفة. لم أغيّر مخطط قاعدة البيانات أو ملفات التراخيص أو بصمة الجهاز أو إصدارات المكتبات. استخدمت قاعدة بيانات Drift في الذاكرة وتفضيلات وهمية لاختبارات المصادقة والإعدادات.

## المشكلات والتعديلات

- اعتمدت المصادقة على نصوص وقائمة من عنصر واحد وخرائط. استبدلتها بخمسة أحداث Freezed وعمليات مستقلة وحالة AuthStatus تضم حسابًا اختياريًا من نوع AuthUser.
- أصبح التحقق من الاسم وكلمة المرور والتأكيد في النطاق. بقيت صيغة Argon2id وقاعدة خمس محاولات ثم قفل خمس دقائق. تمنع الجلسة المشتركة تداخل محاولتين من نسختين مختلفتين من BLoC.
- يمسح الخروج الجلسة قبل كتابة سجل النشاط ويحفظ هوية صاحب العملية لكتابتها. يظهر تحذير عند فشل السجل مع العودة إلى شاشة الدخول. يقيس اختبار إبطال الجلسة تغير رقم مراجعة الحساب أو تعطيله. لم أضف مهلة خمول جديدة.
- استبدلت عمليات إدارة الموظفين النصية بأنواع محددة وحولت صفوف التخزين إلى نماذج محددة الحقول. بقيت عمليات الإدارة داخل StaffStore.managed التي تعيد فحص صلاحية المدير داخل المعاملة. تستخدم القائمة والبحث والتبويبات سياسة StaffSession.allows المطبقة عند دخول المسارات.
- فصلت مسارات الموظفين عن app_route.dart وأبقيت حراس الترخيص والإعداد قبل فتح واجهة المتجر. احتفظت بصفحة إعدادات الجهاز المستقلة وبملف sections.dart مصدرًا لعناصر التنقل.
- نقلت تخزين ترتيب القوائم إلى MenuPreferences وإدارة الحفظ إلى MenuCubit. بقي المفتاحان menu_order_client_v1 وmenu_order_dev_v1 كما هما. لا تنشر القائمة الترتيب الجديد إلا بعد نجاح الحفظ.
- أضفت ترجمات لواجهات الموظفين، وعالجت لون خطأ المسار وتمريره وظهور تأثير الضغط في لوحة المظهر.
- لم أجد ملفات .dart.dart متتبعة أو مجلدات مفردة بأسماء mapper أو datasource أو repository داخل lib تستدعي الدمج. احتفظت بملف appearance_exit_dialog.dart لاستخدامه في اختبارات الواجهة.

## الهيكل

```text
lib/
  app/
    di/
    navigation/  (sections, menu_order, menu_editor)
    router/      (app_route, staff_routes, مسارات الميزات الأخرى)
  core/
    staff/       (access, staff_gate, staff_store)
    widgets/     (main_shell_page, store_sidebar)
  features/
    auth/
      data/{datasources,models,mappers,repositories}
      domain/{entities,repositories,usecases}
      presentation/{bloc,pages,widgets}
    users/ roles/ permissions/ activity_logs/  (نفس الطبقات)
    menu_settings/
      data/{datasources,repositories}
      domain/{entities,repositories,usecases}
      presentation/bloc/
```

يستخدم إنشاء المدير وتسجيل الدخول نموذجًا مشتركًا. بقيت نافذة ترتيب القوائم في app/navigation وتستخدم الميزة الجديدة. يعتمد كيان الترتيب على أنواع الأقسام الحالية التي تشمل أيقونات Flutter. لم أستبدل بنية التنقل لكل ميزات المتجر، ولم أجرِ مراجعة شاملة لكل عمليات المبيعات والمخزون أو تعريب كل صفحة في التطبيق.

## التحقق

- نجح flutter analyze --no-pub قبل التعديل. نجح التحليل النهائي أيضًا بلا أخطاء أو تحذيرات أو ملاحظات في 258.4 ثانية.
- نجح توليد Freezed وInjectable في نسخة مؤقتة مع حصر التوليد في المخرجات المطلوبة وتجنب إعادة توليد Drift. أعيدت الملفات المولدة آليًا فقط. الخيار --delete-conflicting-outputs تتجاهله النسخة المثبتة. لم يتم تعديل الملفات المولدة يدويًا.
- شغّلت flutter test --no-pub --concurrency=2. نجح 154 اختبارًا وفشل 5 وتخطى المشغّل اختبار ترخيص خارجي لغياب TEST_LICENSE. شغّلت الملفات الثلاثة المتأثرة على نسخة مستقلة من HEAD قبل التعديل وتكررت الإخفاقات الخمسة نفسها.
- في pricing_stock_rules_test.dart يتوقع الاختبار إجراء التطبيق وحده للجرد المعتمد، وتعيد القواعد التطبيق والإلغاء. في product_workspace_test.dart أخفقت ثلاث حالات تتعلق بمحرر المنتج والتصنيف والبحث في نقطة البيع. في settings_route_test.dart يتوقع الاختبار حوار متابعة التعديل بينما الصفحة تحفظ تلقائيًا.
- بعد آخر التعديلات نجحت 23 حالة من تسعة ملفات في جولة مركزة، بينها اختبار إضافي للحفظ التلقائي قبل مغادرة الإعدادات. لم أعد تشغيل المجموعة الكاملة بعد هذه الجولة. لم أغيّر توقعات الاختبارات المخفقة لإخفاء النتائج.
- نجح بناء Windows Debug في build/windows/x64/runner/Debug/grocery_pos.exe. تحدّث ملف kernel_blob.bin داخل المجلد، ويجب الاحتفاظ بمجلد Debug كاملًا. نجح بناء Android Debug لمعمارية ARM64 عبر build_android_test.cmd في build/app/outputs/flutter-apk/app-debug.apk. ظهر تحذير من استخدام desktop_drop وmobile_scanner لإضافة Kotlin Gradle Plugin. لم أغيّر المكتبات.
- لم أختبر تشغيلًا يدويًا على جهاز Android أو عملية بيع حقيقية ولم أبن نسخ إصدار موقعة.

## التشغيل من PowerShell

```powershell
Set-Location E:\grocery_pos
flutter pub get
flutter run -d windows --dart-define-from-file=license_config.json
flutter devices
flutter run -d 'ANDROID_DEVICE_ID' --dart-define-from-file=license_config.json
```

استبدل معرّف جهاز Android بالمعرّف الظاهر في flutter devices. لا تحتاج إلى إعادة التوليد للتشغيل مع المخرجات المرفقة. عند تغيير التعليقات التوضيحية يمكن تشغيل dart run build_runner build.

## الملفات المضافة

- `lib/app/router/staff_routes.dart`
- `lib/features/auth/data/datasources/auth_local_datasource.dart`
- `lib/features/auth/domain/entities/auth_status.dart`
- `lib/features/auth/domain/entities/auth_user.dart`
- `lib/features/auth/domain/usecases/change_password.dart`
- `lib/features/auth/domain/usecases/create_manager.dart`
- `lib/features/auth/domain/usecases/credentials.dart`
- `lib/features/auth/domain/usecases/get_auth_status.dart`
- `lib/features/auth/domain/usecases/login.dart`
- `lib/features/auth/domain/usecases/logout.dart`
- `lib/features/auth/presentation/bloc/auth_event.dart`
- `lib/features/auth/presentation/bloc/auth_state.dart`
- `lib/features/auth/presentation/widgets/account_menu.dart`
- `lib/features/auth/presentation/widgets/change_password_form.dart`
- `lib/features/auth/presentation/widgets/login_form.dart`
- `lib/features/menu_settings/data/datasources/menu_preferences.dart`
- `lib/features/menu_settings/data/repositories/menu_repository_impl.dart`
- `lib/features/menu_settings/domain/entities/menu_order.dart`
- `lib/features/menu_settings/domain/repositories/menu_repository.dart`
- `lib/features/menu_settings/domain/usecases/arrange_menu.dart`
- `lib/features/menu_settings/presentation/bloc/menu_cubit.dart`
- `lib/features/menu_settings/presentation/bloc/menu_cubit.freezed.dart`
- `test/auth_bloc_test.dart`
- `test/menu_persistence_test.dart`

## الملفات المعدلة

- `lib/app/di/injection.config.dart`
- `lib/app/navigation/menu_editor.dart`
- `lib/app/navigation/menu_order.dart`
- `lib/app/router/app_route.dart`
- `lib/app/settings_page.dart`
- `lib/core/l10n/store_strings.dart`
- `lib/core/settings/presentation/appearance_panel.dart`
- `lib/core/staff/access.dart`
- `lib/core/staff/staff_store.dart`
- `lib/core/widgets/main_shell_page.dart`
- `lib/core/widgets/store_sidebar.dart`
- `lib/features/activity_logs/data/mappers/activity_logs_mapper.dart`
- `lib/features/activity_logs/data/models/activity_logs_model.dart`
- `lib/features/activity_logs/data/repositories/activity_logs_repository_impl.dart`
- `lib/features/activity_logs/domain/entities/activity_logs.dart`
- `lib/features/activity_logs/domain/usecases/manage_activity_logs.dart`
- `lib/features/activity_logs/presentation/bloc/activity_logs_bloc.dart`
- `lib/features/activity_logs/presentation/bloc/activity_logs_bloc.freezed.dart`
- `lib/features/activity_logs/presentation/pages/activity_logs_page.dart`
- `lib/features/activity_logs/presentation/widgets/activity_logs_panel.dart`
- `lib/features/auth/data/datasources/passwords.dart`
- `lib/features/auth/data/mappers/auth_mapper.dart`
- `lib/features/auth/data/models/auth_model.dart`
- `lib/features/auth/data/repositories/auth_repository_impl.dart`
- `lib/features/auth/domain/repositories/auth_repository.dart`
- `lib/features/auth/presentation/bloc/auth_bloc.dart`
- `lib/features/auth/presentation/bloc/auth_bloc.freezed.dart`
- `lib/features/auth/presentation/pages/auth_page.dart`
- `lib/features/permissions/data/datasources/permissions_source.dart`
- `lib/features/permissions/data/mappers/permissions_mapper.dart`
- `lib/features/permissions/data/models/permissions_model.dart`
- `lib/features/permissions/data/repositories/permissions_repository_impl.dart`
- `lib/features/permissions/domain/entities/permissions.dart`
- `lib/features/permissions/domain/usecases/manage_permissions.dart`
- `lib/features/permissions/presentation/bloc/permissions_bloc.dart`
- `lib/features/permissions/presentation/bloc/permissions_bloc.freezed.dart`
- `lib/features/permissions/presentation/pages/permissions_page.dart`
- `lib/features/permissions/presentation/widgets/permissions_panel.dart`
- `lib/features/roles/data/datasources/roles_source.dart`
- `lib/features/roles/data/mappers/roles_mapper.dart`
- `lib/features/roles/data/models/roles_model.dart`
- `lib/features/roles/data/repositories/roles_repository_impl.dart`
- `lib/features/roles/domain/entities/roles.dart`
- `lib/features/roles/domain/usecases/manage_roles.dart`
- `lib/features/roles/presentation/bloc/roles_bloc.dart`
- `lib/features/roles/presentation/bloc/roles_bloc.freezed.dart`
- `lib/features/roles/presentation/pages/roles_page.dart`
- `lib/features/roles/presentation/widgets/roles_panel.dart`
- `lib/features/users/data/datasources/users_source.dart`
- `lib/features/users/data/mappers/users_mapper.dart`
- `lib/features/users/data/models/users_model.dart`
- `lib/features/users/data/repositories/users_repository_impl.dart`
- `lib/features/users/domain/entities/users.dart`
- `lib/features/users/domain/usecases/manage_users.dart`
- `lib/features/users/presentation/bloc/users_bloc.dart`
- `lib/features/users/presentation/bloc/users_bloc.freezed.dart`
- `lib/features/users/presentation/pages/users_page.dart`
- `lib/features/users/presentation/widgets/users_panel.dart`
- `test/staff_access_test.dart`

## الملفات المحذوفة وأسبابها

استُبدلت ملفات المصادقة الأربعة بمصدر محلي وكيانات وحالات استخدام ونماذج واجهة مستقلة. بقية الملفات مكونات تنقل قديمة ومساعد مسارات لم تظهر أي مراجع لها خارج مجموعتها عند فحص ملفات Dart. يستخدم التطبيق الحالي StoreSidebar في الواجهتين الواسعة والضيقة.

- `lib/app/navigation/navigation_drawer.dart`
- `lib/app/navigation/navigation_header.dart`
- `lib/app/navigation/navigation_item.dart`
- `lib/app/navigation/navigation_items.dart`
- `lib/app/router/navigation_config.dart`
- `lib/app/router/route_helpers.dart`
- `lib/core/widgets/navigation_bottom_bar.dart`
- `lib/core/widgets/navigation_drawer_widget.dart`
- `lib/core/widgets/navigation_header.dart`
- `lib/core/widgets/navigation_item.dart`
- `lib/core/widgets/navigation_rail_widget.dart`
- `lib/core/widgets/navigation_responsive_layout.dart`
- `lib/features/auth/data/datasources/auth_source.dart`
- `lib/features/auth/domain/entities/auth.dart`
- `lib/features/auth/domain/usecases/manage_auth.dart`
- `lib/features/auth/presentation/widgets/auth_panel.dart`
