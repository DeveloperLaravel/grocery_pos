import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';

class AppNavigation {
  AppNavigation._();

  // =====================================================
  // Validation
  // =====================================================

  static String _id(int value, String field) {
    if (value <= 0) {
      throw ArgumentError.value(
        value,
        field,
        'يجب أن يكون المعرف أكبر من صفر',
      );
    }

    return value.toString();
  }

  static void _validateCashContext({
    required int shiftId,
    required int registerId,
  }) {
    if (shiftId <= 0 || registerId <= 0) {
      throw ArgumentError(
        'معرف الوردية والصندوق يجب أن يكونا أكبر من صفر',
      );
    }
  }

  // =====================================================
  // Main Navigation
  // goNamed: الانتقال بين الفروع الرئيسية
  // =====================================================

  static void home(BuildContext context) {
    context.goNamed(AppRoutes.home);
  }

  static void pos(BuildContext context) {
    context.goNamed(AppRoutes.pos);
  }

  static void stores(BuildContext context) {
    context.goNamed(AppRoutes.stores);
  }

  static void products(BuildContext context) {
    context.goNamed(AppRoutes.products);
  }

  static void paymentMethods(BuildContext context) {
    context.goNamed(AppRoutes.paymentMethods);
  }

  static void customers(BuildContext context) {
    context.goNamed(AppRoutes.customers);
  }

  static void suppliers(BuildContext context) {
    context.goNamed(AppRoutes.suppliers);
  }

  static void purchaseOrders(BuildContext context) {
    context.goNamed(AppRoutes.purchaseOrders);
  }

  static void inventory(BuildContext context) {
    context.goNamed(AppRoutes.inventory);
  }

  static void sales(BuildContext context) {
    context.goNamed(AppRoutes.sales);
  }

  static void expenses(BuildContext context) {
    context.goNamed(AppRoutes.expenses);
  }

  static void expenseCategories(BuildContext context) {
    context.goNamed(AppRoutes.expenseCategories);
  }

  // =====================================================
  // Products
  // =====================================================

  static void productAdd(BuildContext context) {
    context.pushNamed(AppRoutes.productAdd);
  }

  static void productDetails(
    BuildContext context,
    int id,
  ) {
    context.pushNamed(
      AppRoutes.productDetails,
      pathParameters: {
        'id': _id(id, 'productId'),
      },
    );
  }

  static void productEdit(
    BuildContext context,
    int id,
  ) {
    context.pushNamed(
      AppRoutes.productEdit,
      pathParameters: {
        'id': _id(id, 'productId'),
      },
    );
  }

  static void productImages(
    BuildContext context,
    int productId,
  ) {
    context.pushNamed(
      AppRoutes.productImages,
      pathParameters: {
        'id': _id(productId, 'productId'),
      },
    );
  }

  static Future<void> productUnits(
    BuildContext context, {
    required int productId,
    required String productName,
  }) {
    return context.pushNamed(
      AppRoutes.productUnits,
      pathParameters: {
        'id': _id(productId, 'productId'),
      },
      extra: productName,
    );
  }

  static void productBarcodes(
    BuildContext context, {
    required int productId,
    required String productName,
  }) {
    context.pushNamed(
      AppRoutes.productBarcodes,
      pathParameters: {
        'id': _id(productId, 'productId'),
      },
      extra: productName,
    );
  }

  static void categories(BuildContext context) {
    context.pushNamed(AppRoutes.categories);
  }

  static void brands(BuildContext context) {
    context.pushNamed(AppRoutes.brands);
  }

  // =====================================================
  // Stores
  // =====================================================

  static void productStocks(
    BuildContext context, {
    required int storeId,
    String? storeName,
  }) {
    context.pushNamed(
      AppRoutes.productStocks,
      pathParameters: {
        'storeId': _id(storeId, 'storeId'),
      },
      extra: storeName,
    );
  }

  // =====================================================
  // Inventory
  // =====================================================

  static void stockMovements(BuildContext context) {
    context.pushNamed(AppRoutes.stockMovements);
  }

  static void lowStock(BuildContext context) {
    context.pushNamed(AppRoutes.lowStock);
  }

  static void stockTransfers(BuildContext context) {
    context.pushNamed(AppRoutes.stockTransfers);
  }

  static void stockCounts(BuildContext context) {
    context.pushNamed(AppRoutes.stockCounts);
  }

  static void stockAdjustments(BuildContext context) {
    context.pushNamed(AppRoutes.stockAdjustments);
  }

  // =====================================================
  // Sales
  // =====================================================

  static void saleDetails(
    BuildContext context,
    int id,
  ) {
    context.pushNamed(
      AppRoutes.saleDetails,
      pathParameters: {
        'id': _id(id, 'saleId'),
      },
    );
  }

  static void salePrint(
    BuildContext context,
    int id,
  ) {
    context.pushNamed(
      AppRoutes.salePrint,
      pathParameters: {
        'id': _id(id, 'saleId'),
      },
    );
  }

  // =====================================================
  // POS - Terminals
  // =====================================================

  static Future<Object?> posTerminalDetails(
    BuildContext context, {
    required int terminalId,
    required Object terminal,
  }) {
    return context.pushNamed<Object?>(
      AppRoutes.posTerminalDetails,
      pathParameters: {
        'id': _id(terminalId, 'terminalId'),
      },
      extra: terminal,
    );
  }

  // =====================================================
  // POS - Cashier Shifts
  // =====================================================

  static void cashierShifts(BuildContext context) {
    context.pushNamed(AppRoutes.cashierShifts);
  }

  // =====================================================
  // POS - Cash Movements
  // =====================================================

  static void cashMovements(
    BuildContext context, {
    int? shiftId,
    int? registerId,
  }) {
    if ((shiftId == null) != (registerId == null)) {
      throw ArgumentError(
        'يجب تمرير معرف الوردية والصندوق معاً',
      );
    }

    if (shiftId != null && registerId != null) {
      _validateCashContext(
        shiftId: shiftId,
        registerId: registerId,
      );
    }

    context.pushNamed(
      AppRoutes.cashMovements,
      extra: {
        if (shiftId != null) 'shiftId': shiftId,
        if (registerId != null) 'registerId': registerId,
      },
    );
  }

  static void addCashMovement(
    BuildContext context, {
    required int shiftId,
    required int registerId,
  }) {
    _validateCashContext(
      shiftId: shiftId,
      registerId: registerId,
    );

    context.pushNamed(
      AppRoutes.addCashMovement,
      extra: {
        'shiftId': shiftId,
        'registerId': registerId,
      },
    );
  }

  static void cashMovementDetails(
    BuildContext context,
    int movementId,
  ) {
    context.pushNamed(
      AppRoutes.cashMovementDetails,
      pathParameters: {
        'id': _id(movementId, 'movementId'),
      },
    );
  }

  // =====================================================
  // POS - Cash Registers
  // =====================================================

  static void cashRegisters(
    BuildContext context, {
    required int storeId,
    required int terminalId,
  }) {
    context.pushNamed(
      AppRoutes.cashRegisters,
      pathParameters: {
        'storeId': _id(storeId, 'storeId'),
        'terminalId': _id(terminalId, 'terminalId'),
      },
    );
  }

  // =====================================================
  // POS - Settings
  // =====================================================

  static void posSettings(
    BuildContext context, {
    required int terminalId,
    required int storeId,
  }) {
    context.pushNamed(
      AppRoutes.posSettings,
      pathParameters: {
        'terminalId': _id(terminalId, 'terminalId'),
        'storeId': _id(storeId, 'storeId'),
      },
    );
  }

  // =====================================================
  // POS - Held Sales
  // =====================================================

  static void heldSales(
    BuildContext context, {
    required int terminalId,
    required int registerId,
    required int cashierId,
  }) {
    context.pushNamed(
      AppRoutes.posHeldSales,
      pathParameters: {
        'terminalId': _id(terminalId, 'terminalId'),
        'registerId': _id(registerId, 'registerId'),
        'cashierId': _id(cashierId, 'cashierId'),
      },
    );
  }

  static void heldSaleDetails(
    BuildContext context, {
    required int terminalId,
    required int registerId,
    required int cashierId,
    required int heldSaleId,
  }) {
    context.pushNamed(
      AppRoutes.posHeldSaleDetails,
      pathParameters: {
        'terminalId': _id(terminalId, 'terminalId'),
        'registerId': _id(registerId, 'registerId'),
        'cashierId': _id(cashierId, 'cashierId'),
        'heldSaleId': _id(heldSaleId, 'heldSaleId'),
      },
    );
  }

  // =====================================================
  // Suppliers
  // =====================================================

  static void supplierProducts(
    BuildContext context,
    int supplierId,
  ) {
    context.pushNamed(
      AppRoutes.supplierProducts,
      pathParameters: {
        'supplierId': _id(supplierId, 'supplierId'),
      },
    );
  }

  static void supplierProductAdd(
    BuildContext context,
    int supplierId,
  ) {
    context.pushNamed(
      AppRoutes.supplierProductAdd,
      pathParameters: {
        'supplierId': _id(supplierId, 'supplierId'),
      },
    );
  }

  static void supplierProductDetails(
    BuildContext context, {
    required int supplierId,
    required int productId,
    Object? product,
  }) {
    context.pushNamed(
      AppRoutes.supplierProductDetails,
      pathParameters: {
        'supplierId': _id(supplierId, 'supplierId'),
        'id': _id(productId, 'productId'),
      },
      extra: product,
    );
  }

  static void supplierProductEdit(
    BuildContext context, {
    required int supplierId,
    required Object product,
  }) {
    context.pushNamed(
      AppRoutes.supplierProductEdit,
      pathParameters: {
        'supplierId': _id(supplierId, 'supplierId'),
      },
      extra: product,
    );
  }

  // =====================================================
  // Purchases
  // =====================================================

  static void purchaseOrderDetails(
    BuildContext context, {
    required int orderId,
    required Object order,
  }) {
    context.pushNamed(
      AppRoutes.purchaseOrderDetails,
      pathParameters: {
        'orderId': _id(orderId, 'orderId'),
      },
      extra: order,
    );
  }

  static void purchaseReceipts(
    BuildContext context,
    int orderId,
  ) {
    context.pushNamed(
      AppRoutes.purchaseReceipts,
      pathParameters: {
        'orderId': _id(orderId, 'orderId'),
      },
    );
  }

  static void purchasePayments(
    BuildContext context,
    int orderId,
  ) {
    context.pushNamed(
      AppRoutes.purchasePayments,
      pathParameters: {
        'orderId': _id(orderId, 'orderId'),
      },
    );
  }

  // =====================================================
  // Finance
  // =====================================================

  static void expenseCategoryAdd(BuildContext context) {
    context.pushNamed(AppRoutes.expenseCategoryAdd);
  }

  static void expenseCategoryDetails(
    BuildContext context,
    int categoryId,
  ) {
    context.pushNamed(
      AppRoutes.expenseCategoryDetails,
      pathParameters: {
        'categoryId': _id(categoryId, 'categoryId'),
      },
    );
  }

  static void expenseCategoryEdit(
    BuildContext context, {
    required int categoryId,
    Object? category,
  }) {
    context.pushNamed(
      AppRoutes.expenseCategoryEdit,
      pathParameters: {
        'categoryId': _id(categoryId, 'categoryId'),
      },
      extra: category,
    );
  }

  // =====================================================
  // Standalone Pages
  // =====================================================

  static void returns(BuildContext context) {
    context.pushNamed(AppRoutes.returns);
  }

  static void reports(BuildContext context) {
    context.pushNamed(AppRoutes.reports);
  }

  static void settings(BuildContext context) {
    context.pushNamed(AppRoutes.settings);
  }

  static void backup(BuildContext context) {
    context.pushNamed(AppRoutes.backup);
  }

  // =====================================================
  // Back Navigation
  // =====================================================

  static void back(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.goNamed(AppRoutes.home);
    }
  }
}
