import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_pos/features/master_data/barcodes/presentation/pages/product_barcodes_page.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('creates a PDF barcode label with an Arabic product name', () async {
    final bytes = await buildBarcodeLabel('حليب كامل الدسم', '2012345678');
    expect(String.fromCharCodes(bytes.take(5)), '%PDF-');
  });
}
