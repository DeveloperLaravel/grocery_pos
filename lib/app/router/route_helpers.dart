
import 'package:flutter/material.dart';

class RouteHelpers {
  RouteHelpers._();

  static int? positiveInt(String? value) {
    if (value == null) return null;

    final result = int.tryParse(value);

    if (result == null || result <= 0) {
      return null;
    }

    return result;
  }

  static Widget invalidParameter() {
    return const Scaffold(
      body: Center(
        child: Text('بيانات المسار غير صالحة'),
      ),
    );
  }

  static Widget missingData(String message) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            message,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
