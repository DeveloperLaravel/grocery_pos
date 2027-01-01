import 'package:injectable/injectable.dart';

class StaffError implements Exception {
  final String message;
  const StaffError(this.message);
}

const sections = <String, String>{
  'pos': 'نقطة البيع والورديات',
  'sales': 'المبيعات والعملاء والمرتجعات',
  'products': 'المنتجات والتسعير',
  'purchase': 'المشتريات والموردون',
  'stock': 'المخزون',
  'expenses': 'المصروفات والدفع',
  'reports': 'التقارير والحسابات',
};
const paths = <String, String>{
  '/pos': 'pos',
  '/sales': 'sales',
  '/customers': 'sales',
  '/manage/returns': 'sales',
  '/returns': 'sales',
  '/products': 'products',
  '/manage/prices': 'products',
  '/manage/taxes': 'products',
  '/prices': 'products',
  '/purchase-orders': 'purchase',
  '/suppliers': 'purchase',
  '/inventory': 'stock',
  '/expenses': 'expenses',
  '/expense-categories': 'expenses',
  '/payment-methods': 'expenses',
  '/reports': 'reports',
  '/accounts': 'reports',
  '/journal': 'reports',
  '/manage/reports': 'reports',
  '/manage/accounts': 'reports',
  '/manage/journal': 'reports',
};

@lazySingleton
class StaffSession {
  int _generation = 0;
  int get generation => _generation;
  bool _pending = false;
  Future<T> authenticate<T>(Future<T> Function() work) async {
    if (_pending || id != null) throw const StaffError('تعذر بدء جلسة أخرى');
    _pending = true;
    try {
      return await work();
    } finally {
      _pending = false;
    }
  }

  int? _id;
  int? get id => _id;
  int revision = 0;
  bool _admin = false;
  bool get admin => _admin;
  Set<String> _rights = {};
  void set(int id, int rev, bool owner, Iterable<String> rights) {
    _id = id;
    revision = rev;
    _admin = owner;
    _rights = rights.toSet();
  }

  void clear() {
    _generation++;
    _id = null;
    revision = 0;
    _admin = false;
    _rights.clear();
  }

  bool allows(String path) {
    if (id == null) return false;
    if (admin || path == '/staff' || path == '/home') return true;
    if (path.startsWith('/pos/settings') ||
        path.startsWith('/pos/stores') ||
        path.startsWith('/pos/terminals')) {
      return false;
    }
    return paths.entries.any(
      (e) =>
          (path == e.key || path.startsWith('${e.key}/')) &&
          _rights.contains(e.value),
    );
  }
}
