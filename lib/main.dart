import 'package:intl/date_symbol_data_local.dart';
import 'package:flutter/material.dart';

import 'package:grocery_pos/app/app.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:intl/intl.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('ar', null);
   Intl.defaultLocale = 'ar';
  // ============================================
  // Dependency Injection
  // ============================================

  await configureDependencies();

  // ============================================
  // Load App Settings
  // ============================================


  // ============================================
  // Run Application
  // ============================================

  runApp(const GroceryApp());
}
