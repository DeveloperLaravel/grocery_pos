// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../core/database/app_database.dart' as _i50;
import '../../core/database/daos/accounting/accounts_dao.dart' as _i437;
import '../../core/database/daos/accounting/journal_entries_dao.dart' as _i162;
import '../../core/database/daos/accounting/journal_entry_lines_dao.dart'
    as _i844;
import '../../core/database/daos/database_maintenance_dao.dart' as _i664;
import '../../core/database/daos/finance/customer_payments/customer_payment_allocations_dao.dart'
    as _i603;
import '../../core/database/daos/finance/customer_payments/customer_payments_dao.dart'
    as _i407;
import '../../core/database/daos/finance/expense_categories_dao.dart' as _i231;
import '../../core/database/daos/finance/expenses_dao.dart' as _i788;
import '../../core/database/daos/finance/payment_methods_dao.dart' as _i330;
import '../../core/database/daos/home_dao.dart' as _i226;
import '../../core/database/daos/inventory/product_stocks_dao.dart' as _i561;
import '../../core/database/daos/inventory/stock_adjustments_dao.dart' as _i188;
import '../../core/database/daos/inventory/stock_counts_dao.dart' as _i24;
import '../../core/database/daos/inventory/stock_movements_dao.dart' as _i74;
import '../../core/database/daos/inventory/stock_transfers_dao.dart' as _i85;
import '../../core/database/daos/inventory/stores_dao.dart' as _i880;
import '../../core/database/daos/licensing/activated_devices_dao.dart' as _i140;
import '../../core/database/daos/licensing/local_licenses_dao.dart' as _i79;
import '../../core/database/daos/master_data/parties/customers_dao.dart'
    as _i810;
import '../../core/database/daos/master_data/parties/suppliers_dao.dart'
    as _i70;
import '../../core/database/daos/master_data/products/brands_dao.dart' as _i583;
import '../../core/database/daos/master_data/products/categories_dao.dart'
    as _i50;
import '../../core/database/daos/master_data/products/product_barcodes_dao.dart'
    as _i731;
import '../../core/database/daos/master_data/products/product_images_dao.dart'
    as _i897;
import '../../core/database/daos/master_data/products/product_units_dao.dart'
    as _i911;
import '../../core/database/daos/master_data/products/products_dao.dart'
    as _i87;
import '../../core/database/daos/pos/cash_movements_dao.dart' as _i713;
import '../../core/database/daos/pos/cash_registers_dao.dart' as _i285;
import '../../core/database/daos/pos/cashier_shifts_dao.dart' as _i62;
import '../../core/database/daos/pos/pos_held_sale_items_dao.dart' as _i533;
import '../../core/database/daos/pos/pos_held_sales_dao.dart' as _i451;
import '../../core/database/daos/pos/pos_settings_dao.dart' as _i64;
import '../../core/database/daos/pos/pos_terminals_dao.dart' as _i53;
import '../../core/database/daos/pricing/coupon_usages_dao.dart' as _i479;
import '../../core/database/daos/pricing/coupons_dao.dart' as _i123;
import '../../core/database/daos/pricing/discount_rules_dao.dart' as _i923;
import '../../core/database/daos/pricing/price_list_items_dao.dart' as _i299;
import '../../core/database/daos/pricing/price_lists_dao.dart' as _i397;
import '../../core/database/daos/pricing/product_taxes_dao.dart' as _i584;
import '../../core/database/daos/pricing/sale_taxes_dao.dart' as _i187;
import '../../core/database/daos/pricing/taxes_dao.dart' as _i998;
import '../../core/database/daos/purchases/purchase_items_dao.dart' as _i647;
import '../../core/database/daos/purchases/purchase_orders_dao.dart' as _i174;
import '../../core/database/daos/purchases/purchase_payments_dao.dart' as _i329;
import '../../core/database/daos/purchases/purchase_receipt_items_dao.dart'
    as _i816;
import '../../core/database/daos/purchases/purchase_receipts_dao.dart' as _i961;
import '../../core/database/daos/purchases/purchase_transactions_dao.dart'
    as _i680;
import '../../core/database/daos/purchases/supplier_products_dao.dart' as _i282;
import '../../core/database/daos/reports_dao.dart' as _i984;
import '../../core/database/daos/returns/return_items_dao.dart' as _i329;
import '../../core/database/daos/returns/returns_dao.dart' as _i761;
import '../../core/database/daos/sales/sale_items_dao.dart' as _i702;
import '../../core/database/daos/sales/sale_payments_dao.dart' as _i650;
import '../../core/database/daos/sales/sales_dao.dart' as _i1054;
import '../../core/database/daos/system/audit_logs_dao.dart' as _i259;
import '../../core/database/daos/system/device_registrations_dao.dart' as _i515;
import '../../core/database/daos/system/number_sequences_dao.dart' as _i188;
import '../../core/database/daos/system/sync_logs_dao.dart' as _i722;
import '../../core/database/daos/system/sync_queue_dao.dart' as _i997;
import '../../core/database/daos/transactions/customer_transactions_dao.dart'
    as _i92;
import '../../core/database/daos/transactions/supplier_transactions_dao.dart'
    as _i775;
import '../../core/licensing/clock/trusted_clock_service.dart' as _i958;
import '../../core/licensing/crypto/license_signature_verifier.dart' as _i453;
import '../../core/licensing/device/device_fingerprint_service.dart' as _i410;
import '../../core/licensing/license_guard.dart' as _i544;
import '../../core/licensing/storage/license_secure_storage.dart' as _i520;
import '../../core/licensing/validator/license_validator.dart' as _i1006;
import '../../core/printer/pdf_receipt_service.dart' as _i291;
import '../../core/printer/printer_service.dart' as _i1036;
import '../../core/services/audit_service.dart' as _i902;
import '../../core/services/image_storage_service.dart' as _i703;
import '../../core/services/image_storage_service_impl.dart' as _i731;
import '../../core/services/number_sequence_service.dart' as _i215;
import '../../core/settings/app_settings_controller.dart' as _i315;
import '../../core/staff/access.dart' as _i204;
import '../../core/staff/staff_gate.dart' as _i37;
import '../../core/staff/staff_store.dart' as _i499;
import '../../features/accounting/data/datasources/account_local_datasource.dart'
    as _i520;
import '../../features/accounting/data/datasources/account_local_datasource_impl.dart'
    as _i810;
import '../../features/accounting/data/datasources/journal_entry_line_local_datasource.dart'
    as _i449;
import '../../features/accounting/data/datasources/journal_entry_line_local_datasource_impl.dart'
    as _i237;
import '../../features/accounting/data/datasources/journal_entry_local_datasource.dart'
    as _i412;
import '../../features/accounting/data/datasources/journal_entry_local_datasource_impl.dart'
    as _i989;
import '../../features/accounting/data/repositories/account_repository_impl.dart'
    as _i842;
import '../../features/accounting/data/repositories/journal_entry_line_repository_impl.dart'
    as _i48;
import '../../features/accounting/data/repositories/journal_entry_repository_impl.dart'
    as _i639;
import '../../features/accounting/domain/repositories/account_repository.dart'
    as _i713;
import '../../features/accounting/domain/repositories/journal_entry_line_repository.dart'
    as _i131;
import '../../features/accounting/domain/repositories/journal_entry_repository.dart'
    as _i776;
import '../../features/accounting/domain/usecases/accounts/account_crud_usecases.dart'
    as _i63;
import '../../features/accounting/domain/usecases/accounts/account_query_usecases.dart'
    as _i880;
import '../../features/accounting/domain/usecases/journal_entries/journal_entry_crud_usecases.dart'
    as _i398;
import '../../features/accounting/domain/usecases/journal_entries/journal_entry_query_usecases.dart'
    as _i605;
import '../../features/accounting/domain/usecases/journal_entry_lines/journal_entry_line_usecases.dart'
    as _i850;
import '../../features/accounting/presentation/bloc/accounts_bloc.dart'
    as _i437;
import '../../features/accounting/presentation/bloc/journal_entries_bloc.dart'
    as _i255;
import '../../features/accounting/presentation/bloc/journal_entry_lines_bloc.dart'
    as _i756;
import '../../features/activity_logs/data/datasources/activity_logs_source.dart'
    as _i59;
import '../../features/activity_logs/data/repositories/activity_logs_repository_impl.dart'
    as _i131;
import '../../features/activity_logs/domain/repositories/activity_logs_repository.dart'
    as _i243;
import '../../features/activity_logs/domain/usecases/manage_activity_logs.dart'
    as _i472;
import '../../features/activity_logs/presentation/bloc/activity_logs_bloc.dart'
    as _i505;
import '../../features/auth/data/datasources/auth_local_datasource.dart'
    as _i992;
import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/change_password.dart' as _i514;
import '../../features/auth/domain/usecases/create_manager.dart' as _i892;
import '../../features/auth/domain/usecases/get_auth_status.dart' as _i103;
import '../../features/auth/domain/usecases/login.dart' as _i428;
import '../../features/auth/domain/usecases/logout.dart' as _i597;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/backup/data/datasources/backup_database_source.dart'
    as _i461;
import '../../features/backup/data/datasources/google_auth_datasource.dart'
    as _i85;
import '../../features/backup/data/datasources/google_drive_datasource.dart'
    as _i958;
import '../../features/backup/data/datasources/local_backup_datasource.dart'
    as _i44;
import '../../features/backup/data/repositories/backup_repository_impl.dart'
    as _i143;
import '../../features/backup/domain/repositories/backup_repository.dart'
    as _i979;
import '../../features/backup/domain/usecases/backup_usecases.dart' as _i105;
import '../../features/backup/presentation/bloc/backup_bloc.dart' as _i894;
import '../../features/backup/presentation/bloc/restore_session.dart' as _i226;
import '../../features/developer/data/datasources/developer_source.dart'
    as _i13;
import '../../features/developer/data/repositories/local_developer_repository.dart'
    as _i672;
import '../../features/developer/domain/repositories/developer.dart' as _i990;
import '../../features/developer/domain/repositories/developer_repository.dart'
    as _i41;
import '../../features/developer/domain/usecases/activate_developer.dart'
    as _i842;
import '../../features/developer/domain/usecases/developer_guard.dart' as _i58;
import '../../features/developer/domain/usecases/load_developer_panel.dart'
    as _i527;
import '../../features/developer/presentation/bloc/developer_activation_bloc.dart'
    as _i530;
import '../../features/developer/presentation/bloc/developer_bloc.dart'
    as _i823;
import '../../features/finance/customer_payments/data/datasources/allocations/customer_payment_allocations_local_data_source.dart'
    as _i109;
import '../../features/finance/customer_payments/data/datasources/allocations/customer_payment_allocations_local_data_source_impl.dart'
    as _i1003;
import '../../features/finance/customer_payments/data/datasources/customer_payments/customer_payments_local_data_source.dart'
    as _i370;
import '../../features/finance/customer_payments/data/datasources/customer_payments/customer_payments_local_data_source_impl.dart'
    as _i644;
import '../../features/finance/customer_payments/data/repositories/allocations/customer_payment_allocation_mapper.dart'
    as _i379;
import '../../features/finance/customer_payments/data/repositories/customer_payments/customer_payment_mapper.dart'
    as _i181;
import '../../features/finance/customer_payments/domain/repositories/customer_payment_allocation_repository.dart'
    as _i420;
import '../../features/finance/customer_payments/domain/repositories/customer_payment_repository.dart'
    as _i686;
import '../../features/finance/customer_payments/domain/usecases/allocations/allocate_customer_payment.dart'
    as _i474;
import '../../features/finance/customer_payments/domain/usecases/allocations/delete_customer_payment_allocation.dart'
    as _i119;
import '../../features/finance/customer_payments/domain/usecases/allocations/get_allocations_by_payment.dart'
    as _i710;
import '../../features/finance/customer_payments/domain/usecases/allocations/get_allocations_by_sale.dart'
    as _i637;
import '../../features/finance/customer_payments/domain/usecases/allocations/watch_allocations_by_payment.dart'
    as _i116;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/get_all_customer_payments.dart'
    as _i35;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/get_customer_payment_allocated_amount.dart'
    as _i750;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/get_customer_payment_by_id.dart'
    as _i221;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/get_customer_payment_unallocated_amount.dart'
    as _i702;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/get_customer_payments_by_customer.dart'
    as _i562;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/get_customer_total_payments.dart'
    as _i637;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/insert_customer_payment.dart'
    as _i3;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/void_customer_payment.dart'
    as _i577;
import '../../features/finance/customer_payments/domain/usecases/customer_payments/watch_customer_payments.dart'
    as _i490;
import '../../features/finance/customer_payments/presentation/bloc/customer_payment_allocations_bloc.dart'
    as _i636;
import '../../features/finance/customer_payments/presentation/bloc/customer_payments_bloc.dart'
    as _i822;
import '../../features/finance/expense_categories/data/datasources/expense_category_local_data_source.dart'
    as _i410;
import '../../features/finance/expense_categories/data/datasources/expense_category_local_data_source_impl.dart'
    as _i145;
import '../../features/finance/expense_categories/data/repositories/expense_category_repository_impl.dart'
    as _i906;
import '../../features/finance/expense_categories/domain/repositories/expense_category_repository.dart'
    as _i718;
import '../../features/finance/expense_categories/domain/usecases/expense_category_usecases.dart'
    as _i302;
import '../../features/finance/expense_categories/presentation/bloc/expense_categories_bloc.dart'
    as _i430;
import '../../features/finance/expenses/data/datasources/expenses_local_data_source.dart'
    as _i1070;
import '../../features/finance/expenses/data/datasources/expenses_local_data_source_impl.dart'
    as _i1054;
import '../../features/finance/expenses/data/repositories/expense_repository_impl.dart'
    as _i703;
import '../../features/finance/expenses/domain/repositories/expense_repository.dart'
    as _i322;
import '../../features/finance/expenses/domain/usecases/cancel_expense.dart'
    as _i962;
import '../../features/finance/expenses/domain/usecases/count_expenses.dart'
    as _i811;
import '../../features/finance/expenses/domain/usecases/count_expenses_by_status.dart'
    as _i361;
import '../../features/finance/expenses/domain/usecases/create_expense.dart'
    as _i38;
import '../../features/finance/expenses/domain/usecases/get_all_expenses.dart'
    as _i1051;
import '../../features/finance/expenses/domain/usecases/get_expense_by_id.dart'
    as _i838;
import '../../features/finance/expenses/domain/usecases/get_expenses_by_category.dart'
    as _i796;
import '../../features/finance/expenses/domain/usecases/get_expenses_by_date_range.dart'
    as _i449;
import '../../features/finance/expenses/domain/usecases/get_expenses_by_payment_method.dart'
    as _i611;
import '../../features/finance/expenses/domain/usecases/get_expenses_by_status.dart'
    as _i242;
import '../../features/finance/expenses/domain/usecases/get_total_by_category.dart'
    as _i958;
import '../../features/finance/expenses/domain/usecases/get_total_by_payment_method.dart'
    as _i1063;
import '../../features/finance/expenses/domain/usecases/get_total_expenses.dart'
    as _i526;
import '../../features/finance/expenses/domain/usecases/get_total_expenses_by_date_range.dart'
    as _i204;
import '../../features/finance/expenses/domain/usecases/search_expenses.dart'
    as _i922;
import '../../features/finance/expenses/domain/usecases/update_expense.dart'
    as _i163;
import '../../features/finance/expenses/domain/usecases/watch_all_expenses.dart'
    as _i642;
import '../../features/finance/expenses/domain/usecases/watch_expenses_by_category.dart'
    as _i481;
import '../../features/finance/expenses/domain/usecases/watch_expenses_by_date_range.dart'
    as _i85;
import '../../features/finance/expenses/presentation/bloc/expenses_bloc.dart'
    as _i937;
import '../../features/finance/payment_methods/data/datasources/payment_methods_local_data_source.dart'
    as _i355;
import '../../features/finance/payment_methods/data/datasources/payment_methods_local_data_source_impl.dart'
    as _i866;
import '../../features/finance/payment_methods/data/repositories/payment_method_repository_impl.dart'
    as _i673;
import '../../features/finance/payment_methods/domain/repositories/payment_method_repository.dart'
    as _i122;
import '../../features/finance/payment_methods/domain/usecases/payment_methods_usecases.dart'
    as _i167;
import '../../features/finance/payment_methods/domain/usecases/watch_payment_methods.dart'
    as _i923;
import '../../features/finance/payment_methods/presentation/bloc/payment_methods_bloc.dart'
    as _i823;
import '../../features/home/data/datasources/home_local_data_source.dart'
    as _i299;
import '../../features/home/data/datasources/home_local_data_source_impl.dart'
    as _i790;
import '../../features/home/data/repositories/catalog_home_changes.dart'
    as _i1025;
import '../../features/home/data/repositories/drift_sales_history.dart'
    as _i824;
import '../../features/home/data/repositories/home_repository_impl.dart'
    as _i76;
import '../../features/home/domain/repositories/home_changes.dart' as _i16;
import '../../features/home/domain/repositories/home_repository.dart' as _i0;
import '../../features/home/domain/repositories/sales_history.dart' as _i829;
import '../../features/home/domain/usecases/get_home_dashboard_usecase.dart'
    as _i871;
import '../../features/home/domain/usecases/get_sales_history.dart' as _i820;
import '../../features/home/presentation/bloc/history_cubit.dart' as _i446;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;
import '../../features/inventory/product_stocks/data/datasources/product_stocks_local_data_source.dart'
    as _i919;
import '../../features/inventory/product_stocks/data/datasources/product_stocks_local_data_source_impl.dart'
    as _i929;
import '../../features/inventory/product_stocks/data/repositories/product_stocks_repository_impl.dart'
    as _i690;
import '../../features/inventory/product_stocks/domain/repositories/product_stocks_repository_impl.dart'
    as _i394;
import '../../features/inventory/product_stocks/domain/usecases/product_stock_crud_usecases.dart'
    as _i910;
import '../../features/inventory/product_stocks/domain/usecases/product_stock_query_usecases.dart'
    as _i243;
import '../../features/inventory/product_stocks/domain/usecases/product_stock_statistics_usecases.dart'
    as _i594;
import '../../features/inventory/product_stocks/presentation/bloc/product_stocks_bloc.dart'
    as _i192;
import '../../features/inventory/stock_adjustments/data/datasources/stock_adjustments_local_datasource.dart'
    as _i448;
import '../../features/inventory/stock_adjustments/data/datasources/stock_adjustments_local_datasource_impl.dart'
    as _i808;
import '../../features/inventory/stock_adjustments/data/repositories/stock_adjustments_repository_impl.dart'
    as _i138;
import '../../features/inventory/stock_adjustments/domain/repositories/stock_adjustments_repository.dart'
    as _i804;
import '../../features/inventory/stock_adjustments/domain/usecases/stock_adjustment_crud_usecases.dart'
    as _i711;
import '../../features/inventory/stock_adjustments/domain/usecases/stock_adjustment_items_usecases.dart'
    as _i161;
import '../../features/inventory/stock_adjustments/domain/usecases/stock_adjustment_query_usecases.dart'
    as _i311;
import '../../features/inventory/stock_adjustments/domain/usecases/stock_adjustment_workflow_usecases.dart'
    as _i869;
import '../../features/inventory/stock_adjustments/presentation/bloc/stock_adjustments_bloc.dart'
    as _i533;
import '../../features/inventory/stock_counts/data/datasources/stock_counts_local_data_source.dart'
    as _i872;
import '../../features/inventory/stock_counts/data/datasources/stock_counts_local_data_source_impl.dart'
    as _i76;
import '../../features/inventory/stock_counts/data/repositories/stock_count_repository_impl.dart'
    as _i298;
import '../../features/inventory/stock_counts/domain/repositories/stock_counts_repository.dart'
    as _i383;
import '../../features/inventory/stock_counts/domain/usecases/stock_count_crud_usecases.dart'
    as _i970;
import '../../features/inventory/stock_counts/domain/usecases/stock_count_item_usecases.dart'
    as _i549;
import '../../features/inventory/stock_counts/domain/usecases/stock_count_query_usecases.dart'
    as _i82;
import '../../features/inventory/stock_counts/domain/usecases/stock_count_statistics_usecases.dart'
    as _i207;
import '../../features/inventory/stock_counts/domain/usecases/stock_count_workflow_usecases.dart'
    as _i767;
import '../../features/inventory/stock_counts/presentation/bloc/stock_counts_bloc.dart'
    as _i1024;
import '../../features/inventory/stock_movements/data/datasources/stock_movements_local_datasource.dart'
    as _i69;
import '../../features/inventory/stock_movements/data/datasources/stock_movements_local_datasource_impl.dart'
    as _i591;
import '../../features/inventory/stock_movements/data/repositories/stock_movements_repository_impl.dart'
    as _i1046;
import '../../features/inventory/stock_movements/domain/repositories/stock_movements_repository.dart'
    as _i866;
import '../../features/inventory/stock_movements/domain/usecases/stock_movement_crud_usecases.dart'
    as _i78;
import '../../features/inventory/stock_movements/domain/usecases/stock_movement_query_usecases.dart'
    as _i707;
import '../../features/inventory/stock_movements/domain/usecases/stock_movement_statistics_usecases.dart'
    as _i445;
import '../../features/inventory/stock_movements/presentation/bloc/stock_movements_bloc.dart'
    as _i179;
import '../../features/inventory/stock_transfers/data/datasources/stock_transfers_local_data_source.dart'
    as _i971;
import '../../features/inventory/stock_transfers/data/datasources/stock_transfers_local_data_source_impl.dart'
    as _i415;
import '../../features/inventory/stock_transfers/data/repositories/stock_transfer_repository_impl.dart'
    as _i246;
import '../../features/inventory/stock_transfers/domain/repositories/stock_transfer_repository.dart'
    as _i68;
import '../../features/inventory/stock_transfers/domain/usecases/stock_transfer_crud_usecases.dart'
    as _i401;
import '../../features/inventory/stock_transfers/domain/usecases/stock_transfer_query_usecases.dart'
    as _i552;
import '../../features/inventory/stock_transfers/domain/usecases/stock_transfer_statistics_usecases.dart'
    as _i1009;
import '../../features/inventory/stock_transfers/domain/usecases/stock_transfer_workflow_usecases.dart'
    as _i193;
import '../../features/inventory/stock_transfers/presentation/bloc/stock_transfers_bloc.dart'
    as _i4;
import '../../features/inventory/stores/data/datasources/stores_local_data_source_impl.dart'
    as _i441;
import '../../features/inventory/stores/data/datasources/stores_local_datasource.dart'
    as _i470;
import '../../features/inventory/stores/data/repositories/stores_repository_impl.dart'
    as _i211;
import '../../features/inventory/stores/domain/repositories/stores_repository.dart'
    as _i897;
import '../../features/inventory/stores/domain/usecases/store_crud_usecases.dart'
    as _i149;
import '../../features/inventory/stores/domain/usecases/store_query_usecases.dart'
    as _i88;
import '../../features/inventory/stores/domain/usecases/store_statistics_usecases.dart'
    as _i499;
import '../../features/inventory/stores/domain/usecases/watch_stores.dart'
    as _i593;
import '../../features/inventory/stores/presentation/bloc/stores_bloc.dart'
    as _i12;
import '../../features/licensing/data/datasources/local/license_local_datasource.dart'
    as _i454;
import '../../features/licensing/data/datasources/local/license_local_datasource_impl.dart'
    as _i566;
import '../../features/licensing/data/datasources/remote/license_remote_datasource.dart'
    as _i617;
import '../../features/licensing/data/datasources/remote/license_remote_datasource_impl.dart'
    as _i520;
import '../../features/licensing/data/repositories/license_repository_impl.dart'
    as _i370;
import '../../features/licensing/domain/repositories/license_repository.dart'
    as _i466;
import '../../features/licensing/domain/usecases/activate_license.dart'
    as _i610;
import '../../features/licensing/domain/usecases/activate_offline_license.dart'
    as _i286;
import '../../features/licensing/domain/usecases/deactivate_device.dart'
    as _i761;
import '../../features/licensing/domain/usecases/get_current_license.dart'
    as _i835;
import '../../features/licensing/domain/usecases/get_licensed_devices.dart'
    as _i280;
import '../../features/licensing/domain/usecases/import_license.dart' as _i656;
import '../../features/licensing/domain/usecases/renew_license.dart' as _i332;
import '../../features/licensing/domain/usecases/transfer_license.dart' as _i34;
import '../../features/licensing/domain/usecases/validate_license.dart'
    as _i328;
import '../../features/licensing/presentation/bloc/license_bloc.dart' as _i949;
import '../../features/master_data/barcodes/data/datasources/product_barcode_repository.dart'
    as _i899;
import '../../features/master_data/barcodes/data/datasources/product_barcodes_local_data_source_impl.dart'
    as _i7;
import '../../features/master_data/barcodes/data/repositories/product_barcode_repository_impl.dart'
    as _i678;
import '../../features/master_data/barcodes/domain/repositories/product_barcode_repository.dart'
    as _i226;
import '../../features/master_data/barcodes/domain/usecases/delete_product_barcode_usecase.dart'
    as _i517;
import '../../features/master_data/barcodes/domain/usecases/get_barcode_usecase.dart'
    as _i759;
import '../../features/master_data/barcodes/domain/usecases/get_product_barcodes_usecase.dart'
    as _i869;
import '../../features/master_data/barcodes/domain/usecases/insert_product_barcode_usecase.dart'
    as _i155;
import '../../features/master_data/barcodes/domain/usecases/set_default_barcode_usecase.dart'
    as _i476;
import '../../features/master_data/barcodes/domain/usecases/toggle_product_barcode_usecase.dart'
    as _i804;
import '../../features/master_data/barcodes/domain/usecases/update_product_barcode_usecase.dart'
    as _i379;
import '../../features/master_data/barcodes/domain/usecases/watch_product_barcodes_usecase.dart'
    as _i475;
import '../../features/master_data/barcodes/presentation/bloc/product_barcodes_bloc.dart'
    as _i275;
import '../../features/master_data/brands/data/datasources/brand_local_repository.dart'
    as _i971;
import '../../features/master_data/brands/data/datasources/brand_local_repository_impl.dart'
    as _i947;
import '../../features/master_data/brands/data/repositories/brand_repository_impl.dart'
    as _i631;
import '../../features/master_data/brands/domain/repositories/brand_repository.dart'
    as _i266;
import '../../features/master_data/brands/domain/usecases/create_brand.dart'
    as _i432;
import '../../features/master_data/brands/domain/usecases/delete_brand.dart'
    as _i725;
import '../../features/master_data/brands/domain/usecases/get_all_brands.dart'
    as _i167;
import '../../features/master_data/brands/domain/usecases/get_brand_by_id.dart'
    as _i470;
import '../../features/master_data/brands/domain/usecases/update_brand.dart'
    as _i1028;
import '../../features/master_data/brands/domain/usecases/watch_all_brands.dart'
    as _i64;
import '../../features/master_data/brands/presentation/bloc/brand_bloc.dart'
    as _i61;
import '../../features/master_data/categories/data/datasources/categories_local_datasource.dart'
    as _i825;
import '../../features/master_data/categories/data/datasources/categories_local_datasource_impl.dart'
    as _i570;
import '../../features/master_data/categories/data/repositories/category_repository_impl.dart'
    as _i221;
import '../../features/master_data/categories/domain/repositories/category_repository.dart'
    as _i228;
import '../../features/master_data/categories/domain/usecases/create_category.dart'
    as _i744;
import '../../features/master_data/categories/domain/usecases/delete_category.dart'
    as _i235;
import '../../features/master_data/categories/domain/usecases/get_all_categories.dart'
    as _i377;
import '../../features/master_data/categories/domain/usecases/get_category_by_id.dart'
    as _i255;
import '../../features/master_data/categories/domain/usecases/get_child_categories.dart'
    as _i694;
import '../../features/master_data/categories/domain/usecases/get_root_categories.dart'
    as _i463;
import '../../features/master_data/categories/domain/usecases/update_category.dart'
    as _i926;
import '../../features/master_data/categories/domain/usecases/watch_all_categories.dart'
    as _i514;
import '../../features/master_data/categories/presentation/bloc/category_bloc.dart'
    as _i189;
import '../../features/master_data/customers/data/datasources/customer_local_data_source.dart'
    as _i741;
import '../../features/master_data/customers/data/datasources/customer_local_data_source_impl.dart'
    as _i269;
import '../../features/master_data/customers/data/datasources/profile_source.dart'
    as _i155;
import '../../features/master_data/customers/data/repositories/customer_repository_impl.dart'
    as _i866;
import '../../features/master_data/customers/data/repositories/drift_customer_profile.dart'
    as _i611;
import '../../features/master_data/customers/domain/repositories/customer_profile_repository.dart'
    as _i268;
import '../../features/master_data/customers/domain/repositories/customer_repository.dart'
    as _i874;
import '../../features/master_data/customers/domain/usecases/delete_customer_usecase.dart'
    as _i502;
import '../../features/master_data/customers/domain/usecases/get_customer_by_id_usecase.dart'
    as _i50;
import '../../features/master_data/customers/domain/usecases/get_customers_usecase.dart'
    as _i819;
import '../../features/master_data/customers/domain/usecases/insert_customer_usecase.dart'
    as _i925;
import '../../features/master_data/customers/domain/usecases/save_profile.dart'
    as _i231;
import '../../features/master_data/customers/domain/usecases/search_customers_usecase.dart'
    as _i684;
import '../../features/master_data/customers/domain/usecases/toggle_customer_status_usecase.dart'
    as _i503;
import '../../features/master_data/customers/domain/usecases/update_customer_usecase.dart'
    as _i445;
import '../../features/master_data/customers/domain/usecases/watch_customers_usecase.dart'
    as _i996;
import '../../features/master_data/customers/presentation/bloc/customer_bloc.dart'
    as _i80;
import '../../features/master_data/customers/presentation/bloc/customer_editor_bloc.dart'
    as _i619;
import '../../features/master_data/products/data/datasources/catalog_dao.dart'
    as _i512;
import '../../features/master_data/products/data/datasources/catalog_source.dart'
    as _i859;
import '../../features/master_data/products/data/datasources/product_local_data_source.dart'
    as _i224;
import '../../features/master_data/products/data/datasources/product_local_data_source_impl.dart'
    as _i921;
import '../../features/master_data/products/data/repositories/catalog_repository.dart'
    as _i251;
import '../../features/master_data/products/data/repositories/catalog_repository_impl.dart'
    as _i423;
import '../../features/master_data/products/data/repositories/product_repository_impl.dart'
    as _i651;
import '../../features/master_data/products/domain/repositories/catalog_repository.dart'
    as _i742;
import '../../features/master_data/products/domain/repositories/product_repository.dart'
    as _i96;
import '../../features/master_data/products/domain/usecases/barcodes/delete_product_barcode_usecase.dart'
    as _i99;
import '../../features/master_data/products/domain/usecases/barcodes/get_product_by_barcode_usecase.dart'
    as _i143;
import '../../features/master_data/products/domain/usecases/barcodes/set_default_barcode_usecase.dart'
    as _i617;
import '../../features/master_data/products/domain/usecases/brands/delete_brand_usecase.dart'
    as _i630;
import '../../features/master_data/products/domain/usecases/brands/get_all_brands_usecase.dart'
    as _i957;
import '../../features/master_data/products/domain/usecases/brands/insert_brand_usecase.dart'
    as _i121;
import '../../features/master_data/products/domain/usecases/brands/update_brand_usecase.dart'
    as _i281;
import '../../features/master_data/products/domain/usecases/brands/watch_all_brands_usecase.dart'
    as _i149;
import '../../features/master_data/products/domain/usecases/images/delete_product_image.dart'
    as _i668;
import '../../features/master_data/products/domain/usecases/images/set_primary_image.dart'
    as _i862;
import '../../features/master_data/products/domain/usecases/manage_catalog.dart'
    as _i248;
import '../../features/master_data/products/domain/usecases/manage_groups.dart'
    as _i905;
import '../../features/master_data/products/domain/usecases/prepare_entry.dart'
    as _i977;
import '../../features/master_data/products/domain/usecases/product/delete_product.dart'
    as _i878;
import '../../features/master_data/products/domain/usecases/product/get_all_products.dart'
    as _i41;
import '../../features/master_data/products/domain/usecases/product/insert_product.dart'
    as _i222;
import '../../features/master_data/products/domain/usecases/product/product_usecases.dart'
    as _i81;
import '../../features/master_data/products/domain/usecases/product/search_products.dart'
    as _i701;
import '../../features/master_data/products/domain/usecases/product/update_product.dart'
    as _i880;
import '../../features/master_data/products/domain/usecases/product/watch_all_products.dart'
    as _i915;
import '../../features/master_data/products/domain/usecases/product/watch_product_by_id.dart'
    as _i779;
import '../../features/master_data/products/domain/usecases/product/watch_products_by_brand.dart'
    as _i64;
import '../../features/master_data/products/presentation/bloc/entry_cubit.dart'
    as _i801;
import '../../features/master_data/products/presentation/bloc/products_bloc.dart'
    as _i40;
import '../../features/master_data/products/product_images/data/datasources/product_image_local_repository.dart'
    as _i448;
import '../../features/master_data/products/product_images/data/datasources/product_image_local_repository_impl.dart'
    as _i1072;
import '../../features/master_data/products/product_images/data/repositories/product_image_repository_impl.dart'
    as _i418;
import '../../features/master_data/products/product_images/domain/repositories/product_image_repository.dart'
    as _i123;
import '../../features/master_data/products/product_images/domain/usecases/delete_product_image.dart'
    as _i565;
import '../../features/master_data/products/product_images/domain/usecases/get_product_images.dart'
    as _i435;
import '../../features/master_data/products/product_images/domain/usecases/insert_product_image.dart'
    as _i975;
import '../../features/master_data/products/product_images/domain/usecases/set_primary_product_image.dart'
    as _i752;
import '../../features/master_data/products/product_images/domain/usecases/update_product_image.dart'
    as _i756;
import '../../features/master_data/products/product_images/domain/usecases/watch_product_images.dart'
    as _i234;
import '../../features/master_data/products/product_images/presentation/bloc/product_images_bloc.dart'
    as _i835;
import '../../features/master_data/products/product_units/data/datasources/product_unit_local_repository.dart'
    as _i187;
import '../../features/master_data/products/product_units/data/datasources/product_unit_local_repository_impl.dart'
    as _i272;
import '../../features/master_data/products/product_units/data/repositories/product_unit_repository_impl.dart'
    as _i1037;
import '../../features/master_data/products/product_units/domain/repositories/product_unit_repository.dart'
    as _i56;
import '../../features/master_data/products/product_units/domain/usecases/delete_product_unit.dart'
    as _i101;
import '../../features/master_data/products/product_units/domain/usecases/get_product_unit_by_id.dart'
    as _i541;
import '../../features/master_data/products/product_units/domain/usecases/insert_product_unit.dart'
    as _i869;
import '../../features/master_data/products/product_units/domain/usecases/product_units.dart'
    as _i306;
import '../../features/master_data/products/product_units/domain/usecases/set_base_product_unit.dart'
    as _i525;
import '../../features/master_data/products/product_units/domain/usecases/set_default_product_unit.dart'
    as _i704;
import '../../features/master_data/products/product_units/domain/usecases/toggle_product_unit.dart'
    as _i820;
import '../../features/master_data/products/product_units/domain/usecases/update_product_unit.dart'
    as _i444;
import '../../features/master_data/products/product_units/domain/usecases/watch_product_units.dart'
    as _i15;
import '../../features/master_data/products/product_units/presentation/bloc/product_units_bloc.dart'
    as _i861;
import '../../features/master_data/suppliers/data/datasources/supplier_local_datasource_impl.dart'
    as _i236;
import '../../features/master_data/suppliers/data/datasources/suppliers_local_data_source.dart'
    as _i992;
import '../../features/master_data/suppliers/data/mappers/supplier_mapper.dart'
    as _i541;
import '../../features/master_data/suppliers/data/repositories/supplier_repository_impl.dart'
    as _i645;
import '../../features/master_data/suppliers/domain/repositories/supplier_repository.dart'
    as _i543;
import '../../features/master_data/suppliers/domain/usecases/supplier_filter_usecases.dart'
    as _i349;
import '../../features/master_data/suppliers/domain/usecases/supplier_pagination_usecases.dart'
    as _i935;
import '../../features/master_data/suppliers/domain/usecases/supplier_status_usecases.dart'
    as _i370;
import '../../features/master_data/suppliers/domain/usecases/supplier_usecases.dart'
    as _i534;
import '../../features/master_data/suppliers/domain/usecases/supplier_watch_usecases.dart'
    as _i620;
import '../../features/master_data/suppliers/presentation/bloc/supplier_bloc.dart'
    as _i880;
import '../../features/menu_settings/data/datasources/menu_preferences.dart'
    as _i993;
import '../../features/menu_settings/data/repositories/menu_repository_impl.dart'
    as _i614;
import '../../features/menu_settings/domain/repositories/menu_repository.dart'
    as _i820;
import '../../features/menu_settings/domain/usecases/arrange_menu.dart'
    as _i178;
import '../../features/menu_settings/presentation/bloc/menu_cubit.dart'
    as _i722;
import '../../features/permissions/data/datasources/permissions_source.dart'
    as _i368;
import '../../features/permissions/data/repositories/permissions_repository_impl.dart'
    as _i488;
import '../../features/permissions/domain/repositories/permissions_repository.dart'
    as _i811;
import '../../features/permissions/domain/usecases/manage_permissions.dart'
    as _i843;
import '../../features/permissions/presentation/bloc/permissions_bloc.dart'
    as _i1069;
import '../../features/pos/cash_movements/data/datasources/cash_movements_local_data_source.dart'
    as _i296;
import '../../features/pos/cash_movements/data/datasources/cash_movements_local_data_source_impl.dart'
    as _i1006;
import '../../features/pos/cash_movements/data/repositories/cash_movement_repository_impl.dart'
    as _i574;
import '../../features/pos/cash_movements/domain/repositories/cash_movements_repository.dart'
    as _i266;
import '../../features/pos/cash_movements/domain/usecases/cancel_cash_movement_usecase.dart'
    as _i182;
import '../../features/pos/cash_movements/domain/usecases/create_cash_movement_usecase.dart'
    as _i609;
import '../../features/pos/cash_movements/domain/usecases/get_cash_movement_by_id_usecase.dart'
    as _i323;
import '../../features/pos/cash_movements/domain/usecases/get_cash_movements_usecase.dart'
    as _i978;
import '../../features/pos/cash_movements/domain/usecases/get_net_cash_for_shift_usecase.dart'
    as _i335;
import '../../features/pos/cash_movements/domain/usecases/watch_cash_movements_usecase.dart'
    as _i1056;
import '../../features/pos/cash_movements/presentation/bloc/cash_movements_bloc.dart'
    as _i700;
import '../../features/pos/cash_registers/data/datasources/cash_registers_local_data_source.dart'
    as _i825;
import '../../features/pos/cash_registers/data/datasources/cash_registers_local_data_source_impl.dart'
    as _i594;
import '../../features/pos/cash_registers/data/repositories/cash_register_repository_impl.dart'
    as _i122;
import '../../features/pos/cash_registers/domain/repositories/cash_registers_repository.dart'
    as _i35;
import '../../features/pos/cash_registers/domain/usecases/create_register_usecase.dart'
    as _i791;
import '../../features/pos/cash_registers/domain/usecases/delete_register_usecase.dart'
    as _i1027;
import '../../features/pos/cash_registers/domain/usecases/get_all_registers_usecase.dart'
    as _i678;
import '../../features/pos/cash_registers/domain/usecases/get_register_by_id_usecase.dart'
    as _i207;
import '../../features/pos/cash_registers/domain/usecases/set_default_register_usecase.dart'
    as _i344;
import '../../features/pos/cash_registers/domain/usecases/set_register_active_usecase.dart'
    as _i939;
import '../../features/pos/cash_registers/domain/usecases/update_register_usecase.dart'
    as _i844;
import '../../features/pos/cash_registers/domain/usecases/watch_registers_usecase.dart'
    as _i520;
import '../../features/pos/cash_registers/presentation/bloc/cash_registers_bloc.dart'
    as _i674;
import '../../features/pos/cashier_shifts/data/datasources/cashier_shifts_local_data_source.dart'
    as _i920;
import '../../features/pos/cashier_shifts/data/datasources/cashier_shifts_local_data_source_impl.dart'
    as _i328;
import '../../features/pos/cashier_shifts/data/datasources/shift_directory_source.dart'
    as _i613;
import '../../features/pos/cashier_shifts/data/repositories/cashier_shift_repository_impl.dart'
    as _i87;
import '../../features/pos/cashier_shifts/data/repositories/drift_shift_directory.dart'
    as _i991;
import '../../features/pos/cashier_shifts/domain/repositories/cashier_shift_repository.dart'
    as _i753;
import '../../features/pos/cashier_shifts/domain/repositories/shift_directory.dart'
    as _i372;
import '../../features/pos/cashier_shifts/domain/usecases/cancel_cashier_shift.dart'
    as _i953;
import '../../features/pos/cashier_shifts/domain/usecases/close_cashier_shift.dart'
    as _i941;
import '../../features/pos/cashier_shifts/domain/usecases/get_cashier_shift_by_id.dart'
    as _i691;
import '../../features/pos/cashier_shifts/domain/usecases/get_cashier_shifts.dart'
    as _i769;
import '../../features/pos/cashier_shifts/domain/usecases/get_open_shift_for_register.dart'
    as _i7;
import '../../features/pos/cashier_shifts/domain/usecases/open_cashier_shift.dart'
    as _i471;
import '../../features/pos/cashier_shifts/domain/usecases/read_shift_directory.dart'
    as _i56;
import '../../features/pos/cashier_shifts/domain/usecases/resolve_shift_desk.dart'
    as _i341;
import '../../features/pos/cashier_shifts/domain/usecases/watch_cashier_shifts.dart'
    as _i813;
import '../../features/pos/cashier_shifts/presentation/bloc/cashier_shifts_bloc.dart'
    as _i156;
import '../../features/pos/held_sales/data/datasources/pos_held_sales_local_data_source.dart'
    as _i678;
import '../../features/pos/held_sales/data/datasources/pos_held_sales_local_data_source_impl.dart'
    as _i338;
import '../../features/pos/held_sales/data/repositories/pos_held_sale_repository_impl.dart'
    as _i736;
import '../../features/pos/held_sales/domain/repositories/pos_held_sale_repository.dart'
    as _i388;
import '../../features/pos/held_sales/domain/usecases/cancel_held_sale.dart'
    as _i875;
import '../../features/pos/held_sales/domain/usecases/create_held_sale.dart'
    as _i460;
import '../../features/pos/held_sales/domain/usecases/delete_held_sale.dart'
    as _i631;
import '../../features/pos/held_sales/domain/usecases/delete_held_sale_item.dart'
    as _i449;
import '../../features/pos/held_sales/domain/usecases/get_held_sale_by_id.dart'
    as _i800;
import '../../features/pos/held_sales/domain/usecases/get_held_sale_details.dart'
    as _i1047;
import '../../features/pos/held_sales/domain/usecases/get_held_sale_items.dart'
    as _i64;
import '../../features/pos/held_sales/domain/usecases/get_held_sales.dart'
    as _i802;
import '../../features/pos/held_sales/domain/usecases/insert_held_sale_item.dart'
    as _i443;
import '../../features/pos/held_sales/domain/usecases/resume_held_sale.dart'
    as _i586;
import '../../features/pos/held_sales/domain/usecases/update_held_sale_item.dart'
    as _i536;
import '../../features/pos/held_sales/domain/usecases/watch_held_sales.dart'
    as _i253;
import '../../features/pos/held_sales/presentation/bloc/pos_held_sales_bloc.dart'
    as _i212;
import '../../features/pos/settings/data/datasources/pos_settings_local_data_source.dart'
    as _i993;
import '../../features/pos/settings/data/datasources/pos_settings_local_data_source_impl.dart'
    as _i19;
import '../../features/pos/settings/data/mappers/pos_settings_mapper.dart'
    as _i788;
import '../../features/pos/settings/data/repositories/pos_settings_repository_impl.dart'
    as _i358;
import '../../features/pos/settings/domain/repositories/pos_settings_repository.dart'
    as _i996;
import '../../features/pos/settings/domain/usecases/delete_pos_settings.dart'
    as _i960;
import '../../features/pos/settings/domain/usecases/get_pos_settings.dart'
    as _i838;
import '../../features/pos/settings/domain/usecases/save_pos_settings.dart'
    as _i763;
import '../../features/pos/settings/domain/usecases/update_pos_settings.dart'
    as _i469;
import '../../features/pos/settings/domain/usecases/watch_pos_settings.dart'
    as _i968;
import '../../features/pos/settings/presentation/bloc/pos_settings_bloc.dart'
    as _i481;
import '../../features/pos/terminals/data/datasources/pos_terminals_local_data_source.dart'
    as _i850;
import '../../features/pos/terminals/data/datasources/pos_terminals_local_data_source_impl.dart'
    as _i807;
import '../../features/pos/terminals/data/datasources/terminal_store_source.dart'
    as _i669;
import '../../features/pos/terminals/data/repositories/local_terminal_stores.dart'
    as _i134;
import '../../features/pos/terminals/data/repositories/pos_installation.dart'
    as _i1;
import '../../features/pos/terminals/data/repositories/pos_terminal_repository_impl.dart'
    as _i486;
import '../../features/pos/terminals/data/repositories/system_terminal_device.dart'
    as _i527;
import '../../features/pos/terminals/domain/repositories/pos_terminal_repository.dart'
    as _i793;
import '../../features/pos/terminals/domain/repositories/terminal_device.dart'
    as _i201;
import '../../features/pos/terminals/domain/repositories/terminal_stores.dart'
    as _i523;
import '../../features/pos/terminals/domain/usecases/create_terminal.dart'
    as _i781;
import '../../features/pos/terminals/domain/usecases/delete_terminal.dart'
    as _i144;
import '../../features/pos/terminals/domain/usecases/get_all_terminals.dart'
    as _i843;
import '../../features/pos/terminals/domain/usecases/get_terminal_by_code.dart'
    as _i797;
import '../../features/pos/terminals/domain/usecases/get_terminal_by_device_id.dart'
    as _i674;
import '../../features/pos/terminals/domain/usecases/get_terminal_by_id.dart'
    as _i94;
import '../../features/pos/terminals/domain/usecases/list_terminal_stores.dart'
    as _i667;
import '../../features/pos/terminals/domain/usecases/resolve_terminal_device.dart'
    as _i1042;
import '../../features/pos/terminals/domain/usecases/set_default_terminal.dart'
    as _i742;
import '../../features/pos/terminals/domain/usecases/set_terminal_active.dart'
    as _i643;
import '../../features/pos/terminals/domain/usecases/update_terminal.dart'
    as _i948;
import '../../features/pos/terminals/domain/usecases/watch_all_terminals.dart'
    as _i547;
import '../../features/pos/terminals/presentation/bloc/pos_terminals_bloc.dart'
    as _i499;
import '../../features/pos/terminals/presentation/bloc/terminal_device_bloc.dart'
    as _i405;
import '../../features/pricing/coupon_usages/data/datasources/coupon_usages_local_datasource.dart'
    as _i483;
import '../../features/pricing/coupon_usages/data/datasources/coupon_usages_local_datasource_impl.dart'
    as _i185;
import '../../features/pricing/coupon_usages/data/repositories/coupon_usage_repository_impl.dart'
    as _i667;
import '../../features/pricing/coupon_usages/domain/repositories/coupon_usage_repository.dart'
    as _i719;
import '../../features/pricing/coupon_usages/domain/usecases/coupon_usages_crud_usecases.dart'
    as _i899;
import '../../features/pricing/coupon_usages/domain/usecases/coupon_usages_query_usecases.dart'
    as _i595;
import '../../features/pricing/coupon_usages/presentation/bloc/coupon_usages_bloc.dart'
    as _i1068;
import '../../features/pricing/coupons/data/datasources/coupons_local_datasource.dart'
    as _i851;
import '../../features/pricing/coupons/data/datasources/coupons_local_datasource_impl.dart'
    as _i586;
import '../../features/pricing/coupons/data/repositories/coupon_repository_impl.dart'
    as _i481;
import '../../features/pricing/coupons/domain/repositories/coupon_repository.dart'
    as _i442;
import '../../features/pricing/coupons/domain/usecases/coupons_crud_usecases.dart'
    as _i110;
import '../../features/pricing/coupons/domain/usecases/coupons_query_usecases.dart'
    as _i169;
import '../../features/pricing/coupons/presentation/bloc/coupons_bloc.dart'
    as _i908;
import '../../features/pricing/discount_rules/data/datasources/discount_rule_local_data_source.dart'
    as _i682;
import '../../features/pricing/discount_rules/data/datasources/discount_rule_local_data_source_impl.dart'
    as _i557;
import '../../features/pricing/discount_rules/data/repositories/discount_rule_repository_impl.dart'
    as _i964;
import '../../features/pricing/discount_rules/domain/repositories/discount_rule_repository.dart'
    as _i379;
import '../../features/pricing/discount_rules/domain/usecases/delete_discount_rule.dart'
    as _i332;
import '../../features/pricing/discount_rules/domain/usecases/get_active_discount_rules.dart'
    as _i816;
import '../../features/pricing/discount_rules/domain/usecases/get_discount_rule_by_code.dart'
    as _i639;
import '../../features/pricing/discount_rules/domain/usecases/get_discount_rule_by_id.dart'
    as _i1067;
import '../../features/pricing/discount_rules/domain/usecases/get_discount_rules.dart'
    as _i80;
import '../../features/pricing/discount_rules/domain/usecases/get_discount_rules_by_product.dart'
    as _i321;
import '../../features/pricing/discount_rules/domain/usecases/insert_discount_rule.dart'
    as _i80;
import '../../features/pricing/discount_rules/domain/usecases/search_discount_rules.dart'
    as _i340;
import '../../features/pricing/discount_rules/domain/usecases/set_discount_rule_active.dart'
    as _i522;
import '../../features/pricing/discount_rules/domain/usecases/update_discount_rule.dart'
    as _i82;
import '../../features/pricing/discount_rules/domain/usecases/watch_active_discount_rules.dart'
    as _i17;
import '../../features/pricing/discount_rules/domain/usecases/watch_discount_rules.dart'
    as _i843;
import '../../features/pricing/discount_rules/presentation/bloc/discount_rules_bloc.dart'
    as _i66;
import '../../features/pricing/price_list_items/data/datasources/price_list_items_local_data_source.dart'
    as _i566;
import '../../features/pricing/price_list_items/data/datasources/price_list_items_local_data_source_impl.dart'
    as _i600;
import '../../features/pricing/price_list_items/data/repositories/price_list_item_repository_impl.dart'
    as _i119;
import '../../features/pricing/price_list_items/domain/repositories/price_list_item_repository.dart'
    as _i434;
import '../../features/pricing/price_list_items/domain/usecases/price_list_items.dart'
    as _i982;
import '../../features/pricing/price_list_items/presentation/bloc/price_list_items_bloc.dart'
    as _i817;
import '../../features/pricing/price_lists/data/datasources/price_lists_local_data_source.dart'
    as _i149;
import '../../features/pricing/price_lists/data/datasources/price_lists_local_data_source_impl.dart'
    as _i1043;
import '../../features/pricing/price_lists/data/repositories/price_list_repository_impl.dart'
    as _i970;
import '../../features/pricing/price_lists/domain/repositories/price_list_repository.dart'
    as _i314;
import '../../features/pricing/price_lists/domain/usecases/price_lists.dart'
    as _i558;
import '../../features/pricing/price_lists/presentation/bloc/price_lists_bloc.dart'
    as _i229;
import '../../features/pricing/product_taxes/data/datasources/product_taxes_local_data_source.dart'
    as _i476;
import '../../features/pricing/product_taxes/data/datasources/product_taxes_local_data_source_impl.dart'
    as _i666;
import '../../features/pricing/product_taxes/data/repositories/product_taxes_repository_impl.dart'
    as _i690;
import '../../features/pricing/product_taxes/domain/repositories/product_taxes_repository.dart'
    as _i756;
import '../../features/pricing/sale_taxes/data/datasources/sale_tax_local_data_source.dart'
    as _i921;
import '../../features/pricing/sale_taxes/data/datasources/sale_tax_local_data_source_impl.dart'
    as _i704;
import '../../features/pricing/sale_taxes/data/repositories/sale_tax_repository_impl.dart'
    as _i159;
import '../../features/pricing/sale_taxes/domain/repositories/sale_tax_repository.dart'
    as _i211;
import '../../features/pricing/sale_taxes/domain/usecases/delete_sale_taxes.dart'
    as _i463;
import '../../features/pricing/sale_taxes/domain/usecases/get_sale_tax_by_id.dart'
    as _i97;
import '../../features/pricing/sale_taxes/domain/usecases/get_sale_taxes.dart'
    as _i622;
import '../../features/pricing/sale_taxes/domain/usecases/get_sale_taxes_by_product.dart'
    as _i783;
import '../../features/pricing/sale_taxes/domain/usecases/get_total_sale_tax.dart'
    as _i56;
import '../../features/pricing/sale_taxes/domain/usecases/insert_many_sale_taxes.dart'
    as _i445;
import '../../features/pricing/sale_taxes/domain/usecases/insert_sale_tax.dart'
    as _i610;
import '../../features/pricing/sale_taxes/domain/usecases/replace_sale_taxes.dart'
    as _i989;
import '../../features/pricing/sale_taxes/domain/usecases/watch_sale_taxes.dart'
    as _i986;
import '../../features/pricing/sale_taxes/presentation/bloc/sale_taxes_bloc.dart'
    as _i126;
import '../../features/pricing/taxes/data/datasources/taxes_local_data_source.dart'
    as _i420;
import '../../features/pricing/taxes/data/datasources/taxes_local_data_source_impl.dart'
    as _i326;
import '../../features/pricing/taxes/data/repositories/taxes_local_data_source_impl.dart'
    as _i607;
import '../../features/pricing/taxes/domain/repositories/taxes_repository.dart'
    as _i478;
import '../../features/pricing/taxes/domain/usecases/taxes_crud_usecases.dart'
    as _i215;
import '../../features/pricing/taxes/domain/usecases/taxes_query_usecases.dart'
    as _i94;
import '../../features/pricing/taxes/presentation/bloc/taxes_bloc.dart'
    as _i513;
import '../../features/purchases/purchase_orders/data/datasources/purchase_item_local_repository.dart'
    as _i414;
import '../../features/purchases/purchase_orders/data/datasources/purchase_orders_local_datasource.dart'
    as _i305;
import '../../features/purchases/purchase_orders/data/repositories/purchase_orders_repository_impl.dart'
    as _i1058;
import '../../features/purchases/purchase_orders/domain/repositories/purchase_orders_repository.dart'
    as _i584;
import '../../features/purchases/purchase_orders/domain/usecases/purchase_order_crud_usecases.dart'
    as _i1054;
import '../../features/purchases/purchase_orders/domain/usecases/purchase_order_items_usecases.dart'
    as _i469;
import '../../features/purchases/purchase_orders/domain/usecases/purchase_order_query_usecases.dart'
    as _i62;
import '../../features/purchases/purchase_orders/domain/usecases/purchase_order_statistics_usecases.dart'
    as _i208;
import '../../features/purchases/purchase_orders/presentation/bloc/buy_editor_bloc.dart'
    as _i748;
import '../../features/purchases/purchase_orders/presentation/bloc/purchase_order_bloc.dart'
    as _i283;
import '../../features/purchases/purchase_payments/data/datasources/purchase_payment_local_datasource_impl.dart'
    as _i404;
import '../../features/purchases/purchase_payments/data/datasources/purchase_payments_local_data_source.dart'
    as _i745;
import '../../features/purchases/purchase_payments/data/repositories/purchase_payment_repository_impl.dart'
    as _i869;
import '../../features/purchases/purchase_payments/domain/repositories/purchase_payment_repository.dart'
    as _i349;
import '../../features/purchases/purchase_payments/domain/usecases/purchase_payment_crud_usecases.dart'
    as _i645;
import '../../features/purchases/purchase_payments/domain/usecases/purchase_payment_query_usecases.dart'
    as _i334;
import '../../features/purchases/purchase_payments/domain/usecases/purchase_payment_statistics_usecases.dart'
    as _i857;
import '../../features/purchases/purchase_payments/presentation/bloc/purchase_payment_bloc.dart'
    as _i200;
import '../../features/purchases/purchase_receipts/data/datasources/purchase_receipts_local_datasource.dart'
    as _i595;
import '../../features/purchases/purchase_receipts/data/repositories/purchase_receipts_repository_impl.dart'
    as _i686;
import '../../features/purchases/purchase_receipts/domain/repositories/purchase_receipts_repository.dart'
    as _i907;
import '../../features/purchases/purchase_receipts/domain/usecases/confirm_purchase_receipt.dart'
    as _i526;
import '../../features/purchases/purchase_receipts/domain/usecases/create_purchase_receipt.dart'
    as _i698;
import '../../features/purchases/purchase_receipts/domain/usecases/get_purchase_receipt_by_id.dart'
    as _i181;
import '../../features/purchases/purchase_receipts/domain/usecases/get_purchase_receipts.dart'
    as _i92;
import '../../features/purchases/purchase_receipts/domain/usecases/receive_purchase_items.dart'
    as _i220;
import '../../features/purchases/purchase_receipts/presentation/bloc/purchase_receipt_bloc.dart'
    as _i585;
import '../../features/purchases/supplier_products/data/datasources/supplier_product_local_datasource_impl.dart'
    as _i529;
import '../../features/purchases/supplier_products/data/datasources/supplier_products_local_datasource.dart'
    as _i795;
import '../../features/purchases/supplier_products/data/repositories/supplier_products_repository_impl.dart'
    as _i1011;
import '../../features/purchases/supplier_products/domain/repositories/supplier_products_repository.dart'
    as _i21;
import '../../features/purchases/supplier_products/domain/usecases/supplier_product_crud_usecases.dart'
    as _i920;
import '../../features/purchases/supplier_products/domain/usecases/supplier_product_history_usecases.dart'
    as _i397;
import '../../features/purchases/supplier_products/domain/usecases/supplier_product_query_usecases.dart'
    as _i488;
import '../../features/purchases/supplier_products/presentation/bloc/supplier_products_bloc.dart'
    as _i976;
import '../../features/reports/data/datasources/analytics_source.dart' as _i120;
import '../../features/reports/data/datasources/reports_local_datasource.dart'
    as _i913;
import '../../features/reports/data/datasources/reports_local_datasource_impl.dart'
    as _i621;
import '../../features/reports/data/repositories/analytics_repository_impl.dart'
    as _i74;
import '../../features/reports/data/repositories/reports_repository_impl.dart'
    as _i227;
import '../../features/reports/domain/repositories/analytics_repository.dart'
    as _i10;
import '../../features/reports/domain/repositories/reports_repository.dart'
    as _i808;
import '../../features/reports/domain/usecases/build_analysis.dart' as _i503;
import '../../features/reports/domain/usecases/get_daily_sales_report.dart'
    as _i86;
import '../../features/reports/domain/usecases/get_sales_report.dart' as _i313;
import '../../features/reports/domain/usecases/get_top_products_report.dart'
    as _i233;
import '../../features/reports/presentation/bloc/analysis_bloc.dart' as _i805;
import '../../features/reports/presentation/bloc/reports_bloc.dart' as _i554;
import '../../features/returns/data/datasources/returns_local_data_source.dart'
    as _i105;
import '../../features/returns/data/datasources/returns_local_data_source_impl.dart'
    as _i54;
import '../../features/returns/data/repositories/returns_repository_impl.dart'
    as _i253;
import '../../features/returns/domain/repositories/returns_repository.dart'
    as _i899;
import '../../features/returns/domain/usecases/return_items_crud_usecases.dart'
    as _i341;
import '../../features/returns/domain/usecases/return_items_query_usecases.dart'
    as _i344;
import '../../features/returns/domain/usecases/returns_crud_usecases.dart'
    as _i968;
import '../../features/returns/domain/usecases/returns_query_usecases.dart'
    as _i955;
import '../../features/returns/domain/usecases/returns_workflow_usecases.dart'
    as _i822;
import '../../features/returns/presentation/bloc/return_editor_bloc.dart'
    as _i456;
import '../../features/returns/presentation/bloc/return_items_bloc.dart'
    as _i822;
import '../../features/returns/presentation/bloc/returns_bloc.dart' as _i732;
import '../../features/roles/data/datasources/roles_source.dart' as _i416;
import '../../features/roles/data/repositories/roles_repository_impl.dart'
    as _i655;
import '../../features/roles/domain/repositories/roles_repository.dart'
    as _i1024;
import '../../features/roles/domain/usecases/manage_roles.dart' as _i414;
import '../../features/roles/presentation/bloc/roles_bloc.dart' as _i470;
import '../../features/sales/data/datasources/sales_local_data_source.dart'
    as _i430;
import '../../features/sales/data/datasources/sales_local_data_source_impl.dart'
    as _i1069;
import '../../features/sales/data/repositories/drift_checkout_repository.dart'
    as _i1036;
import '../../features/sales/data/repositories/drift_counter_catalog.dart'
    as _i899;
import '../../features/sales/data/repositories/sales_repository_impl.dart'
    as _i779;
import '../../features/sales/domain/repositories/checkout_repository.dart'
    as _i998;
import '../../features/sales/domain/repositories/counter_catalog.dart' as _i1;
import '../../features/sales/domain/repositories/sales_repository.dart'
    as _i434;
import '../../features/sales/domain/usecases/add_sale_payment.dart' as _i747;
import '../../features/sales/domain/usecases/cancel_sale.dart' as _i934;
import '../../features/sales/domain/usecases/counter_checkout.dart' as _i40;
import '../../features/sales/domain/usecases/create_sale.dart' as _i102;
import '../../features/sales/domain/usecases/get_all_sales.dart' as _i276;
import '../../features/sales/domain/usecases/get_sale_by_id.dart' as _i294;
import '../../features/sales/domain/usecases/get_sale_items.dart' as _i101;
import '../../features/sales/domain/usecases/load_counter_catalog.dart'
    as _i465;
import '../../features/sales/presentation/bloc/checkout_bloc.dart' as _i858;
import '../../features/sales/presentation/bloc/counter_catalog_cubit.dart'
    as _i585;
import '../../features/sales/presentation/bloc/sales_bloc.dart' as _i249;
import '../../features/store_launch/data/datasources/reset_source.dart'
    as _i1043;
import '../../features/store_launch/data/datasources/workspace_source.dart'
    as _i675;
import '../../features/store_launch/data/repositories/local_workspace.dart'
    as _i163;
import '../../features/store_launch/domain/repositories/workspace_repository.dart'
    as _i622;
import '../../features/store_launch/domain/usecases/store_actions.dart'
    as _i926;
import '../../features/store_launch/presentation/bloc/launch_bloc.dart'
    as _i953;
import '../../features/system/audit_logs/data/datasources/audit_logs_local_datasource.dart'
    as _i247;
import '../../features/system/audit_logs/data/datasources/audit_logs_local_datasource_impl.dart'
    as _i802;
import '../../features/system/audit_logs/data/repositories/audit_logs_repository_impl.dart'
    as _i483;
import '../../features/system/audit_logs/domain/repositories/audit_logs_repository.dart'
    as _i727;
import '../../features/system/audit_logs/domain/usecases/audit_logs_usecases.dart'
    as _i765;
import '../../features/system/device_registrations/data/datasources/device_registrations_local_datasource.dart'
    as _i423;
import '../../features/system/device_registrations/data/datasources/device_registrations_local_datasource_impl.dart'
    as _i48;
import '../../features/system/device_registrations/data/repositories/device_registrations_repository_impl.dart'
    as _i244;
import '../../features/system/device_registrations/domain/repositories/device_registrations_repository.dart'
    as _i127;
import '../../features/system/device_registrations/domain/usecases/device_registrations_usecases.dart'
    as _i212;
import '../../features/system/number_sequences/data/datasources/number_sequences_local_datasource.dart'
    as _i383;
import '../../features/system/number_sequences/data/datasources/number_sequences_local_datasource_impl.dart'
    as _i161;
import '../../features/system/number_sequences/data/repositories/number_sequences_repository_impl.dart'
    as _i337;
import '../../features/system/number_sequences/domain/repositories/number_sequences_repository.dart'
    as _i814;
import '../../features/system/number_sequences/domain/usecases/number_sequences_usecases.dart'
    as _i437;
import '../../features/system/sync_logs/data/datasources/sync_logs_local_datasource.dart'
    as _i882;
import '../../features/system/sync_logs/data/datasources/sync_logs_local_datasource_impl.dart'
    as _i618;
import '../../features/system/sync_logs/data/repositories/sync_logs_repository_impl.dart'
    as _i831;
import '../../features/system/sync_logs/domain/repositories/sync_logs_repository.dart'
    as _i350;
import '../../features/system/sync_logs/domain/usecases/sync_logs_usecases.dart'
    as _i57;
import '../../features/system/sync_queue/data/datasources/sync_queue_local_datasource.dart'
    as _i277;
import '../../features/system/sync_queue/data/datasources/sync_queue_local_datasource_impl.dart'
    as _i575;
import '../../features/system/sync_queue/data/repositories/sync_queue_repository_impl.dart'
    as _i673;
import '../../features/system/sync_queue/domain/repositories/sync_queue_repository.dart'
    as _i311;
import '../../features/system/sync_queue/domain/usecases/sync_queue_usecases.dart'
    as _i265;
import '../../features/system/synchronization/data/repositories/system_repository_impl.dart'
    as _i107;
import '../../features/system/synchronization/domain/repositories/system_repository.dart'
    as _i609;
import '../../features/system/synchronization/domain/usecases/sync_queue_usecases.dart'
    as _i289;
import '../../features/system/synchronization/presentation/bloc/queue_summary_bloc.dart'
    as _i939;
import '../../features/transactions/customer_transactions/data/datasources/customer_transactions_local_datasource.dart'
    as _i301;
import '../../features/transactions/customer_transactions/data/datasources/customer_transactions_local_datasource_impl.dart'
    as _i313;
import '../../features/transactions/customer_transactions/data/repositories/customer_transaction_repository_impl.dart'
    as _i363;
import '../../features/transactions/customer_transactions/domain/repositories/customer_transaction_repository.dart'
    as _i900;
import '../../features/transactions/customer_transactions/domain/usecases/customer_transactions_usecases.dart'
    as _i3;
import '../../features/transactions/supplier_transactions/data/datasources/supplier_transactions_local_datasource.dart'
    as _i6;
import '../../features/transactions/supplier_transactions/data/datasources/supplier_transactions_local_datasource_impl.dart'
    as _i385;
import '../../features/transactions/supplier_transactions/data/repositories/supplier_transaction_repository_impl.dart'
    as _i693;
import '../../features/transactions/supplier_transactions/domain/repositories/supplier_transaction_repository.dart'
    as _i542;
import '../../features/transactions/supplier_transactions/domain/usecases/supplier_transactions_usecases.dart'
    as _i275;
import '../../features/users/data/datasources/users_source.dart' as _i935;
import '../../features/users/data/repositories/users_repository_impl.dart'
    as _i804;
import '../../features/users/domain/repositories/users_repository.dart'
    as _i476;
import '../../features/users/domain/usecases/manage_users.dart' as _i873;
import '../../features/users/presentation/bloc/users_bloc.dart' as _i203;
import 'app_module.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.sharedPreferences,
      preResolve: true,
    );
    gh.lazySingleton<_i50.AppDatabase>(
      () => _i50.AppDatabase(),
      dispose: (i) => i.disposeDatabase(),
    );
    gh.lazySingleton<_i453.LicenseSignatureVerifier>(
      () => _i453.LicenseSignatureVerifier(),
    );
    gh.lazySingleton<_i520.LicenseSecureStorage>(
      () => _i520.LicenseSecureStorage(),
    );
    gh.lazySingleton<_i291.PdfReceiptService>(() => _i291.PdfReceiptService());
    gh.lazySingleton<_i1036.PrinterService>(() => _i1036.PrinterService());
    gh.lazySingleton<_i204.StaffSession>(() => _i204.StaffSession());
    gh.lazySingleton<_i85.GoogleAuthDataSource>(
      () => _i85.GoogleAuthDataSource(),
    );
    gh.lazySingleton<_i44.LocalBackupDataSource>(
      () => _i44.LocalBackupDataSource(),
    );
    gh.lazySingleton<_i226.RestoreSession>(() => _i226.RestoreSession());
    gh.lazySingleton<_i977.PrepareEntry>(() => const _i977.PrepareEntry());
    gh.lazySingleton<_i541.SupplierMapper>(() => const _i541.SupplierMapper());
    gh.lazySingleton<_i341.ResolveShiftDesk>(() => _i341.ResolveShiftDesk());
    gh.lazySingleton<_i788.PosSettingsMapper>(() => _i788.PosSettingsMapper());
    gh.lazySingleton<_i617.LicenseRemoteDataSource>(
      () => _i520.LicenseRemoteDataSourceImpl(),
    );
    gh.lazySingleton<_i795.SupplierProductLocalDataSource>(
      () => _i529.SupplierProductLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i21.SupplierProductsRepository>(
      () => _i1011.SupplierProductsRepositoryImpl(
        gh<_i795.SupplierProductLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i745.PurchasePaymentLocalDataSource>(
      () => _i404.PurchasePaymentLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i437.AccountsDao>(
      () => _i437.AccountsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i162.JournalEntriesDao>(
      () => _i162.JournalEntriesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i844.JournalEntryLinesDao>(
      () => _i844.JournalEntryLinesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i664.DatabaseMaintenanceDao>(
      () => _i664.DatabaseMaintenanceDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i603.CustomerPaymentAllocationsDao>(
      () => _i603.CustomerPaymentAllocationsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i407.CustomerPaymentsDao>(
      () => _i407.CustomerPaymentsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i231.ExpenseCategoriesDao>(
      () => _i231.ExpenseCategoriesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i788.ExpensesDao>(
      () => _i788.ExpensesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i330.PaymentMethodsDao>(
      () => _i330.PaymentMethodsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i226.HomeDao>(
      () => _i226.HomeDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i561.ProductStocksDao>(
      () => _i561.ProductStocksDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i188.StockAdjustmentsDao>(
      () => _i188.StockAdjustmentsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i24.StockCountsDao>(
      () => _i24.StockCountsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i74.StockMovementsDao>(
      () => _i74.StockMovementsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i85.StockTransfersDao>(
      () => _i85.StockTransfersDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i880.StoresDao>(
      () => _i880.StoresDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i140.ActivatedDevicesDao>(
      () => _i140.ActivatedDevicesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i79.LocalLicensesDao>(
      () => _i79.LocalLicensesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i810.CustomersDao>(
      () => _i810.CustomersDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i70.SuppliersDao>(
      () => _i70.SuppliersDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i583.BrandsDao>(
      () => _i583.BrandsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i50.CategoriesDao>(
      () => _i50.CategoriesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i731.ProductBarcodesDao>(
      () => _i731.ProductBarcodesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i897.ProductImagesDao>(
      () => _i897.ProductImagesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i911.ProductUnitsDao>(
      () => _i911.ProductUnitsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i87.ProductsDao>(
      () => _i87.ProductsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i713.CashMovementsDao>(
      () => _i713.CashMovementsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i285.CashRegistersDao>(
      () => _i285.CashRegistersDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i62.CashierShiftsDao>(
      () => _i62.CashierShiftsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i533.PosHeldSaleItemsDao>(
      () => _i533.PosHeldSaleItemsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i451.PosHeldSalesDao>(
      () => _i451.PosHeldSalesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i64.PosSettingsDao>(
      () => _i64.PosSettingsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i53.PosTerminalsDao>(
      () => _i53.PosTerminalsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i479.CouponUsagesDao>(
      () => _i479.CouponUsagesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i123.CouponsDao>(
      () => _i123.CouponsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i923.DiscountRulesDao>(
      () => _i923.DiscountRulesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i299.PriceListItemsDao>(
      () => _i299.PriceListItemsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i397.PriceListsDao>(
      () => _i397.PriceListsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i584.ProductTaxesDao>(
      () => _i584.ProductTaxesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i187.SaleTaxesDao>(
      () => _i187.SaleTaxesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i998.TaxesDao>(
      () => _i998.TaxesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i647.PurchaseItemsDao>(
      () => _i647.PurchaseItemsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i174.PurchaseOrdersDao>(
      () => _i174.PurchaseOrdersDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i329.PurchasePaymentsDao>(
      () => _i329.PurchasePaymentsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i816.PurchaseReceiptItemsDao>(
      () => _i816.PurchaseReceiptItemsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i961.PurchaseReceiptsDao>(
      () => _i961.PurchaseReceiptsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i680.PurchaseTransactionsDao>(
      () => _i680.PurchaseTransactionsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i282.SupplierProductsDao>(
      () => _i282.SupplierProductsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i984.ReportsDao>(
      () => _i984.ReportsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i329.ReturnItemsDao>(
      () => _i329.ReturnItemsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i761.ReturnsDao>(
      () => _i761.ReturnsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i702.SaleItemsDao>(
      () => _i702.SaleItemsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i650.SalePaymentsDao>(
      () => _i650.SalePaymentsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i1054.SalesDao>(
      () => _i1054.SalesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i259.AuditLogsDao>(
      () => _i259.AuditLogsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i515.DeviceRegistrationsDao>(
      () => _i515.DeviceRegistrationsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i188.NumberSequencesDao>(
      () => _i188.NumberSequencesDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i722.SyncLogsDao>(
      () => _i722.SyncLogsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i997.SyncQueueDao>(
      () => _i997.SyncQueueDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i92.CustomerTransactionsDao>(
      () => _i92.CustomerTransactionsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i775.SupplierTransactionsDao>(
      () => _i775.SupplierTransactionsDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i461.BackupDatabaseSource>(
      () => _i461.BackupDatabaseSource(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i155.ProfileSource>(
      () => _i155.ProfileSource(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i512.CatalogDao>(
      () => _i512.CatalogDao(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i595.PurchaseReceiptsLocalDataSource>(
      () => _i595.PurchaseReceiptsLocalDataSourceImpl(
        gh<_i50.AppDatabase>(),
        gh<_i961.PurchaseReceiptsDao>(),
        gh<_i816.PurchaseReceiptItemsDao>(),
      ),
    );
    gh.lazySingleton<_i902.AuditService>(
      () => _i902.AuditService(gh<_i259.AuditLogsDao>()),
    );
    gh.lazySingleton<_i703.ImageStorageService>(
      () => _i731.ImageStorageServiceImpl(),
    );
    gh.lazySingleton<_i921.SaleTaxLocalDataSource>(
      () => _i704.SaleTaxLocalDataSourceImpl(gh<_i187.SaleTaxesDao>()),
    );
    gh.lazySingleton<_i305.PurchaseOrdersLocalDataSource>(
      () => _i305.PurchaseOrdersLocalDataSourceImpl(
        gh<_i174.PurchaseOrdersDao>(),
        gh<_i647.PurchaseItemsDao>(),
      ),
    );
    gh.lazySingleton<_i998.CheckoutRepository>(
      () => _i1036.DriftCheckoutRepository(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i69.StockMovementsLocalDataSource>(
      () =>
          _i591.StockMovementsLocalDataSourceImpl(gh<_i74.StockMovementsDao>()),
    );
    gh.lazySingleton<_i301.CustomerTransactionsLocalDataSource>(
      () => _i313.CustomerTransactionsLocalDataSourceImpl(
        gh<_i92.CustomerTransactionsDao>(),
      ),
    );
    gh.lazySingleton<_i476.ProductTaxesLocalDataSource>(
      () => _i666.ProductTaxesLocalDataSourceImpl(gh<_i584.ProductTaxesDao>()),
    );
    gh.lazySingleton<_i349.PurchasePaymentRepository>(
      () => _i869.PurchasePaymentRepositoryImpl(
        gh<_i745.PurchasePaymentLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i1070.ExpensesLocalDataSource>(
      () => _i1054.ExpensesLocalDataSourceImpl(gh<_i788.ExpensesDao>()),
    );
    gh.lazySingleton<_i899.ProductBarcodesLocalDataSource>(
      () => _i7.ProductBarcodesLocalDataSourceImpl(
        gh<_i731.ProductBarcodesDao>(),
      ),
    );
    gh.lazySingleton<_i859.CatalogSource>(
      () => _i859.CatalogSource(gh<_i512.CatalogDao>()),
    );
    gh.lazySingleton<_i322.ExpenseRepository>(
      () => _i703.ExpenseRepositoryImpl(gh<_i1070.ExpensesLocalDataSource>()),
    );
    gh.lazySingleton<_i449.JournalEntryLineLocalDataSource>(
      () => _i237.JournalEntryLineLocalDataSourceImpl(
        gh<_i844.JournalEntryLinesDao>(),
      ),
    );
    gh.lazySingleton<_i299.HomeLocalDataSource>(
      () => _i790.HomeLocalDataSourceImpl(gh<_i226.HomeDao>()),
    );
    gh.lazySingleton<_i1.CounterCatalog>(
      () => _i899.DriftCounterCatalog(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i971.StockTransfersLocalDataSource>(
      () =>
          _i415.StockTransfersLocalDataSourceImpl(gh<_i85.StockTransfersDao>()),
    );
    gh.lazySingleton<_i872.StockCountsLocalDataSource>(
      () => _i76.StockCountsLocalDataSourceImpl(gh<_i24.StockCountsDao>()),
    );
    gh.lazySingleton<_i920.SupplierProductCrudUseCases>(
      () => _i920.SupplierProductCrudUseCases(
        gh<_i21.SupplierProductsRepository>(),
      ),
    );
    gh.lazySingleton<_i397.SupplierProductHistoryUseCases>(
      () => _i397.SupplierProductHistoryUseCases(
        gh<_i21.SupplierProductsRepository>(),
      ),
    );
    gh.lazySingleton<_i488.SupplierProductQueryUseCases>(
      () => _i488.SupplierProductQueryUseCases(
        gh<_i21.SupplierProductsRepository>(),
      ),
    );
    gh.lazySingleton<_i645.PurchasePaymentCrudUseCases>(
      () => _i645.PurchasePaymentCrudUseCases(
        gh<_i349.PurchasePaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i334.PurchasePaymentQueryUseCases>(
      () => _i334.PurchasePaymentQueryUseCases(
        gh<_i349.PurchasePaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i334.GetAllPurchasePayments>(
      () => _i334.GetAllPurchasePayments(gh<_i349.PurchasePaymentRepository>()),
    );
    gh.lazySingleton<_i334.WatchPurchasePayments>(
      () => _i334.WatchPurchasePayments(gh<_i349.PurchasePaymentRepository>()),
    );
    gh.lazySingleton<_i334.GetPurchasePaymentsByOrder>(
      () => _i334.GetPurchasePaymentsByOrder(
        gh<_i349.PurchasePaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i334.WatchPurchasePaymentsByOrder>(
      () => _i334.WatchPurchasePaymentsByOrder(
        gh<_i349.PurchasePaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i334.GetPurchaseOrderTotalPaid>(
      () => _i334.GetPurchaseOrderTotalPaid(
        gh<_i349.PurchasePaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i334.GetPurchaseOrderPaymentCount>(
      () => _i334.GetPurchaseOrderPaymentCount(
        gh<_i349.PurchasePaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i857.PurchasePaymentStatisticsUseCases>(
      () => _i857.PurchasePaymentStatisticsUseCases(
        gh<_i349.PurchasePaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i882.SyncLogsLocalDataSource>(
      () => _i618.SyncLogsLocalDataSourceImpl(gh<_i722.SyncLogsDao>()),
    );
    gh.lazySingleton<_i829.SalesHistory>(
      () => _i824.DriftSalesHistory(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i187.ProductUnitLocalRepository>(
      () => _i272.ProductUnitLocalRepositoryImpl(gh<_i911.ProductUnitsDao>()),
    );
    gh.lazySingleton<_i678.PosHeldSalesLocalDataSource>(
      () => _i338.PosHeldSalesLocalDataSourceImpl(
        gh<_i451.PosHeldSalesDao>(),
        gh<_i533.PosHeldSaleItemsDao>(),
      ),
    );
    gh.factory<_i976.SupplierProductsBloc>(
      () => _i976.SupplierProductsBloc(
        gh<_i920.SupplierProductCrudUseCases>(),
        gh<_i488.SupplierProductQueryUseCases>(),
        gh<_i397.SupplierProductHistoryUseCases>(),
      ),
    );
    gh.lazySingleton<_i6.SupplierTransactionsLocalDataSource>(
      () => _i385.SupplierTransactionsLocalDataSourceImpl(
        gh<_i775.SupplierTransactionsDao>(),
      ),
    );
    gh.lazySingleton<_i383.StockCountsRepository>(
      () => _i298.StockCountsRepositoryImpl(
        gh<_i872.StockCountsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i1.PosInstallation>(
      () => _i1.PosInstallation(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i970.StockCountCrudUseCases>(
      () => _i970.StockCountCrudUseCases(gh<_i383.StockCountsRepository>()),
    );
    gh.lazySingleton<_i549.StockCountItemUseCases>(
      () => _i549.StockCountItemUseCases(gh<_i383.StockCountsRepository>()),
    );
    gh.lazySingleton<_i82.StockCountQueryUseCases>(
      () => _i82.StockCountQueryUseCases(gh<_i383.StockCountsRepository>()),
    );
    gh.lazySingleton<_i207.StockCountStatisticsUseCases>(
      () =>
          _i207.StockCountStatisticsUseCases(gh<_i383.StockCountsRepository>()),
    );
    gh.lazySingleton<_i767.StockCountWorkflowUseCases>(
      () => _i767.StockCountWorkflowUseCases(gh<_i383.StockCountsRepository>()),
    );
    gh.lazySingleton<_i962.CancelExpense>(
      () => _i962.CancelExpense(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i811.CountExpenses>(
      () => _i811.CountExpenses(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i361.CountExpensesByStatus>(
      () => _i361.CountExpensesByStatus(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i38.CreateExpense>(
      () => _i38.CreateExpense(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i1051.GetAllExpenses>(
      () => _i1051.GetAllExpenses(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i838.GetExpenseById>(
      () => _i838.GetExpenseById(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i796.GetExpensesByCategory>(
      () => _i796.GetExpensesByCategory(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i449.GetExpensesByDateRange>(
      () => _i449.GetExpensesByDateRange(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i611.GetExpensesByPaymentMethod>(
      () => _i611.GetExpensesByPaymentMethod(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i242.GetExpensesByStatus>(
      () => _i242.GetExpensesByStatus(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i958.GetTotalByCategory>(
      () => _i958.GetTotalByCategory(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i1063.GetTotalByPaymentMethod>(
      () => _i1063.GetTotalByPaymentMethod(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i526.GetTotalExpenses>(
      () => _i526.GetTotalExpenses(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i204.GetTotalExpensesByDateRange>(
      () => _i204.GetTotalExpensesByDateRange(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i922.SearchExpenses>(
      () => _i922.SearchExpenses(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i163.UpdateExpense>(
      () => _i163.UpdateExpense(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i642.WatchAllExpenses>(
      () => _i642.WatchAllExpenses(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i481.WatchExpensesByCategory>(
      () => _i481.WatchExpensesByCategory(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i85.WatchExpensesByDateRange>(
      () => _i85.WatchExpensesByDateRange(gh<_i322.ExpenseRepository>()),
    );
    gh.lazySingleton<_i958.GoogleDriveDataSource>(
      () => _i958.GoogleDriveDataSource(gh<_i85.GoogleAuthDataSource>()),
    );
    gh.lazySingleton<_i613.ShiftDirectorySource>(
      () => _i613.ShiftDirectorySource(
        gh<_i62.CashierShiftsDao>(),
        gh<_i1.PosInstallation>(),
      ),
    );
    gh.lazySingleton<_i820.GetSalesHistory>(
      () => _i820.GetSalesHistory(gh<_i829.SalesHistory>()),
    );
    gh.lazySingleton<_i992.SupplierLocalDataSource>(
      () => _i236.SupplierLocalDataSourceImpl(
        gh<_i70.SuppliersDao>(),
        gh<_i541.SupplierMapper>(),
      ),
    );
    gh.lazySingleton<_i866.StockMovementsRepository>(
      () => _i1046.StockMovementsRepositoryImpl(
        gh<_i69.StockMovementsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i448.ProductImageLocalRepository>(
      () =>
          _i1072.ProductImageLocalRepositoryImpl(gh<_i897.ProductImagesDao>()),
    );
    gh.lazySingleton<_i542.SupplierTransactionRepository>(
      () => _i693.SupplierTransactionRepositoryImpl(
        gh<_i6.SupplierTransactionsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i851.CouponsLocalDataSource>(
      () => _i586.CouponsLocalDataSourceImpl(gh<_i123.CouponsDao>()),
    );
    gh.lazySingleton<_i682.DiscountRuleLocalDataSource>(
      () => _i557.DiscountRuleLocalDataSourceImpl(gh<_i923.DiscountRulesDao>()),
    );
    gh.lazySingleton<_i442.CouponRepository>(
      () => _i481.CouponRepositoryImpl(gh<_i851.CouponsLocalDataSource>()),
    );
    gh.lazySingleton<_i470.StoresLocalDataSource>(
      () => _i441.StoresLocalDataSourceImpl(gh<_i880.StoresDao>()),
    );
    gh.lazySingleton<_i900.CustomerTransactionRepository>(
      () => _i363.CustomerTransactionRepositoryImpl(
        gh<_i301.CustomerTransactionsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i993.PosSettingsLocalDataSource>(
      () => _i19.PosSettingsLocalDataSourceImpl(
        database: gh<_i50.AppDatabase>(),
        mapper: gh<_i788.PosSettingsMapper>(),
      ),
    );
    gh.lazySingleton<_i211.SaleTaxRepository>(
      () => _i159.SaleTaxRepositoryImpl(gh<_i921.SaleTaxLocalDataSource>()),
    );
    gh.lazySingleton<_i825.CashRegistersLocalDataSource>(
      () =>
          _i594.CashRegistersLocalDataSourceImpl(gh<_i285.CashRegistersDao>()),
    );
    gh.lazySingleton<_i412.JournalEntryLocalDataSource>(
      () =>
          _i989.JournalEntryLocalDataSourceImpl(gh<_i162.JournalEntriesDao>()),
    );
    gh.factory<_i1024.StockCountsBloc>(
      () => _i1024.StockCountsBloc(
        crud: gh<_i970.StockCountCrudUseCases>(),
        query: gh<_i82.StockCountQueryUseCases>(),
        items: gh<_i549.StockCountItemUseCases>(),
        workflow: gh<_i767.StockCountWorkflowUseCases>(),
        statistics: gh<_i207.StockCountStatisticsUseCases>(),
      ),
    );
    gh.lazySingleton<_i224.ProductsLocalDataSource>(
      () => _i921.ProductsLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i566.PriceListItemsLocalDataSource>(
      () => _i600.PriceListItemsLocalDataSourceImpl(
        gh<_i299.PriceListItemsDao>(),
      ),
    );
    gh.singleton<_i315.AppSettingsController>(
      () => _i315.AppSettingsController(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i355.PaymentMethodsLocalDataSource>(
      () => _i866.PaymentMethodsLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i40.CounterCheckout>(
      () => _i40.CounterCheckout(gh<_i998.CheckoutRepository>()),
    );
    gh.lazySingleton<_i105.ReturnsLocalDataSource>(
      () => _i54.ReturnsLocalDataSourceImpl(
        gh<_i761.ReturnsDao>(),
        gh<_i329.ReturnItemsDao>(),
      ),
    );
    gh.lazySingleton<_i454.LicenseLocalDataSource>(
      () => _i566.LicenseLocalDataSourceImpl(
        gh<_i79.LocalLicensesDao>(),
        gh<_i140.ActivatedDevicesDao>(),
      ),
    );
    gh.lazySingleton<_i370.CustomerPaymentsLocalDataSource>(
      () => _i644.CustomerPaymentsLocalDataSourceImpl(
        gh<_i407.CustomerPaymentsDao>(),
      ),
    );
    gh.lazySingleton<_i423.DeviceRegistrationsLocalDataSource>(
      () => _i48.DeviceRegistrationsLocalDataSourceImpl(
        gh<_i515.DeviceRegistrationsDao>(),
      ),
    );
    gh.lazySingleton<_i520.AccountLocalDataSource>(
      () => _i810.AccountLocalDataSourceImpl(gh<_i437.AccountsDao>()),
    );
    gh.lazySingleton<_i430.SalesLocalDataSource>(
      () => _i1069.SalesLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i383.NumberSequencesLocalDataSource>(
      () => _i161.NumberSequencesLocalDataSourceImpl(
        gh<_i188.NumberSequencesDao>(),
      ),
    );
    gh.lazySingleton<_i215.NumberSequenceService>(
      () => _i215.NumberSequenceService(gh<_i188.NumberSequencesDao>()),
    );
    gh.lazySingleton<_i499.StaffStore>(
      () => _i499.StaffStore(gh<_i50.AppDatabase>(), gh<_i204.StaffSession>()),
    );
    gh.lazySingleton<_i149.PriceListsLocalDataSource>(
      () => _i1043.PriceListsLocalDataSourceImpl(gh<_i397.PriceListsDao>()),
    );
    gh.lazySingleton<_i109.CustomerPaymentAllocationsLocalDataSource>(
      () => _i1003.CustomerPaymentAllocationsLocalDataSourceImpl(
        gh<_i603.CustomerPaymentAllocationsDao>(),
      ),
    );
    gh.lazySingleton<_i575.SyncQueueLocalDataSource>(
      () => _i277.SyncQueueLocalDataSourceImpl(gh<_i997.SyncQueueDao>()),
    );
    gh.lazySingleton<_i958.TrustedClockService>(
      () => _i958.TrustedClockService(gh<_i520.LicenseSecureStorage>()),
    );
    gh.lazySingleton<_i410.DeviceFingerprintService>(
      () => _i410.DeviceFingerprintService(gh<_i520.LicenseSecureStorage>()),
    );
    gh.lazySingleton<_i311.SyncQueueRepository>(
      () => _i673.SyncQueueRepositoryImpl(gh<_i575.SyncQueueLocalDataSource>()),
    );
    gh.lazySingleton<_i897.StoresRepository>(
      () => _i211.StoresRepositoryImpl(gh<_i470.StoresLocalDataSource>()),
    );
    gh.lazySingleton<_i410.ExpenseCategoryLocalDataSource>(
      () => _i145.ExpenseCategoryLocalDataSourceImpl(
        gh<_i231.ExpenseCategoriesDao>(),
      ),
    );
    gh.factory<_i937.ExpensesBloc>(
      () => _i937.ExpensesBloc(
        gh<_i38.CreateExpense>(),
        gh<_i163.UpdateExpense>(),
        gh<_i838.GetExpenseById>(),
        gh<_i1051.GetAllExpenses>(),
        gh<_i642.WatchAllExpenses>(),
        gh<_i796.GetExpensesByCategory>(),
        gh<_i611.GetExpensesByPaymentMethod>(),
        gh<_i242.GetExpensesByStatus>(),
        gh<_i449.GetExpensesByDateRange>(),
        gh<_i922.SearchExpenses>(),
        gh<_i962.CancelExpense>(),
        gh<_i526.GetTotalExpenses>(),
        gh<_i204.GetTotalExpensesByDateRange>(),
        gh<_i958.GetTotalByCategory>(),
        gh<_i1063.GetTotalByPaymentMethod>(),
        gh<_i811.CountExpenses>(),
        gh<_i361.CountExpensesByStatus>(),
      ),
    );
    gh.factory<_i59.StaffActivityLogsSource>(
      () => _i59.StaffActivityLogsSource(gh<_i499.StaffStore>()),
    );
    gh.factory<_i368.StaffPermissionsSource>(
      () => _i368.StaffPermissionsSource(gh<_i499.StaffStore>()),
    );
    gh.factory<_i416.StaffRolesSource>(
      () => _i416.StaffRolesSource(gh<_i499.StaffStore>()),
    );
    gh.factory<_i935.StaffUsersSource>(
      () => _i935.StaffUsersSource(gh<_i499.StaffStore>()),
    );
    gh.lazySingleton<_i992.AuthLocalDataSource>(
      () => _i992.AuthLocalDataSource(gh<_i499.StaffStore>()),
    );
    gh.lazySingleton<_i919.ProductStocksLocalDataSource>(
      () => _i929.ProductStocksLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i584.PurchaseOrderRepository>(
      () => _i1058.PurchaseOrderRepositoryImpl(
        gh<_i305.PurchaseOrdersLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i78.StockMovementCrudUseCases>(
      () =>
          _i78.StockMovementCrudUseCases(gh<_i866.StockMovementsRepository>()),
    );
    gh.lazySingleton<_i707.StockMovementQueryUseCases>(
      () => _i707.StockMovementQueryUseCases(
        gh<_i866.StockMovementsRepository>(),
      ),
    );
    gh.lazySingleton<_i445.StockMovementStatisticsUseCases>(
      () => _i445.StockMovementStatisticsUseCases(
        gh<_i866.StockMovementsRepository>(),
      ),
    );
    gh.lazySingleton<_i268.CustomerProfileRepository>(
      () => _i611.DriftCustomerProfile(gh<_i155.ProfileSource>()),
    );
    gh.lazySingleton<_i907.PurchaseReceiptRepository>(
      () => _i686.PurchaseReceiptRepositoryImpl(
        gh<_i595.PurchaseReceiptsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i122.PaymentMethodsRepository>(
      () => _i673.PaymentMethodsRepositoryImpl(
        gh<_i355.PaymentMethodsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i0.HomeRepository>(
      () => _i76.HomeRepositoryImpl(gh<_i299.HomeLocalDataSource>()),
    );
    gh.lazySingleton<_i899.ReturnsRepository>(
      () => _i253.ReturnsRepositoryImpl(gh<_i105.ReturnsLocalDataSource>()),
    );
    gh.lazySingleton<_i741.CustomerLocalDataSource>(
      () => _i269.CustomerLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i913.ReportsLocalDataSource>(
      () => _i621.ReportsLocalDataSourceImpl(gh<_i984.ReportsDao>()),
    );
    gh.lazySingleton<_i448.StockAdjustmentsLocalDataSource>(
      () => _i808.StockAdjustmentsLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i149.StoreCrudUseCases>(
      () => _i149.StoreCrudUseCases(gh<_i897.StoresRepository>()),
    );
    gh.lazySingleton<_i88.StoreQueryUseCases>(
      () => _i88.StoreQueryUseCases(gh<_i897.StoresRepository>()),
    );
    gh.lazySingleton<_i499.StoreStatisticsUseCases>(
      () => _i499.StoreStatisticsUseCases(gh<_i897.StoresRepository>()),
    );
    gh.lazySingleton<_i593.StoreWatchUseCases>(
      () => _i593.StoreWatchUseCases(gh<_i897.StoresRepository>()),
    );
    gh.lazySingleton<_i314.PriceListRepository>(
      () =>
          _i970.PriceListRepositoryImpl(gh<_i149.PriceListsLocalDataSource>()),
    );
    gh.lazySingleton<_i971.BrandLocalRepository>(
      () => _i947.BrandLocalRepositoryImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i558.WatchPriceLists>(
      () => _i558.WatchPriceLists(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.GetPriceLists>(
      () => _i558.GetPriceLists(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.GetActivePriceLists>(
      () => _i558.GetActivePriceLists(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.GetPriceListById>(
      () => _i558.GetPriceListById(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.GetPriceListByCode>(
      () => _i558.GetPriceListByCode(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.GetDefaultPriceList>(
      () => _i558.GetDefaultPriceList(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.GetPriceListsByCustomer>(
      () => _i558.GetPriceListsByCustomer(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.SearchPriceLists>(
      () => _i558.SearchPriceLists(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.CreatePriceList>(
      () => _i558.CreatePriceList(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.UpdatePriceList>(
      () => _i558.UpdatePriceList(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.SetDefaultPriceList>(
      () => _i558.SetDefaultPriceList(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.SetPriceListActive>(
      () => _i558.SetPriceListActive(gh<_i314.PriceListRepository>()),
    );
    gh.lazySingleton<_i558.DeletePriceList>(
      () => _i558.DeletePriceList(gh<_i314.PriceListRepository>()),
    );
    gh.factory<_i446.HistoryCubit>(
      () => _i446.HistoryCubit(gh<_i820.GetSalesHistory>()),
    );
    gh.lazySingleton<_i372.ShiftDirectory>(
      () => _i991.DriftShiftDirectory(gh<_i613.ShiftDirectorySource>()),
    );
    gh.lazySingleton<_i742.CatalogRepository>(
      () => _i423.CatalogRepositoryImpl(gh<_i859.CatalogSource>()),
    );
    gh.lazySingleton<_i247.AuditLogsLocalDataSource>(
      () => _i802.AuditLogsLocalDataSourceImpl(gh<_i259.AuditLogsDao>()),
    );
    gh.lazySingleton<_i483.CouponUsagesLocalDataSource>(
      () => _i185.CouponUsagesLocalDataSourceImpl(gh<_i479.CouponUsagesDao>()),
    );
    gh.lazySingleton<_i420.TaxesLocalDataSource>(
      () => _i326.TaxesLocalDataSourceImpl(gh<_i998.TaxesDao>()),
    );
    gh.lazySingleton<_i993.MenuPreferences>(
      () => _i993.MenuPreferences(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i719.CouponUsageRepository>(
      () => _i667.CouponUsageRepositoryImpl(
        gh<_i483.CouponUsagesLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i296.CashMovementsLocalDataSource>(
      () => _i1006.CashMovementsLocalDataSourceImpl(gh<_i50.AppDatabase>()),
    );
    gh.lazySingleton<_i265.EnqueueSyncOperation>(
      () => _i265.EnqueueSyncOperation(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.GetSyncQueue>(
      () => _i265.GetSyncQueue(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.WatchSyncQueue>(
      () => _i265.WatchSyncQueue(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.GetSyncQueueById>(
      () => _i265.GetSyncQueueById(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.GetPendingSyncOperations>(
      () => _i265.GetPendingSyncOperations(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.WatchPendingSyncCount>(
      () => _i265.WatchPendingSyncCount(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.ClaimNextSyncOperation>(
      () => _i265.ClaimNextSyncOperation(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.UpdateSyncOperationStatus>(
      () => _i265.UpdateSyncOperationStatus(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.MarkSyncOperationSynced>(
      () => _i265.MarkSyncOperationSynced(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.MarkSyncOperationFailed>(
      () => _i265.MarkSyncOperationFailed(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.RetrySyncOperation>(
      () => _i265.RetrySyncOperation(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.RecoverProcessingSyncOperations>(
      () => _i265.RecoverProcessingSyncOperations(
        gh<_i311.SyncQueueRepository>(),
      ),
    );
    gh.lazySingleton<_i265.DeleteSyncOperation>(
      () => _i265.DeleteSyncOperation(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.DeleteSyncedOperations>(
      () => _i265.DeleteSyncedOperations(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i265.GetSyncQueueCountByStatus>(
      () => _i265.GetSyncQueueCountByStatus(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i420.CustomerPaymentAllocationRepository>(
      () => _i379.CustomerPaymentAllocationRepositoryImpl(
        gh<_i109.CustomerPaymentAllocationsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i543.SupplierRepository>(
      () => _i645.SupplierRepositoryImpl(gh<_i992.SupplierLocalDataSource>()),
    );
    gh.lazySingleton<_i231.SaveProfile>(
      () => _i231.SaveProfile(gh<_i268.CustomerProfileRepository>()),
    );
    gh.lazySingleton<_i669.TerminalStoreSource>(
      () => _i669.TerminalStoreSource(gh<_i880.StoresDao>()),
    );
    gh.lazySingleton<_i414.PurchaseItemLocalRepository>(
      () => _i414.PurchaseItemLocalRepositoryImpl(gh<_i647.PurchaseItemsDao>()),
    );
    gh.lazySingleton<_i899.RegisterCouponUsage>(
      () => _i899.RegisterCouponUsage(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i899.ReverseCouponUsage>(
      () => _i899.ReverseCouponUsage(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i595.GetAllCouponUsages>(
      () => _i595.GetAllCouponUsages(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i595.GetCouponUsagesByCoupon>(
      () => _i595.GetCouponUsagesByCoupon(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i595.GetCouponUsagesBySale>(
      () => _i595.GetCouponUsagesBySale(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i595.GetCouponUsagesByCustomer>(
      () => _i595.GetCouponUsagesByCustomer(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i595.WatchCouponUsages>(
      () => _i595.WatchCouponUsages(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i595.GetCustomerCouponUsageCount>(
      () =>
          _i595.GetCustomerCouponUsageCount(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i595.GetTotalCouponUsageCount>(
      () => _i595.GetTotalCouponUsageCount(gh<_i719.CouponUsageRepository>()),
    );
    gh.lazySingleton<_i526.ConfirmPurchaseReceipt>(
      () => _i526.ConfirmPurchaseReceipt(gh<_i907.PurchaseReceiptRepository>()),
    );
    gh.lazySingleton<_i698.CreatePurchaseReceipt>(
      () => _i698.CreatePurchaseReceipt(gh<_i907.PurchaseReceiptRepository>()),
    );
    gh.lazySingleton<_i181.GetPurchaseReceiptById>(
      () => _i181.GetPurchaseReceiptById(gh<_i907.PurchaseReceiptRepository>()),
    );
    gh.lazySingleton<_i92.GetPurchaseReceipts>(
      () => _i92.GetPurchaseReceipts(gh<_i907.PurchaseReceiptRepository>()),
    );
    gh.lazySingleton<_i220.ReceivePurchaseItems>(
      () => _i220.ReceivePurchaseItems(gh<_i907.PurchaseReceiptRepository>()),
    );
    gh.lazySingleton<_i35.CashRegistersRepository>(
      () => _i122.CashRegistersRepositoryImpl(
        gh<_i825.CashRegistersLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i534.SupplierCrudUseCases>(
      () => _i534.SupplierCrudUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i534.SupplierQueryUseCases>(
      () => _i534.SupplierQueryUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i534.SupplierSearchUseCases>(
      () => _i534.SupplierSearchUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i534.SupplierClassificationUseCases>(
      () =>
          _i534.SupplierClassificationUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i534.SupplierFinancialUseCases>(
      () => _i534.SupplierFinancialUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i534.SupplierManagementUseCases>(
      () => _i534.SupplierManagementUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i534.SupplierStatisticsUseCases>(
      () => _i534.SupplierStatisticsUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i534.SupplierValidationUseCases>(
      () => _i534.SupplierValidationUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i825.CategoryLocalDataSource>(
      () => _i570.CategoryLocalDataSourceImpl(dao: gh<_i50.CategoriesDao>()),
    );
    gh.lazySingleton<_i434.SalesRepository>(
      () => _i779.SalesRepositoryImpl(gh<_i430.SalesLocalDataSource>()),
    );
    gh.lazySingleton<_i850.PosTerminalsLocalDataSource>(
      () => _i807.PosTerminalsLocalDataSourceImpl(gh<_i53.PosTerminalsDao>()),
    );
    gh.lazySingleton<_i131.JournalEntryLineRepository>(
      () => _i48.JournalEntryLineRepositoryImpl(
        gh<_i449.JournalEntryLineLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i463.DeleteSaleTaxes>(
      () => _i463.DeleteSaleTaxes(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i97.GetSaleTaxById>(
      () => _i97.GetSaleTaxById(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i622.GetSaleTaxes>(
      () => _i622.GetSaleTaxes(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i783.GetSaleTaxesByProduct>(
      () => _i783.GetSaleTaxesByProduct(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i56.GetTotalSaleTax>(
      () => _i56.GetTotalSaleTax(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i445.InsertManySaleTaxes>(
      () => _i445.InsertManySaleTaxes(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i610.InsertSaleTax>(
      () => _i610.InsertSaleTax(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i989.ReplaceSaleTaxes>(
      () => _i989.ReplaceSaleTaxes(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i986.WatchSaleTaxes>(
      () => _i986.WatchSaleTaxes(gh<_i211.SaleTaxRepository>()),
    );
    gh.lazySingleton<_i379.DiscountRuleRepository>(
      () => _i964.DiscountRuleRepositoryImpl(
        gh<_i682.DiscountRuleLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i68.StockTransfersRepository>(
      () => _i246.StockTransfersRepositoryImpl(
        gh<_i971.StockTransfersLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i756.ProductTaxesRepository>(
      () => _i690.ProductTaxesRepositoryImpl(
        gh<_i476.ProductTaxesLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i401.CreateStockTransferUseCase>(
      () =>
          _i401.CreateStockTransferUseCase(gh<_i68.StockTransfersRepository>()),
    );
    gh.lazySingleton<_i401.AddStockTransferItemUseCase>(
      () => _i401.AddStockTransferItemUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i401.UpdateStockTransferItemUseCase>(
      () => _i401.UpdateStockTransferItemUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i401.RemoveStockTransferItemUseCase>(
      () => _i401.RemoveStockTransferItemUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i401.DeleteDraftStockTransferUseCase>(
      () => _i401.DeleteDraftStockTransferUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.GetAllStockTransfersUseCase>(
      () => _i552.GetAllStockTransfersUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.GetStockTransferByIdUseCase>(
      () => _i552.GetStockTransferByIdUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.GetStockTransferByNumberUseCase>(
      () => _i552.GetStockTransferByNumberUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.GetStockTransferItemsUseCase>(
      () => _i552.GetStockTransferItemsUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.GetStockTransfersByStatusUseCase>(
      () => _i552.GetStockTransfersByStatusUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.GetStockTransfersByStoreUseCase>(
      () => _i552.GetStockTransfersByStoreUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.WatchAllStockTransfersUseCase>(
      () => _i552.WatchAllStockTransfersUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.WatchStockTransfersByStatusUseCase>(
      () => _i552.WatchStockTransfersByStatusUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i552.WatchStockTransferItemsUseCase>(
      () => _i552.WatchStockTransferItemsUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i1009.CountStockTransfersUseCase>(
      () => _i1009.CountStockTransfersUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i1009.CountStockTransfersByStatusUseCase>(
      () => _i1009.CountStockTransfersByStatusUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i193.ApproveStockTransferUseCase>(
      () => _i193.ApproveStockTransferUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i193.ShipStockTransferUseCase>(
      () => _i193.ShipStockTransferUseCase(gh<_i68.StockTransfersRepository>()),
    );
    gh.lazySingleton<_i193.ReceiveStockTransferItemUseCase>(
      () => _i193.ReceiveStockTransferItemUseCase(
        gh<_i68.StockTransfersRepository>(),
      ),
    );
    gh.lazySingleton<_i193.CancelStockTransferUseCase>(
      () =>
          _i193.CancelStockTransferUseCase(gh<_i68.StockTransfersRepository>()),
    );
    gh.lazySingleton<_i609.SystemRepository>(
      () => _i107.SystemRepositoryImpl(gh<_i311.SyncQueueRepository>()),
    );
    gh.lazySingleton<_i874.CustomerRepository>(
      () => _i866.CustomersRepositoryImpl(gh<_i741.CustomerLocalDataSource>()),
    );
    gh.lazySingleton<_i120.AnalyticsSource>(
      () => _i120.AnalyticsSource(
        gh<_i50.AppDatabase>(),
        gh<_i913.ReportsLocalDataSource>(),
      ),
    );
    gh.factory<_i469.DeletePurchaseOrderItem>(
      () => _i469.DeletePurchaseOrderItem(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i1054.InsertPurchaseOrder>(
      () => _i1054.InsertPurchaseOrder(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i1054.UpdatePurchaseOrder>(
      () => _i1054.UpdatePurchaseOrder(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i1054.DeletePurchaseOrder>(
      () => _i1054.DeletePurchaseOrder(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i1054.GetPurchaseOrderById>(
      () => _i1054.GetPurchaseOrderById(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i1054.GetAllPurchaseOrders>(
      () => _i1054.GetAllPurchaseOrders(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i1054.WatchAllPurchaseOrders>(
      () => _i1054.WatchAllPurchaseOrders(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i469.GetPurchaseOrderItems>(
      () => _i469.GetPurchaseOrderItems(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i469.WatchPurchaseOrderItems>(
      () => _i469.WatchPurchaseOrderItems(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i469.UpdatePurchaseOrderItem>(
      () => _i469.UpdatePurchaseOrderItem(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i469.DeletePurchaseOrderItems>(
      () => _i469.DeletePurchaseOrderItems(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i62.GetPurchaseOrdersBySupplier>(
      () =>
          _i62.GetPurchaseOrdersBySupplier(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i62.WatchPurchaseOrdersBySupplier>(
      () => _i62.WatchPurchaseOrdersBySupplier(
        gh<_i584.PurchaseOrderRepository>(),
      ),
    );
    gh.lazySingleton<_i62.GetPurchaseOrdersByStatus>(
      () => _i62.GetPurchaseOrdersByStatus(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i208.GetPurchaseOrderItemsCount>(
      () =>
          _i208.GetPurchaseOrderItemsCount(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i208.GetPurchaseOrderItemsTotal>(
      () =>
          _i208.GetPurchaseOrderItemsTotal(gh<_i584.PurchaseOrderRepository>()),
    );
    gh.lazySingleton<_i167.CreatePaymentMethod>(
      () => _i167.CreatePaymentMethod(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.UpdatePaymentMethod>(
      () => _i167.UpdatePaymentMethod(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.GetAllPaymentMethods>(
      () => _i167.GetAllPaymentMethods(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.GetPaymentMethodById>(
      () => _i167.GetPaymentMethodById(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.GetDefaultPaymentMethod>(
      () => _i167.GetDefaultPaymentMethod(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.WatchAllPaymentMethods>(
      () => _i167.WatchAllPaymentMethods(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.WatchActivePaymentMethods>(
      () =>
          _i167.WatchActivePaymentMethods(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.SearchPaymentMethods>(
      () => _i167.SearchPaymentMethods(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.SetDefaultPaymentMethod>(
      () => _i167.SetDefaultPaymentMethod(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.ActivatePaymentMethod>(
      () => _i167.ActivatePaymentMethod(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.DeactivatePaymentMethod>(
      () => _i167.DeactivatePaymentMethod(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.DeletePaymentMethod>(
      () => _i167.DeletePaymentMethod(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.IsPaymentMethodCodeExists>(
      () =>
          _i167.IsPaymentMethodCodeExists(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i167.CountPaymentMethods>(
      () => _i167.CountPaymentMethods(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i332.DeleteDiscountRule>(
      () => _i332.DeleteDiscountRule(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i816.GetActiveDiscountRules>(
      () => _i816.GetActiveDiscountRules(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i639.GetDiscountRuleByCode>(
      () => _i639.GetDiscountRuleByCode(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i1067.GetDiscountRuleById>(
      () => _i1067.GetDiscountRuleById(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i80.GetDiscountRules>(
      () => _i80.GetDiscountRules(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i321.GetDiscountRulesByProduct>(
      () => _i321.GetDiscountRulesByProduct(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i80.InsertDiscountRule>(
      () => _i80.InsertDiscountRule(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i340.SearchDiscountRules>(
      () => _i340.SearchDiscountRules(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i522.SetDiscountRuleActive>(
      () => _i522.SetDiscountRuleActive(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i82.UpdateDiscountRule>(
      () => _i82.UpdateDiscountRule(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i17.WatchActiveDiscountRules>(
      () => _i17.WatchActiveDiscountRules(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i843.WatchDiscountRules>(
      () => _i843.WatchDiscountRules(gh<_i379.DiscountRuleRepository>()),
    );
    gh.lazySingleton<_i718.ExpenseCategoryRepository>(
      () => _i906.ExpenseCategoryRepositoryImpl(
        gh<_i410.ExpenseCategoryLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i226.ProductBarcodeRepository>(
      () => _i678.ProductBarcodeRepositoryImpl(
        gh<_i899.ProductBarcodesLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i388.PosHeldSalesRepository>(
      () => _i736.PosHeldSalesRepositoryImpl(
        gh<_i678.PosHeldSalesLocalDataSource>(),
      ),
    );
    gh.factory<_i12.StoresBloc>(
      () => _i12.StoresBloc(
        gh<_i149.StoreCrudUseCases>(),
        gh<_i88.StoreQueryUseCases>(),
        gh<_i593.StoreWatchUseCases>(),
        gh<_i499.StoreStatisticsUseCases>(),
      ),
    );
    gh.lazySingleton<_i814.NumberSequencesRepository>(
      () => _i337.NumberSequencesRepositoryImpl(
        gh<_i383.NumberSequencesLocalDataSource>(),
      ),
    );
    gh.factory<_i437.GenerateSequenceNumber>(
      () => _i437.GenerateSequenceNumber(gh<_i814.NumberSequencesRepository>()),
    );
    gh.lazySingleton<_i3.CustomerTransactionsUseCases>(
      () => _i3.CustomerTransactionsUseCases(
        gh<_i900.CustomerTransactionRepository>(),
      ),
    );
    gh.lazySingleton<_i302.CreateExpenseCategory>(
      () => _i302.CreateExpenseCategory(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.UpdateExpenseCategory>(
      () => _i302.UpdateExpenseCategory(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.DeleteExpenseCategory>(
      () => _i302.DeleteExpenseCategory(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.GetExpenseCategoryById>(
      () => _i302.GetExpenseCategoryById(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.GetAllExpenseCategories>(
      () =>
          _i302.GetAllExpenseCategories(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.GetActiveExpenseCategories>(
      () => _i302.GetActiveExpenseCategories(
        gh<_i718.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i302.GetParentExpenseCategories>(
      () => _i302.GetParentExpenseCategories(
        gh<_i718.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i302.GetChildExpenseCategories>(
      () => _i302.GetChildExpenseCategories(
        gh<_i718.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i302.WatchExpenseCategories>(
      () => _i302.WatchExpenseCategories(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.WatchActiveExpenseCategories>(
      () => _i302.WatchActiveExpenseCategories(
        gh<_i718.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i302.WatchChildExpenseCategories>(
      () => _i302.WatchChildExpenseCategories(
        gh<_i718.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i302.SearchExpenseCategories>(
      () =>
          _i302.SearchExpenseCategories(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.IsExpenseCategoryCodeExists>(
      () => _i302.IsExpenseCategoryCodeExists(
        gh<_i718.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i302.ActivateExpenseCategory>(
      () =>
          _i302.ActivateExpenseCategory(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i302.DeactivateExpenseCategory>(
      () => _i302.DeactivateExpenseCategory(
        gh<_i718.ExpenseCategoryRepository>(),
      ),
    );
    gh.lazySingleton<_i302.CountExpenseCategories>(
      () => _i302.CountExpenseCategories(gh<_i718.ExpenseCategoryRepository>()),
    );
    gh.lazySingleton<_i341.AddReturnItem>(
      () => _i341.AddReturnItem(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i341.UpdateReturnItem>(
      () => _i341.UpdateReturnItem(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i341.DeleteReturnItem>(
      () => _i341.DeleteReturnItem(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i341.DeleteReturnItems>(
      () => _i341.DeleteReturnItems(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetAllReturnItems>(
      () => _i344.GetAllReturnItems(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnItemById>(
      () => _i344.GetReturnItemById(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnItemsByReturnId>(
      () => _i344.GetReturnItemsByReturnId(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.WatchReturnItems>(
      () => _i344.WatchReturnItems(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnItemsByProductId>(
      () => _i344.GetReturnItemsByProductId(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnItemsBySaleItemId>(
      () => _i344.GetReturnItemsBySaleItemId(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetPreviouslyReturnedQuantity>(
      () => _i344.GetPreviouslyReturnedQuantity(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetAvailableReturnQuantity>(
      () => _i344.GetAvailableReturnQuantity(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnItemsCount>(
      () => _i344.GetReturnItemsCount(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnTotalQuantity>(
      () => _i344.GetReturnTotalQuantity(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnTotalBaseQuantity>(
      () => _i344.GetReturnTotalBaseQuantity(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i344.GetReturnItemsTotalAmount>(
      () => _i344.GetReturnItemsTotalAmount(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i968.CreateReturn>(
      () => _i968.CreateReturn(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i968.DeleteDraftReturn>(
      () => _i968.DeleteDraftReturn(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i968.UpdateReturnNotes>(
      () => _i968.UpdateReturnNotes(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.GetAllReturns>(
      () => _i955.GetAllReturns(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.WatchAllReturns>(
      () => _i955.WatchAllReturns(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.GetReturnById>(
      () => _i955.GetReturnById(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.WatchReturnById>(
      () => _i955.WatchReturnById(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.GetReturnsBySaleId>(
      () => _i955.GetReturnsBySaleId(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.WatchReturnsBySaleId>(
      () => _i955.WatchReturnsBySaleId(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.GetReturnsByStatus>(
      () => _i955.GetReturnsByStatus(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.GetReturnByNumber>(
      () => _i955.GetReturnByNumber(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.GetReturnsCount>(
      () => _i955.GetReturnsCount(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i955.GetTotalReturnedAmount>(
      () => _i955.GetTotalReturnedAmount(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i822.RecalculateReturn>(
      () => _i822.RecalculateReturn(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i822.ConfirmReturn>(
      () => _i822.ConfirmReturn(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i822.CancelReturn>(
      () => _i822.CancelReturn(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i822.RecordRefund>(
      () => _i822.RecordRefund(gh<_i899.ReturnsRepository>()),
    );
    gh.lazySingleton<_i822.DraftInvoiceReturn>(
      () => _i822.DraftInvoiceReturn(gh<_i899.ReturnsRepository>()),
    );
    gh.factory<_i200.PurchasePaymentBloc>(
      () => _i200.PurchasePaymentBloc(
        gh<_i645.PurchasePaymentCrudUseCases>(),
        gh<_i334.PurchasePaymentQueryUseCases>(),
        gh<_i857.PurchasePaymentStatisticsUseCases>(),
      ),
    );
    gh.lazySingleton<_i201.TerminalDeviceSource>(
      () => _i527.SystemTerminalDevice(gh<_i1.PosInstallation>()),
    );
    gh.lazySingleton<_i747.AddSalePayment>(
      () => _i747.AddSalePayment(gh<_i434.SalesRepository>()),
    );
    gh.lazySingleton<_i934.CancelSale>(
      () => _i934.CancelSale(gh<_i434.SalesRepository>()),
    );
    gh.lazySingleton<_i102.CreateSale>(
      () => _i102.CreateSale(gh<_i434.SalesRepository>()),
    );
    gh.lazySingleton<_i276.GetAllSales>(
      () => _i276.GetAllSales(gh<_i434.SalesRepository>()),
    );
    gh.lazySingleton<_i294.GetSaleById>(
      () => _i294.GetSaleById(gh<_i434.SalesRepository>()),
    );
    gh.lazySingleton<_i465.LoadCounterCatalog>(
      () => _i465.LoadCounterCatalog(gh<_i1.CounterCatalog>()),
    );
    gh.factory<_i179.StockMovementsBloc>(
      () => _i179.StockMovementsBloc(
        gh<_i78.StockMovementCrudUseCases>(),
        gh<_i707.StockMovementQueryUseCases>(),
        gh<_i445.StockMovementStatisticsUseCases>(),
      ),
    );
    gh.factory<_i619.CustomerEditorBloc>(
      () => _i619.CustomerEditorBloc(gh<_i231.SaveProfile>()),
    );
    gh.lazySingleton<_i56.ProductUnitRepository>(
      () => _i1037.ProductUnitRepositoryImpl(
        gh<_i187.ProductUnitLocalRepository>(),
      ),
    );
    gh.factory<_i822.ReturnItemsBloc>(
      () => _i822.ReturnItemsBloc(
        gh<_i341.AddReturnItem>(),
        gh<_i341.UpdateReturnItem>(),
        gh<_i341.DeleteReturnItem>(),
        gh<_i341.DeleteReturnItems>(),
        gh<_i344.GetAllReturnItems>(),
        gh<_i344.GetReturnItemById>(),
        gh<_i344.GetReturnItemsByReturnId>(),
        gh<_i344.WatchReturnItems>(),
        gh<_i344.GetReturnItemsByProductId>(),
        gh<_i344.GetReturnItemsBySaleItemId>(),
        gh<_i344.GetPreviouslyReturnedQuantity>(),
        gh<_i344.GetAvailableReturnQuantity>(),
        gh<_i344.GetReturnItemsCount>(),
        gh<_i344.GetReturnTotalQuantity>(),
        gh<_i344.GetReturnTotalBaseQuantity>(),
        gh<_i344.GetReturnItemsTotalAmount>(),
      ),
    );
    gh.factory<_i791.CreateRegisterUseCase>(
      () => _i791.CreateRegisterUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.factory<_i1027.DeleteRegisterUseCase>(
      () => _i1027.DeleteRegisterUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.factory<_i678.GetAllRegistersUseCase>(
      () => _i678.GetAllRegistersUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.factory<_i207.GetRegisterByIdUseCase>(
      () => _i207.GetRegisterByIdUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.factory<_i344.SetDefaultRegisterUseCase>(
      () => _i344.SetDefaultRegisterUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.factory<_i939.SetRegisterActiveUseCase>(
      () => _i939.SetRegisterActiveUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.factory<_i844.UpdateRegisterUseCase>(
      () => _i844.UpdateRegisterUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.factory<_i520.WatchRegistersUseCase>(
      () => _i520.WatchRegistersUseCase(gh<_i35.CashRegistersRepository>()),
    );
    gh.lazySingleton<_i266.BrandRepository>(
      () => _i631.BrandRepositoryImpl(gh<_i971.BrandLocalRepository>()),
    );
    gh.lazySingleton<_i350.SyncLogsRepository>(
      () => _i831.SyncLogsRepositoryImpl(gh<_i882.SyncLogsLocalDataSource>()),
    );
    gh.lazySingleton<_i123.ProductImageRepository>(
      () => _i418.ProductImageRepositoryImpl(
        gh<_i448.ProductImageLocalRepository>(),
      ),
    );
    gh.lazySingleton<_i979.BackupRepository>(
      () => _i143.BackupRepositoryImpl(
        gh<_i85.GoogleAuthDataSource>(),
        gh<_i958.GoogleDriveDataSource>(),
        gh<_i44.LocalBackupDataSource>(),
        gh<_i461.BackupDatabaseSource>(),
      ),
    );
    gh.factory<_i4.StockTransfersBloc>(
      () => _i4.StockTransfersBloc(
        createTransfer: gh<_i401.CreateStockTransferUseCase>(),
        addItem: gh<_i401.AddStockTransferItemUseCase>(),
        updateItem: gh<_i401.UpdateStockTransferItemUseCase>(),
        removeItem: gh<_i401.RemoveStockTransferItemUseCase>(),
        deleteDraft: gh<_i401.DeleteDraftStockTransferUseCase>(),
        approveTransfer: gh<_i193.ApproveStockTransferUseCase>(),
        shipTransfer: gh<_i193.ShipStockTransferUseCase>(),
        receiveItem: gh<_i193.ReceiveStockTransferItemUseCase>(),
        cancelTransfer: gh<_i193.CancelStockTransferUseCase>(),
        getAll: gh<_i552.GetAllStockTransfersUseCase>(),
        getById: gh<_i552.GetStockTransferByIdUseCase>(),
        getByNumber: gh<_i552.GetStockTransferByNumberUseCase>(),
        getItems: gh<_i552.GetStockTransferItemsUseCase>(),
        getByStatus: gh<_i552.GetStockTransfersByStatusUseCase>(),
        getByStore: gh<_i552.GetStockTransfersByStoreUseCase>(),
        watchAll: gh<_i552.WatchAllStockTransfersUseCase>(),
        watchByStatus: gh<_i552.WatchStockTransfersByStatusUseCase>(),
        watchItems: gh<_i552.WatchStockTransferItemsUseCase>(),
        countAll: gh<_i1009.CountStockTransfersUseCase>(),
        countByStatus: gh<_i1009.CountStockTransfersByStatusUseCase>(),
      ),
    );
    gh.lazySingleton<_i920.CashierShiftsLocalDataSource>(
      () => _i328.CashierShiftsLocalDataSourceImpl(
        gh<_i62.CashierShiftsDao>(),
        gh<_i1.PosInstallation>(),
      ),
    );
    gh.lazySingleton<_i923.WatchPaymentMethods>(
      () => _i923.WatchPaymentMethods(gh<_i122.PaymentMethodsRepository>()),
    );
    gh.lazySingleton<_i275.SupplierTransactionsUseCases>(
      () => _i275.SupplierTransactionsUseCases(
        gh<_i542.SupplierTransactionRepository>(),
      ),
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i153.AuthRepositoryImpl(gh<_i992.AuthLocalDataSource>()),
    );
    gh.lazySingleton<_i228.CategoryRepository>(
      () => _i221.CategoryRepositoryImpl(
        localDataSource: gh<_i825.CategoryLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i713.AccountRepository>(
      () => _i842.AccountRepositoryImpl(gh<_i520.AccountLocalDataSource>()),
    );
    gh.lazySingleton<_i394.ProductStocksRepository>(
      () => _i690.ProductStocksRepositoryImpl(
        gh<_i919.ProductStocksLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i10.AnalyticsRepository>(
      () => _i74.AnalyticsRepositoryImpl(gh<_i120.AnalyticsSource>()),
    );
    gh.lazySingleton<_i474.AllocateCustomerPayment>(
      () => _i474.AllocateCustomerPayment(
        gh<_i420.CustomerPaymentAllocationRepository>(),
      ),
    );
    gh.lazySingleton<_i119.DeleteCustomerPaymentAllocation>(
      () => _i119.DeleteCustomerPaymentAllocation(
        gh<_i420.CustomerPaymentAllocationRepository>(),
      ),
    );
    gh.lazySingleton<_i710.GetAllocationsByPayment>(
      () => _i710.GetAllocationsByPayment(
        gh<_i420.CustomerPaymentAllocationRepository>(),
      ),
    );
    gh.lazySingleton<_i637.GetAllocationsBySale>(
      () => _i637.GetAllocationsBySale(
        gh<_i420.CustomerPaymentAllocationRepository>(),
      ),
    );
    gh.lazySingleton<_i116.WatchAllocationsByPayment>(
      () => _i116.WatchAllocationsByPayment(
        gh<_i420.CustomerPaymentAllocationRepository>(),
      ),
    );
    gh.lazySingleton<_i811.StaffPermissionsRepository>(
      () => _i488.StaffPermissionsRepositoryImpl(
        gh<_i368.StaffPermissionsSource>(),
      ),
    );
    gh.factory<_i674.CashRegistersBloc>(
      () => _i674.CashRegistersBloc(
        gh<_i678.GetAllRegistersUseCase>(),
        gh<_i520.WatchRegistersUseCase>(),
        gh<_i207.GetRegisterByIdUseCase>(),
        gh<_i791.CreateRegisterUseCase>(),
        gh<_i844.UpdateRegisterUseCase>(),
        gh<_i939.SetRegisterActiveUseCase>(),
        gh<_i344.SetDefaultRegisterUseCase>(),
        gh<_i1027.DeleteRegisterUseCase>(),
      ),
    );
    gh.lazySingleton<_i37.StaffGate>(
      () => _i37.StaffGate(gh<_i499.StaffStore>()),
    );
    gh.lazySingleton<_i434.PriceListItemRepository>(
      () => _i119.PriceListItemRepositoryImpl(
        gh<_i566.PriceListItemsLocalDataSource>(),
      ),
    );
    gh.factory<_i585.CounterCatalogCubit>(
      () => _i585.CounterCatalogCubit(gh<_i465.LoadCounterCatalog>()),
    );
    gh.lazySingleton<_i476.StaffUsersRepository>(
      () => _i804.StaffUsersRepositoryImpl(gh<_i935.StaffUsersSource>()),
    );
    gh.lazySingleton<_i996.PosSettingsRepository>(
      () => _i358.PosSettingsRepositoryImpl(
        localDataSource: gh<_i993.PosSettingsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i110.CreateCoupon>(
      () => _i110.CreateCoupon(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i110.UpdateCoupon>(
      () => _i110.UpdateCoupon(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i110.SetCouponActive>(
      () => _i110.SetCouponActive(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i110.DeleteCoupon>(
      () => _i110.DeleteCoupon(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i169.GetAllCoupons>(
      () => _i169.GetAllCoupons(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i169.WatchAllCoupons>(
      () => _i169.WatchAllCoupons(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i169.GetCouponById>(
      () => _i169.GetCouponById(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i169.GetCouponByCode>(
      () => _i169.GetCouponByCode(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i169.GetActiveCoupons>(
      () => _i169.GetActiveCoupons(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i169.ValidateCoupon>(
      () => _i169.ValidateCoupon(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i169.SearchCoupons>(
      () => _i169.SearchCoupons(gh<_i442.CouponRepository>()),
    );
    gh.lazySingleton<_i56.ReadShiftDirectory>(
      () => _i56.ReadShiftDirectory(gh<_i372.ShiftDirectory>()),
    );
    gh.factory<_i456.ReturnEditorBloc>(
      () => _i456.ReturnEditorBloc(gh<_i822.DraftInvoiceReturn>()),
    );
    gh.lazySingleton<_i127.DeviceRegistrationsRepository>(
      () => _i244.DeviceRegistrationsRepositoryImpl(
        gh<_i423.DeviceRegistrationsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i502.DeleteCustomerUseCase>(
      () => _i502.DeleteCustomerUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i50.GetCustomerByIdUseCase>(
      () => _i50.GetCustomerByIdUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i925.InsertCustomerUseCase>(
      () => _i925.InsertCustomerUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i684.SearchCustomersUseCase>(
      () => _i684.SearchCustomersUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i503.ToggleCustomerStatusUseCase>(
      () => _i503.ToggleCustomerStatusUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i445.UpdateCustomerUseCase>(
      () => _i445.UpdateCustomerUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i996.WatchCustomersUseCase>(
      () => _i996.WatchCustomersUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i727.AuditLogsRepository>(
      () => _i483.AuditLogsRepositoryImpl(gh<_i247.AuditLogsLocalDataSource>()),
    );
    gh.lazySingleton<_i1068.CouponUsagesBloc>(
      () => _i1068.CouponUsagesBloc(
        gh<_i595.GetAllCouponUsages>(),
        gh<_i595.GetCouponUsagesByCoupon>(),
        gh<_i595.GetCouponUsagesBySale>(),
        gh<_i595.GetCouponUsagesByCustomer>(),
        gh<_i595.WatchCouponUsages>(),
        gh<_i595.GetCustomerCouponUsageCount>(),
        gh<_i595.GetTotalCouponUsageCount>(),
        gh<_i899.RegisterCouponUsage>(),
        gh<_i899.ReverseCouponUsage>(),
      ),
    );
    gh.factory<_i858.CheckoutBloc>(
      () => _i858.CheckoutBloc(gh<_i40.CounterCheckout>()),
    );
    gh.factory<_i283.PurchaseOrderBloc>(
      () => _i283.PurchaseOrderBloc(
        insertOrder: gh<_i1054.InsertPurchaseOrder>(),
        updateOrder: gh<_i1054.UpdatePurchaseOrder>(),
        deleteOrder: gh<_i1054.DeletePurchaseOrder>(),
        getOrderById: gh<_i1054.GetPurchaseOrderById>(),
        getAllOrders: gh<_i1054.GetAllPurchaseOrders>(),
        watchAllOrders: gh<_i1054.WatchAllPurchaseOrders>(),
        getBySupplier: gh<_i62.GetPurchaseOrdersBySupplier>(),
        watchBySupplier: gh<_i62.WatchPurchaseOrdersBySupplier>(),
        getByStatus: gh<_i62.GetPurchaseOrdersByStatus>(),
        getItems: gh<_i469.GetPurchaseOrderItems>(),
        watchItems: gh<_i469.WatchPurchaseOrderItems>(),
        updateItem: gh<_i469.UpdatePurchaseOrderItem>(),
        deleteItem: gh<_i469.DeletePurchaseOrderItem>(),
        deleteItems: gh<_i469.DeletePurchaseOrderItems>(),
        getItemsCount: gh<_i208.GetPurchaseOrderItemsCount>(),
        getItemsTotal: gh<_i208.GetPurchaseOrderItemsTotal>(),
      ),
    );
    gh.factory<_i748.BuyEditorBloc>(
      () => _i748.BuyEditorBloc(
        gh<_i534.SupplierQueryUseCases>(),
        gh<_i1054.GetPurchaseOrderById>(),
        gh<_i1054.InsertPurchaseOrder>(),
        gh<_i1054.UpdatePurchaseOrder>(),
      ),
    );
    gh.lazySingleton<_i1006.LicenseValidator>(
      () => _i1006.LicenseValidator(
        gh<_i453.LicenseSignatureVerifier>(),
        gh<_i958.TrustedClockService>(),
      ),
    );
    gh.lazySingleton<_i820.MenuRepository>(
      () => _i614.MenuRepositoryImpl(gh<_i993.MenuPreferences>()),
    );
    gh.factory<_i636.CustomerPaymentAllocationsBloc>(
      () => _i636.CustomerPaymentAllocationsBloc(
        gh<_i474.AllocateCustomerPayment>(),
        gh<_i710.GetAllocationsByPayment>(),
        gh<_i637.GetAllocationsBySale>(),
        gh<_i116.WatchAllocationsByPayment>(),
        gh<_i119.DeleteCustomerPaymentAllocation>(),
      ),
    );
    gh.lazySingleton<_i850.InsertJournalEntryLine>(
      () =>
          _i850.InsertJournalEntryLine(gh<_i131.JournalEntryLineRepository>()),
    );
    gh.lazySingleton<_i850.InsertJournalEntryLines>(
      () =>
          _i850.InsertJournalEntryLines(gh<_i131.JournalEntryLineRepository>()),
    );
    gh.lazySingleton<_i850.GetJournalEntryLines>(
      () => _i850.GetJournalEntryLines(gh<_i131.JournalEntryLineRepository>()),
    );
    gh.lazySingleton<_i850.WatchJournalEntryLines>(
      () =>
          _i850.WatchJournalEntryLines(gh<_i131.JournalEntryLineRepository>()),
    );
    gh.lazySingleton<_i850.DeleteJournalEntryLines>(
      () =>
          _i850.DeleteJournalEntryLines(gh<_i131.JournalEntryLineRepository>()),
    );
    gh.lazySingleton<_i850.GetJournalEntryTotalDebit>(
      () => _i850.GetJournalEntryTotalDebit(
        gh<_i131.JournalEntryLineRepository>(),
      ),
    );
    gh.lazySingleton<_i850.GetJournalEntryTotalCredit>(
      () => _i850.GetJournalEntryTotalCredit(
        gh<_i131.JournalEntryLineRepository>(),
      ),
    );
    gh.lazySingleton<_i266.CashMovementsRepository>(
      () => _i574.CashMovementsRepositoryImpl(
        gh<_i296.CashMovementsLocalDataSource>(),
      ),
    );
    gh.factory<_i126.SaleTaxesBloc>(
      () => _i126.SaleTaxesBloc(
        gh<_i622.GetSaleTaxes>(),
        gh<_i986.WatchSaleTaxes>(),
        gh<_i97.GetSaleTaxById>(),
        gh<_i783.GetSaleTaxesByProduct>(),
        gh<_i56.GetTotalSaleTax>(),
        gh<_i610.InsertSaleTax>(),
        gh<_i445.InsertManySaleTaxes>(),
        gh<_i989.ReplaceSaleTaxes>(),
        gh<_i463.DeleteSaleTaxes>(),
      ),
    );
    gh.factory<_i756.JournalEntryLinesBloc>(
      () => _i756.JournalEntryLinesBloc(
        gh<_i850.GetJournalEntryLines>(),
        gh<_i850.WatchJournalEntryLines>(),
        gh<_i850.InsertJournalEntryLine>(),
        gh<_i850.InsertJournalEntryLines>(),
        gh<_i850.DeleteJournalEntryLines>(),
        gh<_i850.GetJournalEntryTotalDebit>(),
        gh<_i850.GetJournalEntryTotalCredit>(),
      ),
    );
    gh.lazySingleton<_i517.DeleteProductBarcodeUseCase>(
      () => _i517.DeleteProductBarcodeUseCase(
        gh<_i226.ProductBarcodeRepository>(),
      ),
    );
    gh.lazySingleton<_i759.GetBarcodeUseCase>(
      () => _i759.GetBarcodeUseCase(gh<_i226.ProductBarcodeRepository>()),
    );
    gh.lazySingleton<_i869.GetProductBarcodesUseCase>(
      () =>
          _i869.GetProductBarcodesUseCase(gh<_i226.ProductBarcodeRepository>()),
    );
    gh.lazySingleton<_i155.InsertProductBarcodeUseCase>(
      () => _i155.InsertProductBarcodeUseCase(
        gh<_i226.ProductBarcodeRepository>(),
      ),
    );
    gh.lazySingleton<_i476.SetDefaultBarcodeUseCase>(
      () =>
          _i476.SetDefaultBarcodeUseCase(gh<_i226.ProductBarcodeRepository>()),
    );
    gh.lazySingleton<_i804.ToggleProductBarcodeUseCase>(
      () => _i804.ToggleProductBarcodeUseCase(
        gh<_i226.ProductBarcodeRepository>(),
      ),
    );
    gh.lazySingleton<_i379.UpdateProductBarcodeUseCase>(
      () => _i379.UpdateProductBarcodeUseCase(
        gh<_i226.ProductBarcodeRepository>(),
      ),
    );
    gh.lazySingleton<_i475.WatchProductBarcodesUseCase>(
      () => _i475.WatchProductBarcodesUseCase(
        gh<_i226.ProductBarcodeRepository>(),
      ),
    );
    gh.lazySingleton<_i478.TaxesRepository>(
      () => _i607.TaxesRepositoryImpl(gh<_i420.TaxesLocalDataSource>()),
    );
    gh.lazySingleton<_i871.GetHomeDashboardUseCase>(
      () => _i871.GetHomeDashboardUseCase(gh<_i0.HomeRepository>()),
    );
    gh.lazySingleton<_i908.CouponsBloc>(
      () => _i908.CouponsBloc(
        gh<_i169.GetAllCoupons>(),
        gh<_i169.WatchAllCoupons>(),
        gh<_i169.GetCouponById>(),
        gh<_i169.GetCouponByCode>(),
        gh<_i169.GetActiveCoupons>(),
        gh<_i169.ValidateCoupon>(),
        gh<_i169.SearchCoupons>(),
        gh<_i110.CreateCoupon>(),
        gh<_i110.UpdateCoupon>(),
        gh<_i110.SetCouponActive>(),
        gh<_i110.DeleteCoupon>(),
      ),
    );
    gh.lazySingleton<_i776.JournalEntryRepository>(
      () => _i639.JournalEntryRepositoryImpl(
        gh<_i412.JournalEntryLocalDataSource>(),
      ),
    );
    gh.factory<_i732.ReturnsBloc>(
      () => _i732.ReturnsBloc(
        gh<_i822.DraftInvoiceReturn>(),
        gh<_i968.CreateReturn>(),
        gh<_i968.DeleteDraftReturn>(),
        gh<_i968.UpdateReturnNotes>(),
        gh<_i955.GetAllReturns>(),
        gh<_i955.WatchAllReturns>(),
        gh<_i955.GetReturnById>(),
        gh<_i955.WatchReturnById>(),
        gh<_i955.GetReturnsBySaleId>(),
        gh<_i955.WatchReturnsBySaleId>(),
        gh<_i955.GetReturnsByStatus>(),
        gh<_i955.GetReturnByNumber>(),
        gh<_i955.GetReturnsCount>(),
        gh<_i955.GetTotalReturnedAmount>(),
        gh<_i822.RecalculateReturn>(),
        gh<_i822.ConfirmReturn>(),
        gh<_i822.CancelReturn>(),
        gh<_i822.RecordRefund>(),
      ),
    );
    gh.lazySingleton<_i675.WorkspaceSource>(
      () => _i675.WorkspaceSource(
        gh<_i499.StaffStore>(),
        gh<_i1.PosInstallation>(),
      ),
    );
    gh.lazySingleton<_i843.ManageStaffPermissions>(
      () =>
          _i843.ManageStaffPermissions(gh<_i811.StaffPermissionsRepository>()),
    );
    gh.lazySingleton<_i875.CancelHeldSale>(
      () => _i875.CancelHeldSale(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i460.CreateHeldSale>(
      () => _i460.CreateHeldSale(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i631.DeleteHeldSale>(
      () => _i631.DeleteHeldSale(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i449.DeleteHeldSaleItem>(
      () => _i449.DeleteHeldSaleItem(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i800.GetHeldSaleById>(
      () => _i800.GetHeldSaleById(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i1047.GetHeldSaleDetails>(
      () => _i1047.GetHeldSaleDetails(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i64.GetHeldSaleItems>(
      () => _i64.GetHeldSaleItems(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i802.GetHeldSales>(
      () => _i802.GetHeldSales(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i443.InsertHeldSaleItem>(
      () => _i443.InsertHeldSaleItem(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i586.ResumeHeldSale>(
      () => _i586.ResumeHeldSale(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i536.UpdateHeldSaleItem>(
      () => _i536.UpdateHeldSaleItem(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i253.WatchHeldSales>(
      () => _i253.WatchHeldSales(gh<_i388.PosHeldSalesRepository>()),
    );
    gh.lazySingleton<_i819.GetCustomersUseCase>(
      () => _i819.GetCustomersUseCase(gh<_i874.CustomerRepository>()),
    );
    gh.lazySingleton<_i96.ProductsRepository>(
      () => _i651.ProductRepositoryImpl(
        gh<_i224.ProductsLocalDataSource>(),
        gh<_i187.ProductUnitLocalRepository>(),
        gh<_i899.ProductBarcodesLocalDataSource>(),
        gh<_i448.ProductImageLocalRepository>(),
        gh<_i228.CategoryRepository>(),
        gh<_i266.BrandRepository>(),
      ),
    );
    gh.lazySingleton<_i243.StaffActivityLogsRepository>(
      () => _i131.StaffActivityLogsRepositoryImpl(
        gh<_i59.StaffActivityLogsSource>(),
      ),
    );
    gh.lazySingleton<_i686.CustomerPaymentRepository>(
      () => _i181.CustomerPaymentRepositoryImpl(
        gh<_i370.CustomerPaymentsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i1024.StaffRolesRepository>(
      () => _i655.StaffRolesRepositoryImpl(gh<_i416.StaffRolesSource>()),
    );
    gh.lazySingleton<_i414.ManageStaffRoles>(
      () => _i414.ManageStaffRoles(gh<_i1024.StaffRolesRepository>()),
    );
    gh.lazySingleton<_i753.CashierShiftsRepository>(
      () => _i87.CashierShiftsRepositoryImpl(
        gh<_i920.CashierShiftsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i804.StockAdjustmentsRepository>(
      () => _i138.StockAdjustmentsRepositoryImpl(
        gh<_i448.StockAdjustmentsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i808.ReportsRepository>(
      () => _i227.ReportsRepositoryImpl(gh<_i913.ReportsLocalDataSource>()),
    );
    gh.lazySingleton<_i349.SupplierFilterUseCases>(
      () => _i349.SupplierFilterUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i935.SupplierPaginationUseCases>(
      () => _i935.SupplierPaginationUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i370.SupplierStatusUseCases>(
      () => _i370.SupplierStatusUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i620.SupplierWatchUseCases>(
      () => _i620.SupplierWatchUseCases(gh<_i543.SupplierRepository>()),
    );
    gh.lazySingleton<_i565.DeleteProductImage>(
      () => _i565.DeleteProductImage(gh<_i123.ProductImageRepository>()),
    );
    gh.lazySingleton<_i435.GetProductImages>(
      () => _i435.GetProductImages(gh<_i123.ProductImageRepository>()),
    );
    gh.lazySingleton<_i975.InsertProductImage>(
      () => _i975.InsertProductImage(gh<_i123.ProductImageRepository>()),
    );
    gh.lazySingleton<_i752.SetPrimaryProductImage>(
      () => _i752.SetPrimaryProductImage(gh<_i123.ProductImageRepository>()),
    );
    gh.lazySingleton<_i756.UpdateProductImage>(
      () => _i756.UpdateProductImage(gh<_i123.ProductImageRepository>()),
    );
    gh.lazySingleton<_i234.WatchProductImages>(
      () => _i234.WatchProductImages(gh<_i123.ProductImageRepository>()),
    );
    gh.lazySingleton<_i63.InsertAccount>(
      () => _i63.InsertAccount(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i63.UpdateAccount>(
      () => _i63.UpdateAccount(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i63.DeleteAccount>(
      () => _i63.DeleteAccount(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i63.SetAccountActive>(
      () => _i63.SetAccountActive(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.GetAllAccounts>(
      () => _i880.GetAllAccounts(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.WatchAllAccounts>(
      () => _i880.WatchAllAccounts(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.GetAccountById>(
      () => _i880.GetAccountById(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.GetAccountByCode>(
      () => _i880.GetAccountByCode(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.GetChildAccounts>(
      () => _i880.GetChildAccounts(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.GetRootAccounts>(
      () => _i880.GetRootAccounts(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.GetPostingAccounts>(
      () => _i880.GetPostingAccounts(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i880.SearchAccounts>(
      () => _i880.SearchAccounts(gh<_i713.AccountRepository>()),
    );
    gh.lazySingleton<_i248.ManageCatalog>(
      () => _i248.ManageCatalog(gh<_i742.CatalogRepository>()),
    );
    gh.factory<_i1069.StaffPermissionsBloc>(
      () => _i1069.StaffPermissionsBloc(gh<_i843.ManageStaffPermissions>()),
    );
    gh.factory<_i275.ProductBarcodesBloc>(
      () => _i275.ProductBarcodesBloc(
        getProductBarcodes: gh<_i869.GetProductBarcodesUseCase>(),
        watchProductBarcodes: gh<_i475.WatchProductBarcodesUseCase>(),
        getBarcode: gh<_i759.GetBarcodeUseCase>(),
        insertProductBarcode: gh<_i155.InsertProductBarcodeUseCase>(),
        updateProductBarcode: gh<_i379.UpdateProductBarcodeUseCase>(),
        deleteProductBarcode: gh<_i517.DeleteProductBarcodeUseCase>(),
        setDefaultBarcode: gh<_i476.SetDefaultBarcodeUseCase>(),
        toggleProductBarcode: gh<_i804.ToggleProductBarcodeUseCase>(),
      ),
    );
    gh.lazySingleton<_i514.ChangePassword>(
      () => _i514.ChangePassword(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i892.CreateManager>(
      () => _i892.CreateManager(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i103.GetAuthStatus>(
      () => _i103.GetAuthStatus(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i428.Login>(
      () => _i428.Login(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i597.Logout>(
      () => _i597.Logout(gh<_i787.AuthRepository>()),
    );
    gh.factory<_i437.AccountsBloc>(
      () => _i437.AccountsBloc(
        gh<_i880.GetAllAccounts>(),
        gh<_i880.WatchAllAccounts>(),
        gh<_i880.GetAccountById>(),
        gh<_i880.GetAccountByCode>(),
        gh<_i880.GetChildAccounts>(),
        gh<_i880.GetRootAccounts>(),
        gh<_i880.GetPostingAccounts>(),
        gh<_i880.SearchAccounts>(),
        gh<_i63.InsertAccount>(),
        gh<_i63.UpdateAccount>(),
        gh<_i63.DeleteAccount>(),
        gh<_i63.SetAccountActive>(),
      ),
    );
    gh.factory<_i503.BuildAnalysis>(
      () => _i503.BuildAnalysis(gh<_i10.AnalyticsRepository>()),
    );
    gh.lazySingleton<_i793.PosTerminalsRepository>(
      () => _i486.PosTerminalsRepositoryImpl(
        gh<_i850.PosTerminalsLocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i910.ProductStockCrudUseCases>(
      () => _i910.ProductStockCrudUseCases(gh<_i394.ProductStocksRepository>()),
    );
    gh.lazySingleton<_i243.ProductStockQueryUseCases>(
      () =>
          _i243.ProductStockQueryUseCases(gh<_i394.ProductStocksRepository>()),
    );
    gh.lazySingleton<_i594.ProductStockStatisticsUseCases>(
      () => _i594.ProductStockStatisticsUseCases(
        gh<_i394.ProductStocksRepository>(),
      ),
    );
    gh.factory<_i192.ProductStocksBloc>(
      () => _i192.ProductStocksBloc(
        gh<_i910.ProductStockCrudUseCases>(),
        gh<_i243.ProductStockQueryUseCases>(),
        gh<_i594.ProductStockStatisticsUseCases>(),
      ),
    );
    gh.factory<_i585.PurchaseReceiptBloc>(
      () => _i585.PurchaseReceiptBloc(
        gh<_i698.CreatePurchaseReceipt>(),
        gh<_i220.ReceivePurchaseItems>(),
        gh<_i92.GetPurchaseReceipts>(),
        gh<_i181.GetPurchaseReceiptById>(),
        gh<_i526.ConfirmPurchaseReceipt>(),
      ),
    );
    gh.lazySingleton<_i960.DeletePosSettings>(
      () => _i960.DeletePosSettings(gh<_i996.PosSettingsRepository>()),
    );
    gh.lazySingleton<_i838.GetPosSettings>(
      () => _i838.GetPosSettings(gh<_i996.PosSettingsRepository>()),
    );
    gh.lazySingleton<_i763.SavePosSettings>(
      () => _i763.SavePosSettings(gh<_i996.PosSettingsRepository>()),
    );
    gh.lazySingleton<_i469.UpdatePosSettings>(
      () => _i469.UpdatePosSettings(gh<_i996.PosSettingsRepository>()),
    );
    gh.lazySingleton<_i968.WatchPosSettings>(
      () => _i968.WatchPosSettings(gh<_i996.PosSettingsRepository>()),
    );
    gh.lazySingleton<_i182.CancelCashMovementUseCase>(
      () =>
          _i182.CancelCashMovementUseCase(gh<_i266.CashMovementsRepository>()),
    );
    gh.lazySingleton<_i609.CreateCashMovementUseCase>(
      () =>
          _i609.CreateCashMovementUseCase(gh<_i266.CashMovementsRepository>()),
    );
    gh.lazySingleton<_i323.GetCashMovementByIdUseCase>(
      () =>
          _i323.GetCashMovementByIdUseCase(gh<_i266.CashMovementsRepository>()),
    );
    gh.lazySingleton<_i978.GetCashMovementsUseCase>(
      () => _i978.GetCashMovementsUseCase(gh<_i266.CashMovementsRepository>()),
    );
    gh.lazySingleton<_i335.GetNetCashForShiftUseCase>(
      () =>
          _i335.GetNetCashForShiftUseCase(gh<_i266.CashMovementsRepository>()),
    );
    gh.lazySingleton<_i1056.WatchCashMovementsUseCase>(
      () =>
          _i1056.WatchCashMovementsUseCase(gh<_i266.CashMovementsRepository>()),
    );
    gh.factory<_i289.ReadQueueSummary>(
      () => _i289.ReadQueueSummary(gh<_i609.SystemRepository>()),
    );
    gh.factory<_i229.PriceListsBloc>(
      () => _i229.PriceListsBloc(
        getPriceLists: gh<_i558.GetPriceLists>(),
        watchPriceLists: gh<_i558.WatchPriceLists>(),
        getActivePriceLists: gh<_i558.GetActivePriceLists>(),
        getPriceListById: gh<_i558.GetPriceListById>(),
        getPriceListByCode: gh<_i558.GetPriceListByCode>(),
        getDefaultPriceList: gh<_i558.GetDefaultPriceList>(),
        getPriceListsByCustomer: gh<_i558.GetPriceListsByCustomer>(),
        searchPriceLists: gh<_i558.SearchPriceLists>(),
        createPriceList: gh<_i558.CreatePriceList>(),
        updatePriceList: gh<_i558.UpdatePriceList>(),
        setDefaultPriceList: gh<_i558.SetDefaultPriceList>(),
        setPriceListActive: gh<_i558.SetPriceListActive>(),
        deletePriceList: gh<_i558.DeletePriceList>(),
      ),
    );
    gh.lazySingleton<_i99.DeleteProductBarcodeUseCase>(
      () => _i99.DeleteProductBarcodeUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i143.GetProductByBarcodeUseCase>(
      () => _i143.GetProductByBarcodeUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i617.SetDefaultBarcodeUseCase>(
      () => _i617.SetDefaultBarcodeUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i630.DeleteBrandUseCase>(
      () => _i630.DeleteBrandUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i957.GetAllBrandsUseCase>(
      () => _i957.GetAllBrandsUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i121.InsertBrandUseCase>(
      () => _i121.InsertBrandUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i281.UpdateBrandUseCase>(
      () => _i281.UpdateBrandUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i149.WatchAllBrandsUseCase>(
      () => _i149.WatchAllBrandsUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i668.DeleteProductImageUseCase>(
      () => _i668.DeleteProductImageUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i862.SetPrimaryImageUseCase>(
      () => _i862.SetPrimaryImageUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i878.WatchProductByIdUseCase>(
      () => _i878.WatchProductByIdUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i41.DeleteProductUseCase>(
      () => _i41.DeleteProductUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i222.GetAllProductsUseCase>(
      () => _i222.GetAllProductsUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i701.CreateProductUseCase>(
      () => _i701.CreateProductUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i880.SearchProductsUseCase>(
      () => _i880.SearchProductsUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i915.UpdateProductUsecase>(
      () => _i915.UpdateProductUsecase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i779.WatchAllProductsUseCase>(
      () => _i779.WatchAllProductsUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i64.GetProductByIdUseCase>(
      () => _i64.GetProductByIdUseCase(gh<_i96.ProductsRepository>()),
    );
    gh.factory<_i823.PaymentMethodsBloc>(
      () => _i823.PaymentMethodsBloc(
        gh<_i167.CreatePaymentMethod>(),
        gh<_i167.UpdatePaymentMethod>(),
        gh<_i167.GetAllPaymentMethods>(),
        gh<_i167.GetPaymentMethodById>(),
        gh<_i167.GetDefaultPaymentMethod>(),
        gh<_i167.WatchAllPaymentMethods>(),
        gh<_i167.WatchActivePaymentMethods>(),
        gh<_i167.SearchPaymentMethods>(),
        gh<_i167.SetDefaultPaymentMethod>(),
        gh<_i167.ActivatePaymentMethod>(),
        gh<_i167.DeactivatePaymentMethod>(),
        gh<_i167.DeletePaymentMethod>(),
        gh<_i167.IsPaymentMethodCodeExists>(),
        gh<_i167.CountPaymentMethods>(),
      ),
    );
    gh.factory<_i202.HomeBloc>(
      () => _i202.HomeBloc(gh<_i871.GetHomeDashboardUseCase>()),
    );
    gh.lazySingleton<_i523.TerminalStores>(
      () => _i134.LocalTerminalStores(gh<_i669.TerminalStoreSource>()),
    );
    gh.lazySingleton<_i432.CreateBrand>(
      () => _i432.CreateBrand(gh<_i266.BrandRepository>()),
    );
    gh.lazySingleton<_i725.DeleteBrand>(
      () => _i725.DeleteBrand(gh<_i266.BrandRepository>()),
    );
    gh.lazySingleton<_i167.GetAllBrands>(
      () => _i167.GetAllBrands(gh<_i266.BrandRepository>()),
    );
    gh.lazySingleton<_i470.GetBrandById>(
      () => _i470.GetBrandById(gh<_i266.BrandRepository>()),
    );
    gh.lazySingleton<_i1028.UpdateBrand>(
      () => _i1028.UpdateBrand(gh<_i266.BrandRepository>()),
    );
    gh.lazySingleton<_i64.WatchAllBrands>(
      () => _i64.WatchAllBrands(gh<_i266.BrandRepository>()),
    );
    gh.lazySingleton<_i16.HomeChanges>(
      () => _i1025.CatalogHomeChanges(gh<_i251.CatalogRepository>()),
    );
    gh.factory<_i66.DiscountRulesBloc>(
      () => _i66.DiscountRulesBloc(
        gh<_i80.GetDiscountRules>(),
        gh<_i843.WatchDiscountRules>(),
        gh<_i1067.GetDiscountRuleById>(),
        gh<_i639.GetDiscountRuleByCode>(),
        gh<_i816.GetActiveDiscountRules>(),
        gh<_i17.WatchActiveDiscountRules>(),
        gh<_i321.GetDiscountRulesByProduct>(),
        gh<_i340.SearchDiscountRules>(),
        gh<_i80.InsertDiscountRule>(),
        gh<_i82.UpdateDiscountRule>(),
        gh<_i522.SetDiscountRuleActive>(),
        gh<_i332.DeleteDiscountRule>(),
      ),
    );
    gh.factory<_i470.StaffRolesBloc>(
      () => _i470.StaffRolesBloc(gh<_i414.ManageStaffRoles>()),
    );
    gh.factory<_i880.SupplierBloc>(
      () => _i880.SupplierBloc(
        gh<_i534.SupplierCrudUseCases>(),
        gh<_i534.SupplierQueryUseCases>(),
        gh<_i534.SupplierSearchUseCases>(),
        gh<_i534.SupplierClassificationUseCases>(),
        gh<_i534.SupplierFinancialUseCases>(),
        gh<_i534.SupplierManagementUseCases>(),
        gh<_i534.SupplierStatisticsUseCases>(),
        gh<_i534.SupplierValidationUseCases>(),
      ),
    );
    gh.factory<_i101.GetSaleItems>(
      () => _i101.GetSaleItems(gh<_i434.SalesRepository>()),
    );
    gh.lazySingleton<_i57.InsertSyncLog>(
      () => _i57.InsertSyncLog(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.GetSyncLogs>(
      () => _i57.GetSyncLogs(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.WatchSyncLogs>(
      () => _i57.WatchSyncLogs(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.GetSyncLogsByQueue>(
      () => _i57.GetSyncLogsByQueue(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.GetSyncLogsByEntity>(
      () => _i57.GetSyncLogsByEntity(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.GetSuccessfulSyncLogs>(
      () => _i57.GetSuccessfulSyncLogs(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.GetFailedSyncLogs>(
      () => _i57.GetFailedSyncLogs(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.WatchFailedSyncLogs>(
      () => _i57.WatchFailedSyncLogs(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.GetSyncLogCountByStatus>(
      () => _i57.GetSyncLogCountByStatus(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.GetAverageSyncDuration>(
      () => _i57.GetAverageSyncDuration(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.DeleteOldSyncLogs>(
      () => _i57.DeleteOldSyncLogs(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i57.DeleteSyncLog>(
      () => _i57.DeleteSyncLog(gh<_i350.SyncLogsRepository>()),
    );
    gh.lazySingleton<_i744.CreateCategory>(
      () => _i744.CreateCategory(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i235.DeleteCategory>(
      () => _i235.DeleteCategory(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i377.GetAllCategories>(
      () => _i377.GetAllCategories(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i255.GetCategoryById>(
      () => _i255.GetCategoryById(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i694.GetChildCategories>(
      () => _i694.GetChildCategories(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i463.GetRootCategories>(
      () => _i463.GetRootCategories(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i926.UpdateCategory>(
      () => _i926.UpdateCategory(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i514.WatchAllCategories>(
      () => _i514.WatchAllCategories(gh<_i228.CategoryRepository>()),
    );
    gh.lazySingleton<_i101.DeleteProductUnit>(
      () => _i101.DeleteProductUnit(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i541.GetProductUnitById>(
      () => _i541.GetProductUnitById(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i869.InsertProductUnit>(
      () => _i869.InsertProductUnit(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i306.GetProductUnits>(
      () => _i306.GetProductUnits(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i525.SetBaseProductUnit>(
      () => _i525.SetBaseProductUnit(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i704.SetDefaultProductUnit>(
      () => _i704.SetDefaultProductUnit(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i820.ToggleProductUnit>(
      () => _i820.ToggleProductUnit(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i444.UpdateProductUnit>(
      () => _i444.UpdateProductUnit(gh<_i56.ProductUnitRepository>()),
    );
    gh.lazySingleton<_i15.WatchProductUnits>(
      () => _i15.WatchProductUnits(gh<_i56.ProductUnitRepository>()),
    );
    gh.factory<_i797.StaffAuthBloc>(
      () => _i797.StaffAuthBloc(
        gh<_i103.GetAuthStatus>(),
        gh<_i428.Login>(),
        gh<_i597.Logout>(),
        gh<_i892.CreateManager>(),
        gh<_i514.ChangePassword>(),
      ),
    );
    gh.lazySingleton<_i178.ArrangeMenu>(
      () => _i178.ArrangeMenu(gh<_i820.MenuRepository>()),
    );
    gh.lazySingleton<_i398.InsertJournalEntry>(
      () => _i398.InsertJournalEntry(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i398.UpdateJournalEntry>(
      () => _i398.UpdateJournalEntry(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i398.DeleteJournalEntryDraft>(
      () => _i398.DeleteJournalEntryDraft(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i605.GetAllJournalEntries>(
      () => _i605.GetAllJournalEntries(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i605.WatchAllJournalEntries>(
      () => _i605.WatchAllJournalEntries(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i605.GetJournalEntryById>(
      () => _i605.GetJournalEntryById(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i605.GetJournalEntryByNumber>(
      () => _i605.GetJournalEntryByNumber(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i605.GetJournalEntriesByStatus>(
      () => _i605.GetJournalEntriesByStatus(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i605.GetJournalEntriesByDateRange>(
      () => _i605.GetJournalEntriesByDateRange(
        gh<_i776.JournalEntryRepository>(),
      ),
    );
    gh.factory<_i430.ExpenseCategoriesBloc>(
      () => _i430.ExpenseCategoriesBloc(
        gh<_i302.GetAllExpenseCategories>(),
        gh<_i302.GetParentExpenseCategories>(),
        gh<_i302.GetChildExpenseCategories>(),
        gh<_i302.GetExpenseCategoryById>(),
        gh<_i302.WatchExpenseCategories>(),
        gh<_i302.SearchExpenseCategories>(),
        gh<_i302.CreateExpenseCategory>(),
        gh<_i302.UpdateExpenseCategory>(),
        gh<_i302.DeleteExpenseCategory>(),
        gh<_i302.ActivateExpenseCategory>(),
        gh<_i302.DeactivateExpenseCategory>(),
      ),
    );
    gh.lazySingleton<_i86.GetDailySalesReport>(
      () => _i86.GetDailySalesReport(gh<_i808.ReportsRepository>()),
    );
    gh.lazySingleton<_i313.GetSalesReport>(
      () => _i313.GetSalesReport(gh<_i808.ReportsRepository>()),
    );
    gh.lazySingleton<_i233.GetTopProductsReport>(
      () => _i233.GetTopProductsReport(gh<_i808.ReportsRepository>()),
    );
    gh.factory<_i105.ConnectGoogleDrive>(
      () => _i105.ConnectGoogleDrive(gh<_i979.BackupRepository>()),
    );
    gh.factory<_i105.DisconnectGoogleDrive>(
      () => _i105.DisconnectGoogleDrive(gh<_i979.BackupRepository>()),
    );
    gh.factory<_i105.IsGoogleDriveConnected>(
      () => _i105.IsGoogleDriveConnected(gh<_i979.BackupRepository>()),
    );
    gh.factory<_i105.GetBackups>(
      () => _i105.GetBackups(gh<_i979.BackupRepository>()),
    );
    gh.factory<_i105.CreateBackup>(
      () => _i105.CreateBackup(gh<_i979.BackupRepository>()),
    );
    gh.factory<_i105.RestoreBackup>(
      () => _i105.RestoreBackup(gh<_i979.BackupRepository>()),
    );
    gh.factory<_i105.DeleteBackup>(
      () => _i105.DeleteBackup(gh<_i979.BackupRepository>()),
    );
    gh.lazySingleton<_i982.WatchPriceListItems>(
      () => _i982.WatchPriceListItems(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.WatchPriceListItemsByList>(
      () =>
          _i982.WatchPriceListItemsByList(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.GetPriceListItems>(
      () => _i982.GetPriceListItems(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.GetPriceListItemsByList>(
      () => _i982.GetPriceListItemsByList(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.GetPriceListItemsByProduct>(
      () =>
          _i982.GetPriceListItemsByProduct(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.GetPriceListItemById>(
      () => _i982.GetPriceListItemById(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.GetApplicablePrice>(
      () => _i982.GetApplicablePrice(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.CheckPriceListItemExists>(
      () => _i982.CheckPriceListItemExists(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.CreatePriceListItem>(
      () => _i982.CreatePriceListItem(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.UpdatePriceListItem>(
      () => _i982.UpdatePriceListItem(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.SetPriceListItemActive>(
      () => _i982.SetPriceListItemActive(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.DeletePriceListItem>(
      () => _i982.DeletePriceListItem(gh<_i434.PriceListItemRepository>()),
    );
    gh.lazySingleton<_i982.DeletePriceListItemsByList>(
      () =>
          _i982.DeletePriceListItemsByList(gh<_i434.PriceListItemRepository>()),
    );
    gh.factory<_i189.CategoryBloc>(
      () => _i189.CategoryBloc(
        getCategoryById: gh<_i255.GetCategoryById>(),
        getAllCategories: gh<_i377.GetAllCategories>(),
        watchAllCategories: gh<_i514.WatchAllCategories>(),
        getRootCategories: gh<_i463.GetRootCategories>(),
        getChildCategories: gh<_i694.GetChildCategories>(),
        createCategory: gh<_i744.CreateCategory>(),
        updateCategory: gh<_i926.UpdateCategory>(),
        deleteCategory: gh<_i235.DeleteCategory>(),
      ),
    );
    gh.lazySingleton<_i905.ManageGroups>(
      () => _i905.ManageGroups(
        gh<_i167.GetAllBrands>(),
        gh<_i377.GetAllCategories>(),
        gh<_i64.WatchAllBrands>(),
        gh<_i514.WatchAllCategories>(),
        gh<_i432.CreateBrand>(),
        gh<_i1028.UpdateBrand>(),
        gh<_i744.CreateCategory>(),
        gh<_i926.UpdateCategory>(),
      ),
    );
    gh.lazySingleton<_i667.ListTerminalStores>(
      () => _i667.ListTerminalStores(gh<_i523.TerminalStores>()),
    );
    gh.lazySingleton<_i765.CreateAuditLog>(
      () => _i765.CreateAuditLog(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.GetAuditLogs>(
      () => _i765.GetAuditLogs(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.WatchAuditLogs>(
      () => _i765.WatchAuditLogs(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.GetAuditLogsByAction>(
      () => _i765.GetAuditLogsByAction(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.GetAuditLogsByEntity>(
      () => _i765.GetAuditLogsByEntity(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.GetAuditLogsByUser>(
      () => _i765.GetAuditLogsByUser(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.GetAuditLogsByDevice>(
      () => _i765.GetAuditLogsByDevice(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.GetAuditLogsByDateRange>(
      () => _i765.GetAuditLogsByDateRange(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.DeleteOldAuditLogs>(
      () => _i765.DeleteOldAuditLogs(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i765.GetAuditLogsCount>(
      () => _i765.GetAuditLogsCount(gh<_i727.AuditLogsRepository>()),
    );
    gh.lazySingleton<_i35.GetAllCustomerPayments>(
      () => _i35.GetAllCustomerPayments(gh<_i686.CustomerPaymentRepository>()),
    );
    gh.lazySingleton<_i750.GetCustomerPaymentAllocatedAmount>(
      () => _i750.GetCustomerPaymentAllocatedAmount(
        gh<_i686.CustomerPaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i221.GetCustomerPaymentById>(
      () => _i221.GetCustomerPaymentById(gh<_i686.CustomerPaymentRepository>()),
    );
    gh.lazySingleton<_i702.GetCustomerPaymentUnallocatedAmount>(
      () => _i702.GetCustomerPaymentUnallocatedAmount(
        gh<_i686.CustomerPaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i562.GetCustomerPaymentsByCustomer>(
      () => _i562.GetCustomerPaymentsByCustomer(
        gh<_i686.CustomerPaymentRepository>(),
      ),
    );
    gh.lazySingleton<_i637.GetCustomerTotalPayments>(
      () =>
          _i637.GetCustomerTotalPayments(gh<_i686.CustomerPaymentRepository>()),
    );
    gh.lazySingleton<_i3.InsertCustomerPayment>(
      () => _i3.InsertCustomerPayment(gh<_i686.CustomerPaymentRepository>()),
    );
    gh.lazySingleton<_i577.VoidCustomerPayment>(
      () => _i577.VoidCustomerPayment(gh<_i686.CustomerPaymentRepository>()),
    );
    gh.lazySingleton<_i490.WatchCustomerPayments>(
      () => _i490.WatchCustomerPayments(gh<_i686.CustomerPaymentRepository>()),
    );
    gh.factory<_i817.PriceListItemsBloc>(
      () => _i817.PriceListItemsBloc(
        getAll: gh<_i982.GetPriceListItems>(),
        watchAll: gh<_i982.WatchPriceListItems>(),
        getByPriceList: gh<_i982.GetPriceListItemsByList>(),
        watchByPriceList: gh<_i982.WatchPriceListItemsByList>(),
        getByProduct: gh<_i982.GetPriceListItemsByProduct>(),
        getById: gh<_i982.GetPriceListItemById>(),
        getApplicablePrice: gh<_i982.GetApplicablePrice>(),
        checkExists: gh<_i982.CheckPriceListItemExists>(),
        create: gh<_i982.CreatePriceListItem>(),
        update: gh<_i982.UpdatePriceListItem>(),
        setActive: gh<_i982.SetPriceListItemActive>(),
        delete: gh<_i982.DeletePriceListItem>(),
        deleteByPriceList: gh<_i982.DeletePriceListItemsByList>(),
      ),
    );
    gh.lazySingleton<_i781.CreateTerminal>(
      () => _i781.CreateTerminal(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i144.DeleteTerminal>(
      () => _i144.DeleteTerminal(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i843.GetAllTerminals>(
      () => _i843.GetAllTerminals(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i797.GetTerminalByCode>(
      () => _i797.GetTerminalByCode(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i674.GetTerminalByDeviceId>(
      () => _i674.GetTerminalByDeviceId(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i94.GetTerminalById>(
      () => _i94.GetTerminalById(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i742.SetDefaultTerminal>(
      () => _i742.SetDefaultTerminal(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i643.SetTerminalActive>(
      () => _i643.SetTerminalActive(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i948.UpdateTerminal>(
      () => _i948.UpdateTerminal(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i547.WatchAllTerminals>(
      () => _i547.WatchAllTerminals(gh<_i793.PosTerminalsRepository>()),
    );
    gh.lazySingleton<_i466.LicenseRepository>(
      () => _i370.LicenseRepositoryImpl(
        gh<_i454.LicenseLocalDataSource>(),
        gh<_i617.LicenseRemoteDataSource>(),
        gh<_i1006.LicenseValidator>(),
        gh<_i410.DeviceFingerprintService>(),
      ),
    );
    gh.factory<_i894.BackupBloc>(
      () => _i894.BackupBloc(
        gh<_i105.ConnectGoogleDrive>(),
        gh<_i105.DisconnectGoogleDrive>(),
        gh<_i105.IsGoogleDriveConnected>(),
        gh<_i105.GetBackups>(),
        gh<_i105.CreateBackup>(),
        gh<_i105.RestoreBackup>(),
        gh<_i105.DeleteBackup>(),
        gh<_i226.RestoreSession>(),
      ),
    );
    gh.lazySingleton<_i398.ChangeJournalPosting>(
      () => _i398.ChangeJournalPosting(gh<_i776.JournalEntryRepository>()),
    );
    gh.lazySingleton<_i212.RegisterDevice>(
      () => _i212.RegisterDevice(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.GetDevices>(
      () => _i212.GetDevices(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.GetActiveDevices>(
      () => _i212.GetActiveDevices(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.WatchDevices>(
      () => _i212.WatchDevices(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.GetDeviceByUuid>(
      () => _i212.GetDeviceByUuid(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.GetDeviceById>(
      () => _i212.GetDeviceById(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.UpdateDeviceLastSeen>(
      () =>
          _i212.UpdateDeviceLastSeen(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.UpdateDeviceLastSync>(
      () =>
          _i212.UpdateDeviceLastSync(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.UpdateDeviceStatus>(
      () => _i212.UpdateDeviceStatus(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.SetDeviceTrusted>(
      () => _i212.SetDeviceTrusted(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.DeleteDevice>(
      () => _i212.DeleteDevice(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i212.GetActiveDeviceCount>(
      () =>
          _i212.GetActiveDeviceCount(gh<_i127.DeviceRegistrationsRepository>()),
    );
    gh.lazySingleton<_i472.ManageStaffActivityLogs>(
      () => _i472.ManageStaffActivityLogs(
        gh<_i243.StaffActivityLogsRepository>(),
      ),
    );
    gh.factory<_i835.ProductImagesBloc>(
      () => _i835.ProductImagesBloc(
        gh<_i435.GetProductImages>(),
        gh<_i234.WatchProductImages>(),
        gh<_i975.InsertProductImage>(),
        gh<_i756.UpdateProductImage>(),
        gh<_i752.SetPrimaryProductImage>(),
        gh<_i565.DeleteProductImage>(),
      ),
    );
    gh.lazySingleton<_i873.ManageStaffUsers>(
      () => _i873.ManageStaffUsers(gh<_i476.StaffUsersRepository>()),
    );
    gh.lazySingleton<_i622.WorkspaceRepository>(
      () => _i163.LocalWorkspace(gh<_i675.WorkspaceSource>()),
    );
    gh.lazySingleton<_i215.CreateTax>(
      () => _i215.CreateTax(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i215.UpdateTax>(
      () => _i215.UpdateTax(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i215.SetTaxActive>(
      () => _i215.SetTaxActive(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i215.DeleteTax>(
      () => _i215.DeleteTax(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.GetAllTaxes>(
      () => _i94.GetAllTaxes(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.WatchAllTaxes>(
      () => _i94.WatchAllTaxes(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.GetActiveTaxes>(
      () => _i94.GetActiveTaxes(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.WatchActiveTaxes>(
      () => _i94.WatchActiveTaxes(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.GetTaxById>(
      () => _i94.GetTaxById(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.GetTaxByCode>(
      () => _i94.GetTaxByCode(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.GetDefaultTax>(
      () => _i94.GetDefaultTax(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i94.SearchTaxes>(
      () => _i94.SearchTaxes(gh<_i478.TaxesRepository>()),
    );
    gh.lazySingleton<_i711.StockAdjustmentCrudUseCases>(
      () => _i711.StockAdjustmentCrudUseCases(
        gh<_i804.StockAdjustmentsRepository>(),
      ),
    );
    gh.lazySingleton<_i161.StockAdjustmentItemsUseCases>(
      () => _i161.StockAdjustmentItemsUseCases(
        gh<_i804.StockAdjustmentsRepository>(),
      ),
    );
    gh.lazySingleton<_i311.StockAdjustmentQueryUseCases>(
      () => _i311.StockAdjustmentQueryUseCases(
        gh<_i804.StockAdjustmentsRepository>(),
      ),
    );
    gh.lazySingleton<_i869.StockAdjustmentWorkflowUseCases>(
      () => _i869.StockAdjustmentWorkflowUseCases(
        gh<_i804.StockAdjustmentsRepository>(),
      ),
    );
    gh.factory<_i80.CustomerBloc>(
      () => _i80.CustomerBloc(
        gh<_i819.GetCustomersUseCase>(),
        gh<_i996.WatchCustomersUseCase>(),
        gh<_i50.GetCustomerByIdUseCase>(),
        gh<_i684.SearchCustomersUseCase>(),
        gh<_i925.InsertCustomerUseCase>(),
        gh<_i445.UpdateCustomerUseCase>(),
        gh<_i502.DeleteCustomerUseCase>(),
        gh<_i503.ToggleCustomerStatusUseCase>(),
      ),
    );
    gh.factory<_i700.CashMovementsBloc>(
      () => _i700.CashMovementsBloc(
        gh<_i978.GetCashMovementsUseCase>(),
        gh<_i1056.WatchCashMovementsUseCase>(),
        gh<_i323.GetCashMovementByIdUseCase>(),
        gh<_i609.CreateCashMovementUseCase>(),
        gh<_i182.CancelCashMovementUseCase>(),
        gh<_i335.GetNetCashForShiftUseCase>(),
      ),
    );
    gh.factory<_i610.ActivateLicense>(
      () => _i610.ActivateLicense(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i286.ActivateOfflineLicense>(
      () => _i286.ActivateOfflineLicense(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i761.DeactivateDevice>(
      () => _i761.DeactivateDevice(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i835.GetCurrentLicense>(
      () => _i835.GetCurrentLicense(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i280.GetLicensedDevices>(
      () => _i280.GetLicensedDevices(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i332.RenewLicense>(
      () => _i332.RenewLicense(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i34.TransferLicense>(
      () => _i34.TransferLicense(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i328.ValidateLicense>(
      () => _i328.ValidateLicense(gh<_i466.LicenseRepository>()),
    );
    gh.factory<_i499.PosTerminalsBloc>(
      () => _i499.PosTerminalsBloc(
        createTerminal: gh<_i781.CreateTerminal>(),
        deleteTerminal: gh<_i144.DeleteTerminal>(),
        getAllTerminals: gh<_i843.GetAllTerminals>(),
        getTerminalByCode: gh<_i797.GetTerminalByCode>(),
        getTerminalByDeviceId: gh<_i674.GetTerminalByDeviceId>(),
        getTerminalById: gh<_i94.GetTerminalById>(),
        setDefaultTerminal: gh<_i742.SetDefaultTerminal>(),
        setTerminalActive: gh<_i643.SetTerminalActive>(),
        updateTerminal: gh<_i948.UpdateTerminal>(),
        watchAllTerminals: gh<_i547.WatchAllTerminals>(),
      ),
    );
    gh.factory<_i656.ImportLicenseFile>(
      () => _i656.ImportLicenseFile(gh<_i286.ActivateOfflineLicense>()),
    );
    gh.lazySingleton<_i81.GetAllProducts>(
      () => _i81.GetAllProducts(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.WatchAllProducts>(
      () => _i81.WatchAllProducts(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.GetProductById>(
      () => _i81.GetProductById(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.WatchProductById>(
      () => _i81.WatchProductById(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.SearchProducts>(
      () => _i81.SearchProducts(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.WatchProductsByCategory>(
      () => _i81.WatchProductsByCategory(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.WatchProductsByBrand>(
      () => _i81.WatchProductsByBrand(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.InsertProduct>(
      () => _i81.InsertProduct(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.CreateProductWithBaseUnit>(
      () => _i81.CreateProductWithBaseUnit(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.UpdateProduct>(
      () => _i81.UpdateProduct(gh<_i96.ProductsRepository>()),
    );
    gh.lazySingleton<_i81.DeleteProduct>(
      () => _i81.DeleteProduct(gh<_i96.ProductsRepository>()),
    );
    gh.factory<_i61.BrandBloc>(
      () => _i61.BrandBloc(
        gh<_i167.GetAllBrands>(),
        gh<_i470.GetBrandById>(),
        gh<_i64.WatchAllBrands>(),
        gh<_i432.CreateBrand>(),
        gh<_i1028.UpdateBrand>(),
        gh<_i725.DeleteBrand>(),
      ),
    );
    gh.factory<_i949.LicenseBloc>(
      () => _i949.LicenseBloc(
        gh<_i835.GetCurrentLicense>(),
        gh<_i328.ValidateLicense>(),
        gh<_i656.ImportLicenseFile>(),
        gh<_i610.ActivateLicense>(),
        gh<_i332.RenewLicense>(),
        gh<_i280.GetLicensedDevices>(),
        gh<_i761.DeactivateDevice>(),
      ),
    );
    gh.lazySingleton<_i953.CancelCashierShift>(
      () => _i953.CancelCashierShift(gh<_i753.CashierShiftsRepository>()),
    );
    gh.lazySingleton<_i941.CloseCashierShift>(
      () => _i941.CloseCashierShift(gh<_i753.CashierShiftsRepository>()),
    );
    gh.lazySingleton<_i691.GetCashierShiftById>(
      () => _i691.GetCashierShiftById(gh<_i753.CashierShiftsRepository>()),
    );
    gh.lazySingleton<_i769.GetCashierShifts>(
      () => _i769.GetCashierShifts(gh<_i753.CashierShiftsRepository>()),
    );
    gh.lazySingleton<_i7.GetOpenShiftForRegister>(
      () => _i7.GetOpenShiftForRegister(gh<_i753.CashierShiftsRepository>()),
    );
    gh.lazySingleton<_i471.OpenCashierShift>(
      () => _i471.OpenCashierShift(gh<_i753.CashierShiftsRepository>()),
    );
    gh.lazySingleton<_i813.WatchCashierShifts>(
      () => _i813.WatchCashierShifts(gh<_i753.CashierShiftsRepository>()),
    );
    gh.factory<_i805.AnalysisBloc>(
      () => _i805.AnalysisBloc(gh<_i503.BuildAnalysis>()),
    );
    gh.factory<_i805.InvoiceBloc>(
      () => _i805.InvoiceBloc(gh<_i503.BuildAnalysis>()),
    );
    gh.factory<_i212.PosHeldSalesBloc>(
      () => _i212.PosHeldSalesBloc(
        gh<_i802.GetHeldSales>(),
        gh<_i253.WatchHeldSales>(),
        gh<_i800.GetHeldSaleById>(),
        gh<_i64.GetHeldSaleItems>(),
        gh<_i1047.GetHeldSaleDetails>(),
        gh<_i460.CreateHeldSale>(),
        gh<_i586.ResumeHeldSale>(),
        gh<_i875.CancelHeldSale>(),
        gh<_i631.DeleteHeldSale>(),
        gh<_i443.InsertHeldSaleItem>(),
        gh<_i536.UpdateHeldSaleItem>(),
        gh<_i449.DeleteHeldSaleItem>(),
      ),
    );
    gh.lazySingleton<_i722.MenuCubit>(
      () => _i722.MenuCubit(gh<_i178.ArrangeMenu>()),
      dispose: (i) => i.close(),
    );
    gh.factory<_i554.ReportsBloc>(
      () => _i554.ReportsBloc(
        gh<_i313.GetSalesReport>(),
        gh<_i86.GetDailySalesReport>(),
        gh<_i233.GetTopProductsReport>(),
      ),
    );
    gh.factory<_i481.PosSettingsBloc>(
      () => _i481.PosSettingsBloc(
        getPosSettings: gh<_i838.GetPosSettings>(),
        watchPosSettings: gh<_i968.WatchPosSettings>(),
        savePosSettings: gh<_i763.SavePosSettings>(),
        updatePosSettings: gh<_i469.UpdatePosSettings>(),
        deletePosSettings: gh<_i960.DeletePosSettings>(),
      ),
    );
    gh.factory<_i505.StaffActivityLogsBloc>(
      () => _i505.StaffActivityLogsBloc(gh<_i472.ManageStaffActivityLogs>()),
    );
    gh.factory<_i939.QueueSummaryBloc>(
      () => _i939.QueueSummaryBloc(gh<_i289.ReadQueueSummary>()),
    );
    gh.factory<_i203.StaffUsersBloc>(
      () => _i203.StaffUsersBloc(gh<_i873.ManageStaffUsers>()),
    );
    gh.lazySingleton<_i1042.ResolveTerminalDevice>(
      () => _i1042.ResolveTerminalDevice(
        gh<_i201.TerminalDeviceSource>(),
        gh<_i674.GetTerminalByDeviceId>(),
      ),
    );
    gh.factory<_i861.ProductUnitsBloc>(
      () => _i861.ProductUnitsBloc(
        gh<_i248.ManageCatalog>(),
        gh<_i306.GetProductUnits>(),
        gh<_i15.WatchProductUnits>(),
        gh<_i541.GetProductUnitById>(),
        gh<_i869.InsertProductUnit>(),
        gh<_i444.UpdateProductUnit>(),
        gh<_i525.SetBaseProductUnit>(),
        gh<_i704.SetDefaultProductUnit>(),
        gh<_i101.DeleteProductUnit>(),
        gh<_i820.ToggleProductUnit>(),
      ),
    );
    gh.factory<_i249.SalesBloc>(
      () => _i249.SalesBloc(
        gh<_i276.GetAllSales>(),
        gh<_i294.GetSaleById>(),
        gh<_i934.CancelSale>(),
        gh<_i101.GetSaleItems>(),
      ),
    );
    gh.factory<_i926.StoreActions>(
      () => _i926.StoreActions(gh<_i622.WorkspaceRepository>()),
    );
    gh.factory<_i533.StockAdjustmentsBloc>(
      () => _i533.StockAdjustmentsBloc(
        gh<_i711.StockAdjustmentCrudUseCases>(),
        gh<_i311.StockAdjustmentQueryUseCases>(),
        gh<_i161.StockAdjustmentItemsUseCases>(),
        gh<_i869.StockAdjustmentWorkflowUseCases>(),
      ),
    );
    gh.factory<_i801.EntryCubit>(
      () => _i801.EntryCubit(
        gh<_i977.PrepareEntry>(),
        gh<_i248.ManageCatalog>(),
        gh<_i905.ManageGroups>(),
        gh<_i204.StaffSession>(),
      ),
    );
    gh.factory<_i255.JournalEntriesBloc>(
      () => _i255.JournalEntriesBloc(
        gh<_i398.ChangeJournalPosting>(),
        gh<_i605.GetAllJournalEntries>(),
        gh<_i605.WatchAllJournalEntries>(),
        gh<_i605.GetJournalEntryById>(),
        gh<_i605.GetJournalEntryByNumber>(),
        gh<_i605.GetJournalEntriesByStatus>(),
        gh<_i605.GetJournalEntriesByDateRange>(),
        gh<_i398.InsertJournalEntry>(),
        gh<_i398.UpdateJournalEntry>(),
        gh<_i398.DeleteJournalEntryDraft>(),
      ),
    );
    gh.factory<_i513.TaxesBloc>(
      () => _i513.TaxesBloc(
        gh<_i94.GetAllTaxes>(),
        gh<_i94.WatchAllTaxes>(),
        gh<_i94.GetActiveTaxes>(),
        gh<_i94.WatchActiveTaxes>(),
        gh<_i94.GetTaxById>(),
        gh<_i94.GetTaxByCode>(),
        gh<_i94.GetDefaultTax>(),
        gh<_i94.SearchTaxes>(),
        gh<_i215.CreateTax>(),
        gh<_i215.UpdateTax>(),
        gh<_i215.SetTaxActive>(),
        gh<_i215.DeleteTax>(),
      ),
    );
    gh.factory<_i822.CustomerPaymentsBloc>(
      () => _i822.CustomerPaymentsBloc(
        gh<_i3.InsertCustomerPayment>(),
        gh<_i35.GetAllCustomerPayments>(),
        gh<_i221.GetCustomerPaymentById>(),
        gh<_i562.GetCustomerPaymentsByCustomer>(),
        gh<_i490.WatchCustomerPayments>(),
        gh<_i637.GetCustomerTotalPayments>(),
        gh<_i750.GetCustomerPaymentAllocatedAmount>(),
        gh<_i702.GetCustomerPaymentUnallocatedAmount>(),
        gh<_i577.VoidCustomerPayment>(),
      ),
    );
    gh.factory<_i156.CashierShiftsBloc>(
      () => _i156.CashierShiftsBloc(
        gh<_i769.GetCashierShifts>(),
        gh<_i813.WatchCashierShifts>(),
        gh<_i691.GetCashierShiftById>(),
        gh<_i7.GetOpenShiftForRegister>(),
        gh<_i471.OpenCashierShift>(),
        gh<_i941.CloseCashierShift>(),
        gh<_i953.CancelCashierShift>(),
        gh<_i56.ReadShiftDirectory>(),
        gh<_i341.ResolveShiftDesk>(),
      ),
    );
    gh.lazySingleton<_i13.DeveloperSource>(
      () => _i13.DeveloperSource(
        gh<_i50.AppDatabase>(),
        gh<_i958.TrustedClockService>(),
        gh<_i410.DeviceFingerprintService>(),
        gh<_i466.LicenseRepository>(),
      ),
    );
    gh.factory<_i40.ProductsBloc>(
      () => _i40.ProductsBloc(
        catalog: gh<_i248.ManageCatalog>(),
        groups: gh<_i905.ManageGroups>(),
        imageStorageService: gh<_i703.ImageStorageService>(),
        getAllProducts: gh<_i81.GetAllProducts>(),
        watchAllProducts: gh<_i81.WatchAllProducts>(),
        getProductById: gh<_i81.GetProductById>(),
        searchProducts: gh<_i81.SearchProducts>(),
        watchProductsByCategory: gh<_i81.WatchProductsByCategory>(),
        watchProductsByBrand: gh<_i81.WatchProductsByBrand>(),
        insertProduct: gh<_i81.InsertProduct>(),
        createProductWithBaseUnit: gh<_i81.CreateProductWithBaseUnit>(),
        updateProduct: gh<_i81.UpdateProduct>(),
        deleteProduct: gh<_i81.DeleteProduct>(),
      ),
    );
    gh.factory<_i405.TerminalDeviceBloc>(
      () => _i405.TerminalDeviceBloc(
        gh<_i1042.ResolveTerminalDevice>(),
        gh<_i667.ListTerminalStores>(),
      ),
    );
    gh.lazySingleton<_i41.DeveloperRepository>(
      () => _i672.LocalDeveloperRepository(gh<_i13.DeveloperSource>()),
    );
    gh.factory<_i953.LaunchBloc>(
      () => _i953.LaunchBloc(gh<_i926.StoreActions>()),
    );
    gh.lazySingleton<_i41.DeveloperImportRepository>(
      () => _i672.LocalDeveloperImportRepository(
        gh<_i13.DeveloperSource>(),
        gh<_i41.DeveloperRepository>(),
      ),
    );
    gh.lazySingleton<_i58.DeveloperGuard>(
      () => _i58.DeveloperGuard(gh<_i41.DeveloperRepository>()),
    );
    gh.lazySingleton<_i544.LicenseGuard>(
      () => _i544.LicenseGuard(
        gh<_i466.LicenseRepository>(),
        gh<_i990.DeveloperGuard>(),
      ),
    );
    gh.factory<_i842.ActivateDeveloper>(
      () => _i842.ActivateDeveloper(
        gh<_i41.DeveloperImportRepository>(),
        gh<_i41.DeveloperRepository>(),
      ),
    );
    gh.factory<_i1043.ResetSource>(
      () => _i1043.ResetSource(
        gh<_i499.StaffStore>(),
        gh<_i58.DeveloperGuard>(),
        gh<_i44.LocalBackupDataSource>(),
        gh<_i461.BackupDatabaseSource>(),
        gh<_i85.GoogleAuthDataSource>(),
      ),
    );
    gh.factory<_i527.LoadDeveloperPanel>(
      () => _i527.LoadDeveloperPanel(gh<_i58.DeveloperGuard>()),
    );
    gh.factory<_i530.DeveloperActivationBloc>(
      () => _i530.DeveloperActivationBloc(gh<_i842.ActivateDeveloper>()),
    );
    gh.lazySingleton<_i622.ResetRepository>(
      () => _i163.LocalReset(gh<_i1043.ResetSource>()),
    );
    gh.factory<_i823.DeveloperBloc>(
      () => _i823.DeveloperBloc(gh<_i527.LoadDeveloperPanel>()),
    );
    gh.factory<_i926.ResetBusiness>(
      () => _i926.ResetBusiness(gh<_i622.ResetRepository>()),
    );
    return this;
  }
}

class _$AppModule extends _i460.AppModule {}
