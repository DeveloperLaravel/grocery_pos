import 'dart:io';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../../history.dart';
import 'injection.config.dart';

final services = GetIt.instance;
late File _ledgerFile;
@InjectableInit()
void configure(File file) {
  _ledgerFile = file;
  services.init();
}

@module
abstract class StorageModule {
  @lazySingleton
  File get ledgerFile => _ledgerFile;
  @factoryMethod
  History history(File file) => History(file);
}
