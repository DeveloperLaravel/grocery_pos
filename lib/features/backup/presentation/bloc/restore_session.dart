import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class RestoreSession extends ChangeNotifier {
  bool _running = false;
  String? _notice;
  bool get locked => _running || _notice != null;
  String? get notice => _notice;
  void start() {
    _running = true;
    notifyListeners();
  }

  void finish(String? message) {
    _running = false;
    _notice = message;
    notifyListeners();
  }
}
