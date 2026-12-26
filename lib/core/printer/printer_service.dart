import 'dart:typed_data';
import 'package:injectable/injectable.dart';
import 'package:printing/printing.dart';

@lazySingleton
class PrinterService {
  Future<bool> printPdf(Uint8List data, String name) {
    if (data.isEmpty) throw ArgumentError('المستند فارغ');
    return Printing.layoutPdf(name: name, onLayout: (_) async => data);
  }
}
