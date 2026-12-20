import 'package:injectable/injectable.dart';

@lazySingleton
class TrustedClockService {
  DateTime now() {
    return DateTime.now().toUtc();
  }
}