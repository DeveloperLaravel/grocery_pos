# مراجعة حقن الاعتماديات في Grocery POS

شمل الفحص 1608 ملفات في `lib` و`test` و`tool`، منها 1318 ملف Dart غير مولّد قبل التنظيف و1279 بعده. شمل الفحص مجلدات الميزات السبعة عشر.

## نتائج التحقق النهائية

| الأمر | النتيجة |
|---|---|
| dart run build_runner clean | نجح |
| flutter pub get | نجح |
| dart run build_runner build | نجح التوليد الكامل خلال 350 ثانية، ونجحت آخر إعادة توليد خلال 77 ثانية |
| flutter analyze | لا ملاحظات، 163.4 ثانية |
| flutter test | نجح 62 اختبارًا، تخطى اختبارًا واحدًا، صفر إخفاقات |

- ظهرت 759 هوية نوع مختلفة في 759 تسجيلًا مولّدًا، بما فيها SharedPreferences. لم يبق تكرار في تسجيلات المستودعات الثلاثة. لا توجد مسارات قديمة مطلوبة للتنظيف أو ملفات Freezed يتيمة.
- أصبحت catalog وgroups حقلين عامّين نهائيين في ProductsBloc لتوليد استدعاء صحيح. لم يتغير منطق الكتلة.
- أضيف HistoryCubit مع بيانات اختبار إلى developer_guard_test.dart، وأصبح الاختبار يفحص تحديد الرئيسية في القائمة الجانبية الحالية. حُدث معرّف جهاز الاختبار وأهلية العميل التجريبي للائتمان في trade_cycle_test.dart. لم تُعدّل قاعدة بيانات العملاء.
- لم يُنفذ اختبار الترخيص الاختياري في test/license_test.dart لعدم توفير TEST_LICENSE. لم تُختبر نسخة Windows التنفيذية ضمن هذه الأوامر.
- يستثني العدد النهائي للمراجع تغييرًا شكليًا في استيراد داخل core/database أُعيد إلى صيغته الأصلية.

## التسجيلات

- كان ملف `suppliers/data/repository/supplier_repository_impl.dart` محذوفًا قبل بدء العمل. مقارنة نسخة Git بالملف في `repositories` أظهرت تغيير مسار مصدر البيانات فقط. كانت النسخ القديمة من مستودعي الباركود والوحدات غائبة أيضًا.
- وُحّدت تسجيلات BrandBloc وCustomerBloc وCashierShiftsLocalDataSource وPosTerminalsLocalDataSource وProductImageLocalRepository وGetSaleById وGetProductByBarcodeUseCase. احتفظنا بنسخة CustomerEditorBloc المزوّدة بتسجيل Injectable.
- احتفظنا بحالات استخدام الموردين في supplier_usecases.dart لفئات Crud وSearch وFinancial وStatistics وValidation. بقي تحديث التقييم في SupplierManagementUseCases. واجهات TaskEither مستخدمة في التطبيق. أزيلت ملفات بديلة غير مستوردة كانت تستخدم Future.
- احتفظنا بحالات استخدام طرق الدفع المجمعة المستعملة في BLoC. الملفات المستقلة المكررة كانت تستخدم run بدلاً من call ولم يكن لها مستهلك في المشروع.
- يتكرر اسما DeleteProductBarcodeUseCase وSetDefaultBarcodeUseCase في مكتبتين مستقلتين. تختلف هوية النوع ومستودعات التنفيذ بين ProductsRepository وProductBarcodeRepository.
- يسجّل AppModule تفضيلات التطبيق مرة واحدة. يستبدل إعداد الاختبار AppDatabase بعد إلغاء تسجيله. توجد تسجيلات اختبار منفصلة في developer_guard_test.dart.
- أضيف تحقق من عدد نسخ المستودعات الثلاثة في test/injection_test.dart. لم تُعدّل ملفات التوليد يدويًا.

## ملفات المصدر المدمجة والمحذوفة (39)

| الملف القديم | الملف المعتمد |
|---|---|
| `lib/features/finance/payment_methods/domain/usecases/activate_payment_method.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/count_payment_methods.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/create_payment_method.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/deactivate_payment_method.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/delete_payment_method.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/get_all_payment_methods.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/get_default_payment_method.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/get_payment_method_by_id.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/is_payment_method_code_exists.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/search_payment_methods.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/set_default_payment_method.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/finance/payment_methods/domain/usecases/update_payment_method.dart` | `lib/features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart` |
| `lib/features/inventory/stock_transfers/data/mappers/stock_transfer_item_mapper.dart` | `lib/features/inventory/stock_transfers/domain/entities/stock_transfer_item.dart` |
| `lib/features/master_data/brands/presentation/brand/brand_bloc.dart` | `lib/features/master_data/brands/presentation/bloc/brand_bloc.dart` |
| `lib/features/master_data/brands/presentation/brand/brand_event.dart` | `lib/features/master_data/brands/presentation/bloc/brand_event.dart` |
| `lib/features/master_data/brands/presentation/brand/brand_state.dart` | `lib/features/master_data/brands/presentation/bloc/brand_state.dart` |
| `lib/features/master_data/customers/presentation/customer/customer_bloc.dart` | `lib/features/master_data/customers/presentation/bloc/customer_bloc.dart` |
| `lib/features/master_data/customers/presentation/customer/customer_editor_bloc.dart` | `lib/features/master_data/customers/presentation/bloc/customer_editor_bloc.dart` |
| `lib/features/master_data/customers/presentation/customer/customer_event.dart` | `lib/features/master_data/customers/presentation/bloc/customer_event.dart` |
| `lib/features/master_data/customers/presentation/customer/customer_state.dart` | `lib/features/master_data/customers/presentation/bloc/customer_state.dart` |
| `lib/features/master_data/customers/presentation/customer/editor_models.dart` | `lib/features/master_data/customers/presentation/bloc/editor_models.dart` |
| `lib/features/master_data/products/domain/usecases/product/get_product_by_id.dart` | `lib/features/master_data/products/domain/usecases/barcodes/get_product_by_barcode_usecase.dart` |
| `lib/features/master_data/products/product_images/data/database/product_image_local_repository.dart` | `lib/features/master_data/products/product_images/data/datasources/product_image_local_repository.dart` |
| `lib/features/master_data/products/product_images/data/database/product_image_local_repository_impl.dart` | `lib/features/master_data/products/product_images/data/datasources/product_image_local_repository_impl.dart` |
| `lib/features/master_data/products/product_images/data/mapper/product_image_mapper.dart` | `lib/features/master_data/products/product_images/data/mappers/product_image_mapper.dart` |
| `lib/features/master_data/suppliers/domain/usecases/supplier_crud_usecases.dart` | `lib/features/master_data/suppliers/domain/usecases/supplier_usecases.dart` |
| `lib/features/master_data/suppliers/domain/usecases/supplier_financial_usecases.dart` | `lib/features/master_data/suppliers/domain/usecases/supplier_usecases.dart` |
| `lib/features/master_data/suppliers/domain/usecases/supplier_search_usecases.dart` | `lib/features/master_data/suppliers/domain/usecases/supplier_usecases.dart` |
| `lib/features/master_data/suppliers/domain/usecases/supplier_statistics_usecases.dart` | `lib/features/master_data/suppliers/domain/usecases/supplier_usecases.dart` |
| `lib/features/master_data/suppliers/domain/usecases/supplier_validation_usecases.dart` | `lib/features/master_data/suppliers/domain/usecases/supplier_usecases.dart` |
| `lib/features/master_data/suppliers/presentation/pages/widget/supplier_details_dialog.dart` | `lib/features/master_data/suppliers/presentation/widgets/supplier_details_dialog.dart` |
| `lib/features/master_data/suppliers/presentation/pages/widget/supplier_form_dialog.dart` | `lib/features/master_data/suppliers/presentation/widgets/supplier_form_dialog.dart` |
| `lib/features/pos/cashier_shifts/data/database/cashier_shifts_local_data_source.dart` | `lib/features/pos/cashier_shifts/data/datasources/cashier_shifts_local_data_source.dart` |
| `lib/features/pos/cashier_shifts/data/database/cashier_shifts_local_data_source_impl.dart` | `lib/features/pos/cashier_shifts/data/datasources/cashier_shifts_local_data_source_impl.dart` |
| `lib/features/pos/terminals/data/database/pos_terminals_local_data_source.dart` | `lib/features/pos/terminals/data/datasources/pos_terminals_local_data_source.dart` |
| `lib/features/pos/terminals/data/database/pos_terminals_local_data_source_impl.dart` | `lib/features/pos/terminals/data/datasources/pos_terminals_local_data_source_impl.dart` |
| `lib/features/purchases/purchase_orders/domain/entities/purchase_item.dart` | `lib/features/purchases/purchase_orders/domain/entities/return_entity.dart` |
| `lib/features/reports/data/mappers/top_product_report_model.dart` | `lib/features/reports/data/models/top_product_report_model.dart` |
| `lib/features/sales/domain/usecases/get_sale_by_id.dart.dart` | `lib/features/sales/domain/usecases/get_sale_by_id.dart` |

## ملفات المصدر المنقولة (103)

| السابق | الجديد |
|---|---|
| `lib/features/accounting/data/database/account_local_datasource.dart` | `lib/features/accounting/data/datasources/account_local_datasource.dart` |
| `lib/features/accounting/data/database/account_local_datasource_impl.dart` | `lib/features/accounting/data/datasources/account_local_datasource_impl.dart` |
| `lib/features/accounting/data/database/journal_entry_line_local_datasource.dart` | `lib/features/accounting/data/datasources/journal_entry_line_local_datasource.dart` |
| `lib/features/accounting/data/database/journal_entry_line_local_datasource_impl.dart` | `lib/features/accounting/data/datasources/journal_entry_line_local_datasource_impl.dart` |
| `lib/features/accounting/data/database/journal_entry_local_datasource.dart` | `lib/features/accounting/data/datasources/journal_entry_local_datasource.dart` |
| `lib/features/accounting/data/database/journal_entry_local_datasource_impl.dart` | `lib/features/accounting/data/datasources/journal_entry_local_datasource_impl.dart` |
| `lib/features/backup/presentation/backup_page.dart` | `lib/features/backup/presentation/pages/backup_page.dart` |
| `lib/features/developer/data/local_developer_repository.dart` | `lib/features/developer/data/repositories/local_developer_repository.dart` |
| `lib/features/developer/domain/developer.dart` | `lib/features/developer/domain/repositories/developer.dart` |
| `lib/features/developer/presentation/developer_activation_page.dart` | `lib/features/developer/presentation/pages/developer_activation_page.dart` |
| `lib/features/developer/presentation/developer_cubit.dart` | `lib/features/developer/presentation/bloc/developer_cubit.dart` |
| `lib/features/developer/presentation/developer_dashboard_page.dart` | `lib/features/developer/presentation/pages/developer_dashboard_page.dart` |
| `lib/features/finance/customer_payments/data/database/allocations/customer_payment_allocations_local_data_source.dart` | `lib/features/finance/customer_payments/data/datasources/allocations/customer_payment_allocations_local_data_source.dart` |
| `lib/features/finance/customer_payments/data/database/allocations/customer_payment_allocations_local_data_source_impl.dart` | `lib/features/finance/customer_payments/data/datasources/allocations/customer_payment_allocations_local_data_source_impl.dart` |
| `lib/features/finance/customer_payments/data/database/customer_payments/customer_payment_allocations_local_data_source_impl.dart` | `lib/features/finance/customer_payments/data/datasources/customer_payments/customer_payments_local_data_source_impl.dart` |
| `lib/features/finance/customer_payments/data/database/customer_payments/customer_payments_local_data_source_impl.dart` | `lib/features/finance/customer_payments/data/datasources/customer_payments/customer_payments_local_data_source.dart` |
| `lib/features/finance/expense_categories/data/database/expense_category_local_data_source.dart` | `lib/features/finance/expense_categories/data/datasources/expense_category_local_data_source.dart` |
| `lib/features/finance/expense_categories/data/database/expense_category_local_data_source_impl.dart` | `lib/features/finance/expense_categories/data/datasources/expense_category_local_data_source_impl.dart` |
| `lib/features/finance/expenses/data/database/expenses_local_data_source.dart` | `lib/features/finance/expenses/data/datasources/expenses_local_data_source.dart` |
| `lib/features/finance/expenses/data/database/expenses_local_data_source_impl.dart` | `lib/features/finance/expenses/data/datasources/expenses_local_data_source_impl.dart` |
| `lib/features/finance/payment_methods/data/database/payment_methods_local_data_source.dart` | `lib/features/finance/payment_methods/data/datasources/payment_methods_local_data_source.dart` |
| `lib/features/finance/payment_methods/data/database/payment_methods_local_data_source_impl.dart` | `lib/features/finance/payment_methods/data/datasources/payment_methods_local_data_source_impl.dart` |
| `lib/features/home/data/database/home_local_data_source.dart` | `lib/features/home/data/datasources/home_local_data_source.dart` |
| `lib/features/home/data/database/home_local_data_source_impl.dart` | `lib/features/home/data/datasources/home_local_data_source_impl.dart` |
| `lib/features/inventory/product_stocks/data/database/product_stocks_local_data_source.dart` | `lib/features/inventory/product_stocks/data/datasources/product_stocks_local_data_source.dart` |
| `lib/features/inventory/product_stocks/data/database/product_stocks_local_data_source_impl.dart` | `lib/features/inventory/product_stocks/data/datasources/product_stocks_local_data_source_impl.dart` |
| `lib/features/inventory/stock_adjustments/data/database/stock_adjustments_local_datasource.dart` | `lib/features/inventory/stock_adjustments/data/datasources/stock_adjustments_local_datasource.dart` |
| `lib/features/inventory/stock_adjustments/data/database/stock_adjustments_local_datasource_impl.dart` | `lib/features/inventory/stock_adjustments/data/datasources/stock_adjustments_local_datasource_impl.dart` |
| `lib/features/inventory/stock_counts/data/database/stock_counts_local_data_source.dart` | `lib/features/inventory/stock_counts/data/datasources/stock_counts_local_data_source.dart` |
| `lib/features/inventory/stock_counts/data/database/stock_counts_local_data_source_impl.dart` | `lib/features/inventory/stock_counts/data/datasources/stock_counts_local_data_source_impl.dart` |
| `lib/features/inventory/stock_movements/data/database/stock_movements_local_datasource.dart` | `lib/features/inventory/stock_movements/data/datasources/stock_movements_local_datasource.dart` |
| `lib/features/inventory/stock_movements/data/database/stock_movements_local_datasource_impl.dart` | `lib/features/inventory/stock_movements/data/datasources/stock_movements_local_datasource_impl.dart` |
| `lib/features/inventory/stock_transfers/data/database/stock_transfers_local_data_source.dart` | `lib/features/inventory/stock_transfers/data/datasources/stock_transfers_local_data_source.dart` |
| `lib/features/inventory/stock_transfers/data/database/stock_transfers_local_data_source_impl.dart` | `lib/features/inventory/stock_transfers/data/datasources/stock_transfers_local_data_source_impl.dart` |
| `lib/features/inventory/stores/data/database/stores_local_data_source_impl.dart` | `lib/features/inventory/stores/data/datasources/stores_local_data_source_impl.dart` |
| `lib/features/inventory/stores/data/database/stores_local_datasource.dart` | `lib/features/inventory/stores/data/datasources/stores_local_datasource.dart` |
| `lib/features/inventory/stores/domain/params/create_store_params.dart` | `lib/features/inventory/stores/domain/entities/create_store_params.dart` |
| `lib/features/inventory/stores/domain/params/update_store_params.dart` | `lib/features/inventory/stores/domain/entities/update_store_params.dart` |
| `lib/features/master_data/products/data/catalog_repository.dart` | `lib/features/master_data/products/data/repositories/catalog_repository.dart` |
| `lib/features/pos/cash_movements/data/database/cash_movements_local_data_source.dart` | `lib/features/pos/cash_movements/data/datasources/cash_movements_local_data_source.dart` |
| `lib/features/pos/cash_movements/data/database/cash_movements_local_data_source_impl.dart` | `lib/features/pos/cash_movements/data/datasources/cash_movements_local_data_source_impl.dart` |
| `lib/features/pos/cash_registers/data/database/cash_registers_local_data_source.dart` | `lib/features/pos/cash_registers/data/datasources/cash_registers_local_data_source.dart` |
| `lib/features/pos/cash_registers/data/database/cash_registers_local_data_source_impl.dart` | `lib/features/pos/cash_registers/data/datasources/cash_registers_local_data_source_impl.dart` |
| `lib/features/pos/held_sales/data/database/pos_held_sales_local_data_source.dart` | `lib/features/pos/held_sales/data/datasources/pos_held_sales_local_data_source.dart` |
| `lib/features/pos/held_sales/data/database/pos_held_sales_local_data_source_impl.dart` | `lib/features/pos/held_sales/data/datasources/pos_held_sales_local_data_source_impl.dart` |
| `lib/features/pos/settings/data/database/pos_settings_local_data_source.dart` | `lib/features/pos/settings/data/datasources/pos_settings_local_data_source.dart` |
| `lib/features/pos/settings/data/database/pos_settings_local_data_source_impl.dart` | `lib/features/pos/settings/data/datasources/pos_settings_local_data_source_impl.dart` |
| `lib/features/pos/shared/presentation/pos_surface.dart` | `lib/features/pos/shared/presentation/widgets/pos_surface.dart` |
| `lib/features/pricing/coupon_usages/data/database/coupon_usages_local_datasource.dart` | `lib/features/pricing/coupon_usages/data/datasources/coupon_usages_local_datasource.dart` |
| `lib/features/pricing/coupon_usages/data/database/coupon_usages_local_datasource_impl.dart` | `lib/features/pricing/coupon_usages/data/datasources/coupon_usages_local_datasource_impl.dart` |
| `lib/features/pricing/coupons/data/database/coupons_local_datasource.dart` | `lib/features/pricing/coupons/data/datasources/coupons_local_datasource.dart` |
| `lib/features/pricing/coupons/data/database/coupons_local_datasource_impl.dart` | `lib/features/pricing/coupons/data/datasources/coupons_local_datasource_impl.dart` |
| `lib/features/pricing/coupons/data/model/coupon_model.dart` | `lib/features/pricing/coupons/data/models/coupon_model.dart` |
| `lib/features/pricing/discount_rules/data/database/discount_rule_local_data_source.dart` | `lib/features/pricing/discount_rules/data/datasources/discount_rule_local_data_source.dart` |
| `lib/features/pricing/discount_rules/data/database/discount_rule_local_data_source_impl.dart` | `lib/features/pricing/discount_rules/data/datasources/discount_rule_local_data_source_impl.dart` |
| `lib/features/pricing/price_list_items/data/database/price_list_items_local_data_source.dart` | `lib/features/pricing/price_list_items/data/datasources/price_list_items_local_data_source.dart` |
| `lib/features/pricing/price_list_items/data/database/price_list_items_local_data_source_impl.dart` | `lib/features/pricing/price_list_items/data/datasources/price_list_items_local_data_source_impl.dart` |
| `lib/features/pricing/price_lists/data/database/price_lists_local_data_source.dart` | `lib/features/pricing/price_lists/data/datasources/price_lists_local_data_source.dart` |
| `lib/features/pricing/price_lists/data/database/price_lists_local_data_source_impl.dart` | `lib/features/pricing/price_lists/data/datasources/price_lists_local_data_source_impl.dart` |
| `lib/features/pricing/product_taxes/data/database/product_taxes_local_data_source.dart` | `lib/features/pricing/product_taxes/data/datasources/product_taxes_local_data_source.dart` |
| `lib/features/pricing/product_taxes/data/database/product_taxes_local_data_source_impl.dart` | `lib/features/pricing/product_taxes/data/datasources/product_taxes_local_data_source_impl.dart` |
| `lib/features/pricing/sale_taxes/data/database/sale_tax_local_data_source.dart` | `lib/features/pricing/sale_taxes/data/datasources/sale_tax_local_data_source.dart` |
| `lib/features/pricing/sale_taxes/data/database/sale_tax_local_data_source_impl.dart` | `lib/features/pricing/sale_taxes/data/datasources/sale_tax_local_data_source_impl.dart` |
| `lib/features/pricing/taxes/data/database/taxes_local_data_source.dart` | `lib/features/pricing/taxes/data/datasources/taxes_local_data_source.dart` |
| `lib/features/pricing/taxes/data/database/taxes_local_data_source_impl.dart` | `lib/features/pricing/taxes/data/datasources/taxes_local_data_source_impl.dart` |
| `lib/features/purchases/purchase_orders/data/database/purchase_item_local_repository.dart` | `lib/features/purchases/purchase_orders/data/datasources/purchase_item_local_repository.dart` |
| `lib/features/purchases/purchase_orders/data/database/purchase_orders_local_datasource.dart` | `lib/features/purchases/purchase_orders/data/datasources/purchase_orders_local_datasource.dart` |
| `lib/features/purchases/purchase_orders/domain/entities/purchase_order.dart` | `lib/features/purchases/purchase_orders/domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/domain/enums/purchase_order.dart` | `lib/features/purchases/purchase_orders/domain/entities/purchase_order.dart` |
| `lib/features/purchases/purchase_payments/data/database/purchase_payment_local_datasource_impl.dart` | `lib/features/purchases/purchase_payments/data/datasources/purchase_payment_local_datasource_impl.dart` |
| `lib/features/purchases/purchase_payments/data/database/purchase_payments_local_data_source.dart` | `lib/features/purchases/purchase_payments/data/datasources/purchase_payments_local_data_source.dart` |
| `lib/features/purchases/purchase_payments/data/models/purchase_payment_model.dart.dart` | `lib/features/purchases/purchase_payments/data/models/purchase_payment_model.dart` |
| `lib/features/purchases/purchase_receipts/data/database/purchase_receipts_local_datasource.dart` | `lib/features/purchases/purchase_receipts/data/datasources/purchase_receipts_local_datasource.dart` |
| `lib/features/purchases/supplier_products/data/database/supplier_product_local_datasource_impl.dart` | `lib/features/purchases/supplier_products/data/datasources/supplier_product_local_datasource_impl.dart` |
| `lib/features/purchases/supplier_products/data/database/supplier_products_local_datasource.dart` | `lib/features/purchases/supplier_products/data/datasources/supplier_products_local_datasource.dart` |
| `lib/features/purchases/supplier_products/domain/usecases/supplier_product_history_usecases.dart.dart` | `lib/features/purchases/supplier_products/domain/usecases/supplier_product_history_usecases.dart` |
| `lib/features/reports/data/database/reports_local_datasource.dart` | `lib/features/reports/data/datasources/reports_local_datasource.dart` |
| `lib/features/reports/data/database/reports_local_datasource_impl.dart` | `lib/features/reports/data/datasources/reports_local_datasource_impl.dart` |
| `lib/features/reports/presentation/reports_page.dart` | `lib/features/reports/presentation/pages/reports_page.dart` |
| `lib/features/returns/data/database/returns_local_data_source.dart` | `lib/features/returns/data/datasources/returns_local_data_source.dart` |
| `lib/features/returns/data/database/returns_local_data_source_impl.dart` | `lib/features/returns/data/datasources/returns_local_data_source_impl.dart` |
| `lib/features/sales/data/database/sales_local_data_source.dart` | `lib/features/sales/data/datasources/sales_local_data_source.dart` |
| `lib/features/sales/data/database/sales_local_data_source_impl.dart` | `lib/features/sales/data/datasources/sales_local_data_source_impl.dart` |
| `lib/features/system/audit_logs/data/database/audit_logs_local_datasource.dart` | `lib/features/system/audit_logs/data/datasources/audit_logs_local_datasource.dart` |
| `lib/features/system/audit_logs/data/database/audit_logs_local_datasource_impl.dart` | `lib/features/system/audit_logs/data/datasources/audit_logs_local_datasource_impl.dart` |
| `lib/features/system/device_registrations/data/database/device_registrations_local_datasource.dart` | `lib/features/system/device_registrations/data/datasources/device_registrations_local_datasource.dart` |
| `lib/features/system/device_registrations/data/database/device_registrations_local_datasource_impl.dart` | `lib/features/system/device_registrations/data/datasources/device_registrations_local_datasource_impl.dart` |
| `lib/features/system/number_sequences/data/database/number_sequences_local_datasource.dart` | `lib/features/system/number_sequences/data/datasources/number_sequences_local_datasource.dart` |
| `lib/features/system/number_sequences/data/database/number_sequences_local_datasource_impl.dart` | `lib/features/system/number_sequences/data/datasources/number_sequences_local_datasource_impl.dart` |
| `lib/features/system/number_sequences/data/services/receipt_pdf_service.dart` | `lib/features/system/number_sequences/data/datasources/receipt_pdf_service.dart` |
| `lib/features/system/sync_logs/data/database/sync_logs_local_datasource.dart` | `lib/features/system/sync_logs/data/datasources/sync_logs_local_datasource.dart` |
| `lib/features/system/sync_logs/data/database/sync_logs_local_datasource_impl.dart` | `lib/features/system/sync_logs/data/datasources/sync_logs_local_datasource_impl.dart` |
| `lib/features/system/sync_queue/data/database/sync_queue_local_datasource.dart` | `lib/features/system/sync_queue/data/datasources/sync_queue_local_datasource.dart` |
| `lib/features/system/sync_queue/data/database/sync_queue_local_datasource_impl.dart` | `lib/features/system/sync_queue/data/datasources/sync_queue_local_datasource_impl.dart` |
| `lib/features/system/synchronization/data/database/audit_logs_local_datasource.dart` | `lib/features/system/synchronization/data/datasources/audit_logs_local_datasource.dart` |
| `lib/features/system/synchronization/data/database/device_registrations_local_datasource.dart` | `lib/features/system/synchronization/data/datasources/device_registrations_local_datasource.dart` |
| `lib/features/system/synchronization/data/database/number_sequences_local_datasource.dart` | `lib/features/system/synchronization/data/datasources/number_sequences_local_datasource.dart` |
| `lib/features/system/synchronization/data/database/sync_logs_local_datasource.dart` | `lib/features/system/synchronization/data/datasources/sync_logs_local_datasource.dart` |
| `lib/features/system/synchronization/data/database/sync_queue_local_datasource.dart` | `lib/features/system/synchronization/data/datasources/sync_queue_local_datasource.dart` |
| `lib/features/transactions/customer_transactions/data/database/customer_transactions_local_datasource.dart` | `lib/features/transactions/customer_transactions/data/datasources/customer_transactions_local_datasource.dart` |
| `lib/features/transactions/customer_transactions/data/database/customer_transactions_local_datasource_impl.dart` | `lib/features/transactions/customer_transactions/data/datasources/customer_transactions_local_datasource_impl.dart` |
| `lib/features/transactions/supplier_transactions/data/database/supplier_transactions_local_datasource.dart` | `lib/features/transactions/supplier_transactions/data/datasources/supplier_transactions_local_datasource.dart` |
| `lib/features/transactions/supplier_transactions/data/database/supplier_transactions_local_datasource_impl.dart` | `lib/features/transactions/supplier_transactions/data/datasources/supplier_transactions_local_datasource_impl.dart` |

## مخرجات Freezed اليتيمة المنقولة خارج المشروع

- `lib/features/master_data/brands/presentation/brand/brand_event.freezed.dart`
- `lib/features/master_data/brands/presentation/brand/brand_state.freezed.dart`
- `lib/features/master_data/customers/presentation/customer/customer_event.freezed.dart`
- `lib/features/master_data/customers/presentation/customer/customer_state.freezed.dart`
- `lib/features/master_data/customers/presentation/customer/editor_models.freezed.dart`
- `lib/features/pricing/coupons/data/model/coupon_model.freezed.dart`
- `lib/features/developer/presentation/developer_cubit.freezed.dart`
- `lib/features/reports/data/mappers/top_product_report_model.freezed.dart`
- `lib/features/inventory/stores/domain/params/create_store_params.freezed.dart`
- `lib/features/inventory/stores/domain/params/update_store_params.freezed.dart`
- `lib/features/purchases/purchase_orders/domain/enums/purchase_order.freezed.dart`

## المراجع المصححة (140 في 97 ملفًا)

حُذفت أيضًا استيرادات CRUD والبحث المنفصلة وقائمة hide في SupplierBloc، وصُحّح توجيه part لملف PurchaseItem.

| الملف | المرجع السابق | المرجع الجديد |
|---|---|---|
| `lib/main.dart` | `features/developer/domain/developer.dart` | `features/developer/domain/repositories/developer.dart` |
| `lib/app/router/app_route.dart` | `../../features/developer/presentation/developer_activation_page.dart` | `../../features/developer/presentation/pages/developer_activation_page.dart` |
| `lib/app/router/app_route.dart` | `../../features/developer/presentation/developer_dashboard_page.dart` | `../../features/developer/presentation/pages/developer_dashboard_page.dart` |
| `lib/app/router/app_route.dart` | `../../features/developer/presentation/developer_cubit.dart` | `../../features/developer/presentation/bloc/developer_cubit.dart` |
| `lib/app/router/app_route.dart` | `../../features/reports/presentation/reports_page.dart` | `../../features/reports/presentation/pages/reports_page.dart` |
| `lib/app/router/app_route.dart` | `../../features/purchases/purchase_orders/domain/enums/purchase_order.dart` | `../../features/purchases/purchase_orders/domain/entities/purchase_order.dart` |
| `lib/core/licensing/license_guard.dart` | `../../features/developer/domain/developer.dart` | `../../features/developer/domain/repositories/developer.dart` |
| `lib/core/widgets/main_shell_page.dart` | `../../features/developer/domain/developer.dart` | `../../features/developer/domain/repositories/developer.dart` |
| `lib/features/backup/backup.dart` | `presentation/backup_page.dart` | `presentation/pages/backup_page.dart` |
| `lib/features/backup/presentation/pages/backup_page.dart` | `../../../app/di/injection.dart` | `../../../../app/di/injection.dart` |
| `lib/features/backup/presentation/pages/backup_page.dart` | `bloc/backup_bloc.dart` | `../bloc/backup_bloc.dart` |
| `lib/features/backup/presentation/pages/backup_page.dart` | `bloc/backup_event.dart` | `../bloc/backup_event.dart` |
| `lib/features/backup/presentation/pages/backup_page.dart` | `bloc/backup_state.dart` | `../bloc/backup_state.dart` |
| `lib/features/developer/data/repositories/local_developer_repository.dart` | `../../licensing/domain/repositories/license_repository.dart` | `../../../licensing/domain/repositories/license_repository.dart` |
| `lib/features/developer/data/repositories/local_developer_repository.dart` | `../../../core/database/app_database.dart` | `../../../../core/database/app_database.dart` |
| `lib/features/developer/data/repositories/local_developer_repository.dart` | `../../../core/licensing/clock/trusted_clock_service.dart` | `../../../../core/licensing/clock/trusted_clock_service.dart` |
| `lib/features/developer/data/repositories/local_developer_repository.dart` | `../../../core/licensing/device/device_fingerprint_service.dart` | `../../../../core/licensing/device/device_fingerprint_service.dart` |
| `lib/features/developer/data/repositories/local_developer_repository.dart` | `../../../core/licensing/crypto/license_public_key.dart` | `../../../../core/licensing/crypto/license_public_key.dart` |
| `lib/features/developer/data/repositories/local_developer_repository.dart` | `../domain/developer.dart` | `../../domain/repositories/developer.dart` |
| `lib/features/developer/presentation/pages/developer_activation_page.dart` | `../../../app/di/injection.dart` | `../../../../app/di/injection.dart` |
| `lib/features/developer/presentation/pages/developer_activation_page.dart` | `../../../core/licensing/device/device_fingerprint_service.dart` | `../../../../core/licensing/device/device_fingerprint_service.dart` |
| `lib/features/developer/presentation/pages/developer_activation_page.dart` | `../domain/developer.dart` | `../../domain/repositories/developer.dart` |
| `lib/features/developer/presentation/bloc/developer_cubit.dart` | `../domain/developer.dart` | `../../domain/repositories/developer.dart` |
| `lib/features/developer/presentation/pages/developer_dashboard_page.dart` | `../domain/developer.dart` | `../../domain/repositories/developer.dart` |
| `lib/features/developer/presentation/pages/developer_dashboard_page.dart` | `developer_cubit.dart` | `../bloc/developer_cubit.dart` |
| `lib/features/reports/presentation/pages/reports_page.dart` | `../../../app/di/injection.dart` | `../../../../app/di/injection.dart` |
| `lib/features/reports/presentation/pages/reports_page.dart` | `bloc/reports_bloc.dart` | `../bloc/reports_bloc.dart` |
| `lib/features/accounting/data/repositories/account_repository_impl.dart` | `../database/account_local_datasource.dart` | `../datasources/account_local_datasource.dart` |
| `lib/features/accounting/data/repositories/journal_entry_line_repository_impl.dart` | `../database/journal_entry_line_local_datasource.dart` | `../datasources/journal_entry_line_local_datasource.dart` |
| `lib/features/accounting/data/repositories/journal_entry_repository_impl.dart` | `../database/journal_entry_local_datasource.dart` | `../datasources/journal_entry_local_datasource.dart` |
| `lib/features/home/data/repositories/catalog_home_changes.dart` | `package:grocery_pos/features/master_data/products/data/catalog_repository.dart` | `package:grocery_pos/features/master_data/products/data/repositories/catalog_repository.dart` |
| `lib/features/home/data/repositories/home_repository_impl.dart` | `../database/home_local_data_source.dart` | `../datasources/home_local_data_source.dart` |
| `lib/features/master_data/products/data/repositories/catalog_repository.dart` | `../domain/repositories/catalog_repository.dart` | `../../domain/repositories/catalog_repository.dart` |
| `lib/features/master_data/products/data/repositories/catalog_repository.dart` | `../domain/entities/catalog.dart` | `../../domain/entities/catalog.dart` |
| `lib/features/reports/data/repositories/reports_repository_impl.dart` | `../database/reports_local_datasource.dart` | `../datasources/reports_local_datasource.dart` |
| `lib/features/returns/data/repositories/returns_repository_impl.dart` | `../database/returns_local_data_source.dart` | `../datasources/returns_local_data_source.dart` |
| `lib/features/sales/data/repositories/sales_repository_impl.dart` | `../database/sales_local_data_source.dart` | `../datasources/sales_local_data_source.dart` |
| `lib/features/finance/expenses/data/repositories/expense_repository_impl.dart` | `../database/expenses_local_data_source.dart` | `../datasources/expenses_local_data_source.dart` |
| `lib/features/finance/expense_categories/data/repositories/expense_category_repository_impl.dart` | `../database/expense_category_local_data_source.dart` | `../datasources/expense_category_local_data_source.dart` |
| `lib/features/finance/payment_methods/data/repositories/payment_method_repository_impl.dart` | `../database/payment_methods_local_data_source.dart` | `../datasources/payment_methods_local_data_source.dart` |
| `lib/features/inventory/product_stocks/data/repositories/product_stocks_repository_impl.dart` | `../database/product_stocks_local_data_source.dart` | `../datasources/product_stocks_local_data_source.dart` |
| `lib/features/inventory/stock_adjustments/data/repositories/stock_adjustments_repository_impl.dart` | `../database/stock_adjustments_local_datasource.dart` | `../datasources/stock_adjustments_local_datasource.dart` |
| `lib/features/inventory/stock_counts/data/repositories/stock_count_repository_impl.dart` | `../database/stock_counts_local_data_source.dart` | `../datasources/stock_counts_local_data_source.dart` |
| `lib/features/inventory/stock_movements/data/repositories/stock_movements_repository_impl.dart` | `../database/stock_movements_local_datasource.dart` | `../datasources/stock_movements_local_datasource.dart` |
| `lib/features/inventory/stock_transfers/data/repositories/stock_transfer_repository_impl.dart` | `../database/stock_transfers_local_data_source.dart` | `../datasources/stock_transfers_local_data_source.dart` |
| `lib/features/inventory/stores/data/mappers/store_mapper.dart` | `../../domain/params/create_store_params.dart` | `../../domain/entities/create_store_params.dart` |
| `lib/features/inventory/stores/data/mappers/store_mapper.dart` | `../../domain/params/update_store_params.dart` | `../../domain/entities/update_store_params.dart` |
| `lib/features/inventory/stores/data/repositories/stores_repository_impl.dart` | `../../domain/params/create_store_params.dart` | `../../domain/entities/create_store_params.dart` |
| `lib/features/inventory/stores/data/repositories/stores_repository_impl.dart` | `../../domain/params/update_store_params.dart` | `../../domain/entities/update_store_params.dart` |
| `lib/features/inventory/stores/data/repositories/stores_repository_impl.dart` | `../database/stores_local_datasource.dart` | `../datasources/stores_local_datasource.dart` |
| `lib/features/inventory/stores/domain/repositories/stores_repository.dart` | `../params/create_store_params.dart` | `../entities/create_store_params.dart` |
| `lib/features/inventory/stores/domain/repositories/stores_repository.dart` | `../params/update_store_params.dart` | `../entities/update_store_params.dart` |
| `lib/features/inventory/stores/domain/usecases/store_crud_usecases.dart` | `../params/create_store_params.dart` | `../entities/create_store_params.dart` |
| `lib/features/inventory/stores/domain/usecases/store_crud_usecases.dart` | `../params/update_store_params.dart` | `../entities/update_store_params.dart` |
| `lib/features/inventory/stores/presentation/bloc/stores_event.dart` | `../../domain/params/create_store_params.dart` | `../../domain/entities/create_store_params.dart` |
| `lib/features/inventory/stores/presentation/bloc/stores_event.dart` | `../../domain/params/update_store_params.dart` | `../../domain/entities/update_store_params.dart` |
| `lib/features/inventory/stores/presentation/pages/stores_form_dialog.dart` | `../../domain/params/create_store_params.dart` | `../../domain/entities/create_store_params.dart` |
| `lib/features/inventory/stores/presentation/pages/stores_form_dialog.dart` | `../../domain/params/update_store_params.dart` | `../../domain/entities/update_store_params.dart` |
| `lib/features/master_data/categories/domain/repositories/category_repository.dart` | `../../domain/entities/category.dart` | `../entities/category.dart` |
| `lib/features/pos/cashier_shifts/presentation/pages/cashier_shifts_page.dart` | `../../../shared/presentation/pos_surface.dart` | `../../../shared/presentation/widgets/pos_surface.dart` |
| `lib/features/pos/cash_movements/data/repositories/cash_movement_repository_impl.dart` | `../database/cash_movements_local_data_source.dart` | `../datasources/cash_movements_local_data_source.dart` |
| `lib/features/pos/cash_registers/data/repositories/cash_register_repository_impl.dart` | `../database/cash_registers_local_data_source.dart` | `../datasources/cash_registers_local_data_source.dart` |
| `lib/features/pos/held_sales/data/repositories/pos_held_sale_repository_impl.dart` | `../database/pos_held_sales_local_data_source.dart` | `../datasources/pos_held_sales_local_data_source.dart` |
| `lib/features/pos/held_sales/presentation/pages/pos_held_sales_pages.dart` | `../../../shared/presentation/pos_surface.dart` | `../../../shared/presentation/widgets/pos_surface.dart` |
| `lib/features/pos/settings/data/repositories/pos_settings_repository_impl.dart` | `../database/pos_settings_local_data_source.dart` | `../datasources/pos_settings_local_data_source.dart` |
| `lib/features/pos/terminals/presentation/pages/pos_terminals_pages.dart` | `../../../shared/presentation/pos_surface.dart` | `../../../shared/presentation/widgets/pos_surface.dart` |
| `lib/features/pricing/coupons/data/datasources/coupons_local_datasource.dart` | `../model/coupon_model.dart` | `../models/coupon_model.dart` |
| `lib/features/pricing/coupons/data/datasources/coupons_local_datasource_impl.dart` | `../model/coupon_model.dart` | `../models/coupon_model.dart` |
| `lib/features/pricing/coupons/data/mappers/coupon_mapper.dart` | `../model/coupon_model.dart` | `../models/coupon_model.dart` |
| `lib/features/pricing/coupons/data/repositories/coupon_repository_impl.dart` | `../database/coupons_local_datasource.dart` | `../datasources/coupons_local_datasource.dart` |
| `lib/features/pricing/coupon_usages/data/repositories/coupon_usage_repository_impl.dart` | `../database/coupon_usages_local_datasource.dart` | `../datasources/coupon_usages_local_datasource.dart` |
| `lib/features/pricing/discount_rules/data/repositories/discount_rule_repository_impl.dart` | `../database/discount_rule_local_data_source.dart` | `../datasources/discount_rule_local_data_source.dart` |
| `lib/features/pricing/price_lists/data/repositories/price_list_repository_impl.dart` | `../database/price_lists_local_data_source.dart` | `../datasources/price_lists_local_data_source.dart` |
| `lib/features/pricing/price_list_items/data/repositories/price_list_item_repository_impl.dart` | `../database/price_list_items_local_data_source.dart` | `../datasources/price_list_items_local_data_source.dart` |
| `lib/features/pricing/product_taxes/data/repositories/product_taxes_repository_impl.dart` | `../database/product_taxes_local_data_source.dart` | `../datasources/product_taxes_local_data_source.dart` |
| `lib/features/pricing/sale_taxes/data/repositories/sale_tax_repository_impl.dart` | `../database/sale_tax_local_data_source.dart` | `../datasources/sale_tax_local_data_source.dart` |
| `lib/features/pricing/taxes/data/repositories/taxes_local_data_source_impl.dart` | `../../data/database/taxes_local_data_source.dart` | `../datasources/taxes_local_data_source.dart` |
| `lib/features/purchases/purchase_orders/data/datasources/purchase_item_local_repository.dart` | `../../domain/entities/purchase_order.dart` | `../../domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/data/mappers/purchase_order_mapper.dart` | `../../domain/entities/purchase_order.dart` | `../../domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/data/mappers/purchase_order_mapper.dart` | `../../domain/enums/purchase_order.dart` | `../../domain/entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/data/repositories/purchase_orders_repository_impl.dart` | `../../domain/entities/purchase_order.dart` | `../../domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/data/repositories/purchase_orders_repository_impl.dart` | `../../domain/enums/purchase_order.dart` | `../../domain/entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/data/repositories/purchase_orders_repository_impl.dart` | `../database/purchase_orders_local_datasource.dart` | `../datasources/purchase_orders_local_datasource.dart` |
| `lib/features/purchases/purchase_orders/domain/entities/purchase_order.dart` | `../entities/purchase_order.dart` | `purchase_item.dart` |
| `lib/features/purchases/purchase_orders/domain/repositories/purchase_orders_repository.dart` | `../entities/purchase_order.dart` | `../entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/domain/repositories/purchase_orders_repository.dart` | `../enums/purchase_order.dart` | `../entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/domain/usecases/purchase_order_crud_usecases.dart` | `../enums/purchase_order.dart` | `../entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/domain/usecases/purchase_order_items_usecases.dart` | `../entities/purchase_order.dart` | `../entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/domain/usecases/purchase_order_query_usecases.dart` | `../enums/purchase_order.dart` | `../entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/presentation/bloc/purchase_order_bloc.dart` | `../../domain/entities/purchase_order.dart` | `../../domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/presentation/bloc/purchase_order_bloc.dart` | `../../domain/enums/purchase_order.dart` | `../../domain/entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/presentation/bloc/purchase_order_event.dart` | `../../domain/entities/purchase_order.dart` | `../../domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/presentation/bloc/purchase_order_event.dart` | `../../domain/enums/purchase_order.dart` | `../../domain/entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/presentation/bloc/purchase_order_state.dart` | `../../domain/entities/purchase_order.dart` | `../../domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/presentation/bloc/purchase_order_state.dart` | `../../domain/enums/purchase_order.dart` | `../../domain/entities/purchase_order.dart` |
| `lib/features/purchases/purchase_orders/presentation/pages/purchase_orders_pages.dart` | `../../domain/entities/purchase_order.dart` | `../../domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_orders/presentation/pages/purchase_orders_pages.dart` | `../../domain/enums/purchase_order.dart` | `../../domain/entities/purchase_order.dart` |
| `lib/features/purchases/purchase_payments/data/datasources/purchase_payments_local_data_source.dart` | `../models/purchase_payment_model.dart.dart` | `../models/purchase_payment_model.dart` |
| `lib/features/purchases/purchase_payments/data/datasources/purchase_payment_local_datasource_impl.dart` | `../models/purchase_payment_model.dart.dart` | `../models/purchase_payment_model.dart` |
| `lib/features/purchases/purchase_payments/data/mappers/purchase_payment_mapper.dart` | `../models/purchase_payment_model.dart.dart` | `../models/purchase_payment_model.dart` |
| `lib/features/purchases/purchase_payments/data/repositories/purchase_payment_repository_impl.dart` | `../database/purchase_payments_local_data_source.dart` | `../datasources/purchase_payments_local_data_source.dart` |
| `lib/features/purchases/purchase_payments/data/repositories/purchase_payment_repository_impl.dart` | `../models/purchase_payment_model.dart.dart` | `../models/purchase_payment_model.dart` |
| `lib/features/purchases/purchase_payments/presentation/pages/purchase_payment_page.dart` | `../../presentation/bloc/purchase_payment_bloc.dart` | `../bloc/purchase_payment_bloc.dart` |
| `lib/features/purchases/purchase_payments/presentation/pages/purchase_payment_page.dart` | `../../presentation/bloc/purchase_payment_event.dart` | `../bloc/purchase_payment_event.dart` |
| `lib/features/purchases/purchase_receipts/data/repositories/purchase_receipts_repository_impl.dart` | `../database/purchase_receipts_local_datasource.dart` | `../datasources/purchase_receipts_local_datasource.dart` |
| `lib/features/purchases/purchase_receipts/presentation/pages/purchase_receipts_pages.dart` | `../../../purchase_orders/domain/entities/purchase_order.dart` | `../../../purchase_orders/domain/entities/purchase_item.dart` |
| `lib/features/purchases/purchase_receipts/presentation/pages/purchase_receipts_pages.dart` | `../../../purchase_orders/domain/enums/purchase_order.dart` | `../../../purchase_orders/domain/entities/purchase_order.dart` |
| `lib/features/purchases/supplier_products/data/repositories/supplier_products_repository_impl.dart` | `../database/supplier_products_local_datasource.dart` | `../datasources/supplier_products_local_datasource.dart` |
| `lib/features/purchases/supplier_products/domain/usecases/supplier_product_crud_usecases.dart` | `../../domain/entities/supplier_product.dart` | `../entities/supplier_product.dart` |
| `lib/features/purchases/supplier_products/domain/usecases/supplier_product_crud_usecases.dart` | `../../domain/repositories/supplier_products_repository.dart` | `../repositories/supplier_products_repository.dart` |
| `lib/features/purchases/supplier_products/domain/usecases/supplier_product_history_usecases.dart` | `../../domain/repositories/supplier_products_repository.dart` | `../repositories/supplier_products_repository.dart` |
| `lib/features/purchases/supplier_products/domain/usecases/supplier_product_query_usecases.dart` | `../../domain/entities/supplier_product.dart` | `../entities/supplier_product.dart` |
| `lib/features/purchases/supplier_products/domain/usecases/supplier_product_query_usecases.dart` | `../../domain/repositories/supplier_products_repository.dart` | `../repositories/supplier_products_repository.dart` |
| `lib/features/purchases/supplier_products/presentation/bloc/supplier_products_bloc.dart` | `../../domain/usecases/supplier_product_history_usecases.dart.dart` | `../../domain/usecases/supplier_product_history_usecases.dart` |
| `lib/features/system/audit_logs/data/repositories/audit_logs_repository_impl.dart` | `../database/audit_logs_local_datasource.dart` | `../datasources/audit_logs_local_datasource.dart` |
| `lib/features/system/device_registrations/data/repositories/device_registrations_repository_impl.dart` | `../database/device_registrations_local_datasource.dart` | `../datasources/device_registrations_local_datasource.dart` |
| `lib/features/system/number_sequences/data/repositories/number_sequences_repository_impl.dart` | `../database/number_sequences_local_datasource.dart` | `../datasources/number_sequences_local_datasource.dart` |
| `lib/features/system/synchronization/data/datasources/audit_logs_local_datasource.dart` | `package:grocery_pos/features/system/audit_logs/data/database/audit_logs_local_datasource.dart` | `package:grocery_pos/features/system/audit_logs/data/datasources/audit_logs_local_datasource.dart` |
| `lib/features/system/synchronization/data/datasources/device_registrations_local_datasource.dart` | `package:grocery_pos/features/system/device_registrations/data/database/device_registrations_local_datasource.dart` | `package:grocery_pos/features/system/device_registrations/data/datasources/device_registrations_local_datasource.dart` |
| `lib/features/system/synchronization/data/datasources/number_sequences_local_datasource.dart` | `package:grocery_pos/features/system/number_sequences/data/database/number_sequences_local_datasource.dart` | `package:grocery_pos/features/system/number_sequences/data/datasources/number_sequences_local_datasource.dart` |
| `lib/features/system/synchronization/data/datasources/sync_logs_local_datasource.dart` | `package:grocery_pos/features/system/sync_logs/data/database/sync_logs_local_datasource.dart` | `package:grocery_pos/features/system/sync_logs/data/datasources/sync_logs_local_datasource.dart` |
| `lib/features/system/synchronization/data/datasources/sync_queue_local_datasource.dart` | `package:grocery_pos/features/system/sync_queue/data/database/sync_queue_local_datasource.dart` | `package:grocery_pos/features/system/sync_queue/data/datasources/sync_queue_local_datasource.dart` |
| `lib/features/system/synchronization/data/datasources/sync_queue_local_datasource.dart` | `package:grocery_pos/features/system/sync_queue/data/database/sync_queue_local_datasource_impl.dart` | `package:grocery_pos/features/system/sync_queue/data/datasources/sync_queue_local_datasource_impl.dart` |
| `lib/features/system/sync_logs/data/repositories/sync_logs_repository_impl.dart` | `../database/sync_logs_local_datasource.dart` | `../datasources/sync_logs_local_datasource.dart` |
| `lib/features/system/sync_queue/data/repositories/sync_queue_repository_impl.dart` | `../database/sync_queue_local_datasource_impl.dart` | `../datasources/sync_queue_local_datasource_impl.dart` |
| `lib/features/transactions/customer_transactions/data/repositories/customer_transaction_repository_impl.dart` | `../database/customer_transactions_local_datasource.dart` | `../datasources/customer_transactions_local_datasource.dart` |
| `lib/features/transactions/supplier_transactions/data/repositories/supplier_transaction_repository_impl.dart` | `../database/supplier_transactions_local_datasource.dart` | `../datasources/supplier_transactions_local_datasource.dart` |
| `lib/features/finance/customer_payments/data/datasources/customer_payments/customer_payments_local_data_source_impl.dart` | `customer_payments_local_data_source_impl.dart` | `customer_payments_local_data_source.dart` |
| `lib/features/finance/customer_payments/data/repositories/allocations/customer_payment_allocation_mapper.dart` | `../../database/allocations/customer_payment_allocations_local_data_source.dart` | `../../datasources/allocations/customer_payment_allocations_local_data_source.dart` |
| `lib/features/finance/customer_payments/data/repositories/customer_payments/customer_payment_mapper.dart` | `../../database/customer_payments/customer_payments_local_data_source_impl.dart` | `../../datasources/customer_payments/customer_payments_local_data_source.dart` |
| `test/developer_guard_test.dart` | `package:grocery_pos/features/developer/presentation/developer_cubit.dart` | `package:grocery_pos/features/developer/presentation/bloc/developer_cubit.dart` |
| `test/developer_guard_test.dart` | `package:grocery_pos/features/developer/presentation/developer_dashboard_page.dart` | `package:grocery_pos/features/developer/presentation/pages/developer_dashboard_page.dart` |
| `test/developer_guard_test.dart` | `package:grocery_pos/features/developer/data/local_developer_repository.dart` | `package:grocery_pos/features/developer/data/repositories/local_developer_repository.dart` |
| `test/developer_guard_test.dart` | `package:grocery_pos/features/developer/domain/developer.dart` | `package:grocery_pos/features/developer/domain/repositories/developer.dart` |
| `test/license_test.dart` | `package:grocery_pos/features/developer/data/local_developer_repository.dart` | `package:grocery_pos/features/developer/data/repositories/local_developer_repository.dart` |
| `test/license_test.dart` | `package:grocery_pos/features/developer/domain/developer.dart` | `package:grocery_pos/features/developer/domain/repositories/developer.dart` |
| `test/product_workspace_test.dart` | `package:grocery_pos/features/master_data/products/data/catalog_repository.dart` | `package:grocery_pos/features/master_data/products/data/repositories/catalog_repository.dart` |
| `test/trade_cycle_test.dart` | `package:grocery_pos/features/purchases/purchase_receipts/data/database/purchase_receipts_local_datasource.dart` | `package:grocery_pos/features/purchases/purchase_receipts/data/datasources/purchase_receipts_local_datasource.dart` |
| `tool/verify_sale.dart` | `package:grocery_pos/features/master_data/customers/presentation/customer/editor_models.dart` | `package:grocery_pos/features/master_data/customers/presentation/bloc/editor_models.dart` |
| `tool/verify_sale.dart` | `package:grocery_pos/features/master_data/customers/presentation/customer/customer_editor_bloc.dart` | `package:grocery_pos/features/master_data/customers/presentation/bloc/customer_editor_bloc.dart` |
