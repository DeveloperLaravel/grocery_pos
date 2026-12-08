
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/database/app_database.dart';

@module
abstract class AppModule {
  // Database
  @lazySingleton
  AppDatabase get appDatabase => AppDatabase();

 

  // Shared Preferences
  @preResolve
  Future<SharedPreferences> get sharedPreferences =>
      SharedPreferences.getInstance();
}
