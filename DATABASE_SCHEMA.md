# مخطط Drift، الإصدار 13
يتولى AppDatabase الإنشاء والترقية. ينشئ مسار الترقية جدول refund_records عند غيابه قبل الإصدار 12 ويفعّل المفاتيح الخارجية عند فتح الاتصال. لا تستعمل إعادة إنشاء القاعدة لترقية المتجر.
يعتمد الرصيد على ProductStocks. تسجّل عملية إنشاء البيع الفاتورة والبنود والحركات للبيع المكتمل والدفعة ضمن transaction. يتحقق checkJournal من تساوي الطرفين واختلاف الحسابات. ما زالت بعض الأعمدة المالية من نوع REAL. يمثل amount_millimes في refund_records مبلغاً صحيحاً موجباً ويمنع operation_key تكرار طلب الاسترداد نفسه. يرتبط الاسترداد بالمرتجع ويتطلب الدفع النقدي وردية.
تحفظ LocalLicenses الحمولة والتوقيع، ويُربط الجهاز بسجل التنشيط. قاعدة المدير منفصلة وتحفظ مستندات الإصدار في issues. لا تحتوي على مفتاح التوقيع.
## تعريفات الجداول ومراجعها في المصدر

- accounts_table → Accounts
- journal_entries_table → JournalEntries
- journal_entry_lines_table → JournalEntries, Accounts
- expenses_table → ExpenseCategories, PaymentMethods
- expense_categories_table → ExpenseCategories
- payment_methods_table → 
- customer_payments_table → Customers, PaymentMethods
- customer_payment_allocations_table → CustomerPayments, Sales
- product_stocks_table → Stores, Products
- stock_adjustments_table → Stores
- stock_adjustment_items_table → StockAdjustments, Products, ProductUnits
- stock_counts_table → Stores
- stock_count_items_table → StockCounts, Products, ProductUnits
- stock_movements_table → Stores, Products, ProductUnits
- stock_transfers_table → Stores, Stores
- stock_transfer_items_table → StockTransfers, Products, ProductUnits
- stores_table → 
- activated_devices_table → LocalLicenses
- local_licenses_table → 
- brands_table → 
- categories_table → Categories
- customers_table → 
- suppliers_table → 
- products_table → Categories, Brands
- product_barcodes_table → Products, ProductUnits
- product_images_table → Products
- product_units_table → Products
- cashier_shifts_table → CashRegisters, PosTerminals
- cash_movements_table → CashierShifts, CashRegisters
- cash_registers_table → PosTerminals, Stores
- pos_held_sales_table → PosTerminals, CashRegisters, CashierShifts, Customers
- pos_held_sale_items_table → PosHeldSales, Products, ProductUnits
- pos_settings_table → PosTerminals, Stores
- pos_terminals_table → Stores
- coupons_table → DiscountRules
- coupon_usages_table → Coupons, Sales, Customers
- discount_rules_table → Products
- price_lists_table → Customers
- price_list_items_table → PriceLists, Products, ProductUnits
- product_taxes_table → Products, Taxes
- sale_taxes_table → Sales, Taxes, Products
- taxes_table → 
- purchase_items_table → PurchaseOrders, Products, ProductUnits
- purchase_orders_table → Suppliers
- purchase_payments_table → PurchaseOrders
- purchase_receipts_table → PurchaseOrders
- purchase_receipt_items_table → PurchaseReceipts, PurchaseItems
- supplier_products_table → Suppliers, Products, ProductUnits
- refund_records_table → Returns, CashierShifts
- returns_table → Sales, Customers
- return_items_table → Returns, SaleItems, Products, ProductUnits
- sales_table → Customers, Stores
- sale_items_table → Sales, Products, ProductUnits
- sale_payments_table → Sales
- audit_logs_table → 
- device_registrations_table → 
- number_sequences_table → 
- sync_logs_table → SyncQueue
- sync_queue_table → 
- reference_test_children_table → 
- reference_test_parents_table → ReferenceTestParents
- customer_transactions_table → Customers, JournalEntries, CustomerTransactions
- supplier_transactions_table → Suppliers, JournalEntries, SupplierTransactions

يضيف الإصدار 13 فهارس ومشغلات SQLite لخمس علاقات. يمنع كتابة مرتجع بلا بيع، وبند بيع بلا فاتورة، وبند مرتجع بلا مرتجع أو بند بيع، واسترداد بلا مرتجع. يحافظ على حذف البنود التابعة عند حذف الأصل وفق تعريف الجداول ويمنع حذف الأصل عند وجود مرجع مقيّد. يمنع حذف القيود المرحلة والمعكوسة. لا تصحح الترقية صفوفاً يتيمة سابقة. قائمة المراجع أعلاه مستخرجة من تعريفات Dart ولا تضمن أن كل علاقة مفروضة فعلاً في SQLite.

## معاملات التجارة
تُنفذ القيود والحركات وأرصدة الأطراف في معاملة Drift واحدة لكل عملية. ينشئ journalEntriesDao.postTrade الحساب المطلوب عند أول استعمال برمز ثابت. إذا كان الرمز موجوداً يشترط مطابقته لنوع الحساب وطبيعته وصلاحيته للترحيل. راجع رموز الحسابات المحلية قبل العمل.
- المدفوعات تستخدم POS-CASH للنقد وPOS-CARD للبطاقات وPOS-BANK للتحويلات والشيكات وPOS-CLEAR للوسائل الأخرى.
- إتمام البيع يحمّل حساب التحصيل وذمم العملاء POS-AR، ويقيد الإيراد POS-SALES والضريبة POS-TAX. تسجّل تكلفة المخزون المنصرف مدينة في POS-COGS ودائنة في POS-STOCK. تظل القيود الصريحة الممررة من مسار مخصص منفصلة عن التوليد التلقائي.
- تُسجّل الدفعة اللاحقة مقابل ذمة العميل. يخصم المرتجع من الدين أولاً، ثم يثبت الباقي في POS-REFUND لحين الصرف. يُعكس أثر التكلفة عند إعادة الكمية للمخزون بتكلفة حركة البيع الأصلية. لا تُدرج أصناف الفحص في الرصيد المتاح.
- عند استلام الشراء يُحمّل POS-STOCK مقابل POS-AP، وعند الدفع يُخصم من POS-AP مقابل حساب الدفع. يُوزع إجمالي أمر الشراء شاملاً الشحن والتكاليف والضريبة والخصم حسب قيمة البنود، ثم الكميات المقبولة تراكمياً. لم تُفصل ضريبة مشتريات قابلة للاسترداد في حساب مستقل.
- المبالغ في قيود اليومية وحركات الأطراف بالمليم. تُوزّع كسور المليم تراكمياً لتطابق المجموع. تُجمع حركات إغلاق الوردية بالمليم وتُرفض المبالغ ذات الدقة الزائدة. لا يُسمح بإلغاء حركة على وردية مغلقة.
