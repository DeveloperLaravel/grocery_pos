String productTypeLabel(String type) {
  switch (type.toLowerCase()) {
    case 'simple':
      return 'منتج عادي';
    case 'variable':
      return 'منتج متعدد الوحدات';
    case 'service':
      return 'خدمة';
    case 'composite':
      return 'منتج مركب';
    default:
      return type;
  }
}
