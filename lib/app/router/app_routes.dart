class AppRoutes {
  const AppRoutes._();

  // Main Navigation
  static const home = 'home';
  static const pos = 'pos';
  static const products = 'products';
  static const customers = 'customers';
  static const suppliers = 'suppliers';
  static const purchaseOrders = 'purchaseOrders';
  static const returns = 'returns';
  static const inventory = 'inventory';
  static const sales = 'sales';
  static const paymentMethods = 'paymentMethods';
  static const expenseCategories = 'expenseCategories';
  static const expenseCategoryAdd = 'expenseCategoryAdd';
  static const expenseCategoryDetails = 'expenseCategoryDetails';
  static const expenseCategoryEdit = 'expenseCategoryEdit';

  // Products
  static const addProduct = 'addProduct';
  static const productDetails = 'productDetails';
  static const editProduct = 'editProduct';

// Brands
  static const brands = 'brands';
  static const categories = 'categories';
  static const productBarcodes = 'productBarcodes';
  static const productUnits = 'productUnits';
  // Inventory
  static const stockMovements = 'stockMovements';
  static const stockTransfers = 'stockTransfers';
  static const lowStock = 'lowStock';
  static const stockCounts = 'stockCounts';
  static const stockAdjustments = 'stockAdjustments';
// Purchases
  static const purchaseReceipts = 'purchaseReceipts';
// Supplier Products

  static const supplierProducts = 'supplierProducts';

  static const supplierProductAdd = 'supplierProductAdd';

  static const supplierProductEdit = 'supplierProductEdit';

  static const supplierProductDetails = 'supplierProductDetails';

  static const stores = 'stores';
  static const productStocks = 'productStocks';
  static const posTerminals = 'posTerminals';
  static const posTerminalDetails = 'posTerminalDetails';
  static const String cashRegisters = 'cash-registers';
  static const String cashierShifts = 'cashier-shifts';
  static const posHeldSales = 'posHeldSales';
  static const posHeldSaleDetails = 'posHeldSaleDetails';
// Cash Movements
  static const cashMovements = 'cashMovements';
  static const addCashMovement = 'addCashMovement';
  static const cashMovementDetails = 'cashMovementDetails';
// POS Settings
  static const productImages = 'productImages';
  static const posSettings = 'posSettings';
  // Sales
  static const saleDetails = 'saleDetails';
  static const salePrint = 'salePrint';

  // Purchase Orders
  static const purchaseOrderDetails = 'purchaseOrderDetails';
  static const purchasePayments = 'purchasePayments';

  // Other
  static const reports = 'reports';
  static const settings = 'settings';
  static const backup = 'backup';
}
