import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../features/pos/terminals/domain/entities/pos_terminal.dart';
import '../../features/purchases/purchase_orders/domain/enums/purchase_order.dart';
import '../../features/purchases/supplier_products/domain/entities/supplier_product.dart';
import 'app_routes.dart';

class AppNavigation {
  const AppNavigation._();

  // Main Navigation

  static void home(BuildContext context) {
    context.goNamed(AppRoutes.home);
  }

  static void purchaseReceipts(
    BuildContext context,
    int purchaseOrderId,
  ) {
    context.pushNamed(
      AppRoutes.purchaseReceipts,
      pathParameters: {
        'orderId': purchaseOrderId.toString(),
      },
    );
  }

  static void purchaseOrderDetails(
    BuildContext context,
    PurchaseOrder order,
  ) {
    context.pushNamed(
      AppRoutes.purchaseOrderDetails,
      pathParameters: {'orderId': order.id.toString()},
      extra: order,
    );
  }

  static void purchasePayments(
    BuildContext context,
    int purchaseOrderId,
  ) {
    context.pushNamed(
      AppRoutes.purchasePayments,
      pathParameters: {'orderId': purchaseOrderId.toString()},
    );
  }

  static void returns(BuildContext context) {
    context.pushNamed(AppRoutes.returns);
  }

  static void supplierProducts(
    BuildContext context,
    int supplierId,
  ) {
    context.pushNamed(
      AppRoutes.supplierProducts,
      pathParameters: {
        'supplierId': supplierId.toString(),
      },
    );
  }

  static void supplierProductAdd(
    BuildContext context,
    int supplierId,
  ) {
    context.pushNamed(
      AppRoutes.supplierProductAdd,
      pathParameters: {'supplierId': supplierId.toString()},
    );
  }

  static void supplierProductDetails(
    BuildContext context,
    SupplierProduct product,
  ) {
    context.pushNamed(
      AppRoutes.supplierProductDetails,
      pathParameters: {
        'supplierId': product.supplierId.toString(),
        'id': product.id.toString(),
      },
      extra: product,
    );
  }

  static void supplierProductEdit(
    BuildContext context,
    SupplierProduct product,
  ) {
    context.pushNamed(
      AppRoutes.supplierProductEdit,
      pathParameters: {
        'supplierId': product.supplierId.toString(),
        'id': product.id.toString(),
      },
      extra: product,
    );
  }

  static void categories(BuildContext context) {
    context.pushNamed(AppRoutes.categories);
  }

  static void stores(BuildContext context) {
    context.pushNamed(AppRoutes.stores);
  }

  static void productStocks(
    BuildContext context,
    int storeId, {
    String? storeName,
  }) {
    context.pushNamed(
      AppRoutes.productStocks,
      pathParameters: {'storeId': storeId.toString()},
      extra: storeName,
    );
  }

  static void pos(BuildContext context) {
    context.goNamed(AppRoutes.pos);
  }

  static Future<bool?> posTerminalDetails(
    BuildContext context,
    PosTerminal terminal,
  ) {
    return context.pushNamed<bool>(
      AppRoutes.posTerminalDetails,
      pathParameters: {'id': terminal.id.toString()},
      extra: terminal,
    );
  }

  static void posHeldSales(
    BuildContext context, {
    required int terminalId,
    required int registerId,
    required int cashierId,
  }) {
    context.pushNamed(
      AppRoutes.posHeldSales,
      pathParameters: {
        'terminalId': terminalId.toString(),
        'registerId': registerId.toString(),
        'cashierId': cashierId.toString(),
      },
    );
  }

  static void posHeldSaleDetails(
    BuildContext context, {
    required int terminalId,
    required int registerId,
    required int cashierId,
    required int heldSaleId,
  }) {
    context.pushNamed(
      AppRoutes.posHeldSaleDetails,
      pathParameters: {
        'terminalId': terminalId.toString(),
        'registerId': registerId.toString(),
        'cashierId': cashierId.toString(),
        'heldSaleId': heldSaleId.toString(),
      },
    );
  }

  // Master Data

  static void brands(BuildContext context) {
    context.goNamed(AppRoutes.brands);
  }

  static void products(BuildContext context) {
    context.goNamed(AppRoutes.products);
  }

  static void productBarcodes(
    BuildContext context,
    int productId, {
    String? productName,
  }) {
    context.pushNamed(
      AppRoutes.productBarcodes,
      pathParameters: {
        'id': productId.toString(),
      },
      extra: productName,
    );
  }

  static void productUnits(
    BuildContext context,
    int productId, {
    String? productName,
  }) {
    context.pushNamed(
      AppRoutes.productUnits,
      pathParameters: {
        'id': productId.toString(),
      },
      extra: productName,
    );
  }

  static void inventory(BuildContext context) {
    context.goNamed(AppRoutes.inventory);
  }

  static void sales(BuildContext context) {
    context.goNamed(AppRoutes.sales);
  }

  static void expenseCategories(BuildContext context) {
    context.goNamed(AppRoutes.expenseCategories);
  }

  // Inventory

  static void stockMovements(BuildContext context) {
    context.pushNamed(AppRoutes.stockMovements);
  }

  static void lowStock(BuildContext context) {
    context.pushNamed(AppRoutes.lowStock);
  }

  static void stockCounts(BuildContext context) {
    context.pushNamed(AppRoutes.stockCounts);
  }
// POS Terminals

static void posTerminals(BuildContext context) {
  context.goNamed(AppRoutes.posTerminals);
}
  static void stockAdjustments(BuildContext context) {
    context.pushNamed(AppRoutes.stockAdjustments);
  }

  // Products

  static void addProduct(BuildContext context) {
    context.pushNamed(AppRoutes.addProduct);
  }

  static void productDetails(
    BuildContext context,
    int productId,
  ) {
    context.pushNamed(
      AppRoutes.productDetails,
      pathParameters: {'id': productId.toString()},
    );
  }

  static void editProduct(
    BuildContext context,
    int productId,
  ) {
    context.pushNamed(
      AppRoutes.editProduct,
      pathParameters: {'id': productId.toString()},
    );
  }

  // Sales
static void cashRegisters(
  BuildContext context, {
  required int storeId,
  required int terminalId,
}) {
  context.goNamed(
    AppRoutes.cashRegisters,
    pathParameters: {
      'storeId': storeId.toString(),
      'terminalId': terminalId.toString(),
    },
  );
}

static void cashierShifts(BuildContext context) {
  context.goNamed(AppRoutes.cashierShifts);
}

// =========================================
// Cash Movements
// =========================================

static void posSettings(
  BuildContext context, {
  required int terminalId,
  required int storeId,
}) {
  context.pushNamed(
    AppRoutes.posSettings,
    pathParameters: {
      'terminalId': terminalId.toString(),
      'storeId': storeId.toString(),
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
      'id': productId.toString(),
    },
  );
}
static void cashMovements(
  BuildContext context, {
  int? shiftId,
  int? registerId,
}) {
  if ((shiftId == null) != (registerId == null)) {
    throw ArgumentError(
      'shiftId and registerId must either both be provided or both be omitted.',
    );
  }

  if (shiftId != null &&
      registerId != null &&
      (shiftId <= 0 || registerId <= 0)) {
    throw ArgumentError('Shift and register IDs must be positive.');
  }

  context.pushNamed(
    AppRoutes.cashMovements,
    extra: shiftId == null
        ? null
        : {
            'shiftId': shiftId,
            'registerId': registerId,
          },
  );
}

static void addCashMovement(
  BuildContext context, {
  required int shiftId,
  required int registerId,
}) {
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
      'id': movementId.toString(),
    },
  );
}

  static void saleDetails(
    BuildContext context,
    int saleId,
  ) {
    context.pushNamed(
      AppRoutes.saleDetails,
      pathParameters: {'id': saleId.toString()},
    );
  }

  static void salePrint(
    BuildContext context,
    int saleId,
  ) {
    context.pushNamed(
      AppRoutes.salePrint,
      pathParameters: {'id': saleId.toString()},
    );
  }

  // Reports

  static void reports(BuildContext context) {
    context.pushNamed(AppRoutes.reports);
  }

  // Settings

  static void settings(BuildContext context) {
    context.pushNamed(AppRoutes.settings);
  }

  static void backup(BuildContext context) {
    context.pushNamed(AppRoutes.backup);
  }

  // Back

  static void back(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      home(context);
    }
  }
}
