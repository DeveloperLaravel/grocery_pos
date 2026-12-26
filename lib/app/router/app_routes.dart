class AppRoutes {
  AppRoutes._();

  // Main navigation
  static const home = 'home';
  static const pos = 'pos';
  static const stores = 'stores';
  static const products = 'products';
  static const customers = 'customers';
  static const suppliers = 'suppliers';
  static const purchaseOrders = 'purchaseOrders';
  static const inventory = 'inventory';
  static const sales = 'sales';
  static const expenses = 'expenses';
  static const expenseCategories = 'expenseCategories';
  static const paymentMethods = 'paymentMethods';

  // POS
  static const posTerminals = 'posTerminals';
  static const posTerminalDetails = 'posTerminalDetails';
  static const cashierShifts = 'cashierShifts';
  static const cashMovements = 'cashMovements';
  static const addCashMovement = 'addCashMovement';
  static const cashMovementDetails = 'cashMovementDetails';
  static const cashRegisters = 'cashRegisters';
  static const posSettings = 'posSettings';
  static const posHeldSales = 'posHeldSales';
  static const posHeldSaleDetails = 'posHeldSaleDetails';

  // Stores
  static const productStocks = 'productStocks';

  // Products
  static const productDetails = 'productDetails';
  static const productAdd = 'productAdd';
  static const productEdit = 'productEdit';
  static const productImages = 'productImages';
  static const productUnits = 'productUnits';
  static const barcodeProducts = 'barcodeProducts';
  static const productBarcodes = 'productBarcodes';
  static const categories = 'categories';
  static const brands = 'brands';

  // Suppliers
  static const supplierProducts = 'supplierProducts';
  static const supplierProductAdd = 'supplierProductAdd';
  static const supplierProductDetails = 'supplierProductDetails';
  static const supplierProductEdit = 'supplierProductEdit';

  // Purchases
  static const purchaseOrderDetails = 'purchaseOrderDetails';
  static const purchaseReceipts = 'purchaseReceipts';
  static const purchasePayments = 'purchasePayments';

  // Inventory
  static const stockMovements = 'stockMovements';
  static const stockTransfers = 'stockTransfers';
  static const lowStock = 'lowStock';
  static const stockCounts = 'stockCounts';
  static const stockAdjustments = 'stockAdjustments';

  // Sales
  static const saleDetails = 'saleDetails';
  static const salePrint = 'salePrint';

  // Expense categories
  static const expenseCategoryAdd = 'expenseCategoryAdd';
  static const expenseCategoryDetails = 'expenseCategoryDetails';
  static const expenseCategoryEdit = 'expenseCategoryEdit';

  static const developer = 'developer';
  static const returns = 'returns';
  static const reports = 'reports';
  static const settings = 'settings';
  static const backup = 'backup';
  static const licenseActivation = 'licenseActivation';
  static const licenseDevices = 'licenseDevices';
  static const subscription = 'licenseSubscription';
  static const licenseStatus = 'licenseStatus';
}
