import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:path_provider/path_provider.dart';
import 'app/di/injection.dart';
import 'app/theme/theme.dart';
import 'features/dashboard/manager.dart';
import 'manager_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dir = await getApplicationSupportDirectory();
  configure(File.fromUri(dir.uri.resolve('issues.sqlite')));
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      theme: managerTheme(),
      home: BlocProvider(
        create: (_) => services<ManagerBloc>()
          ..add((
            type: ActionType.load,
            fields: <String>[],
            trustFiles: <String>[],
            source: null,
            target: null,
          )),
        child: Manager(dir: dir),
      ),
    ),
  );
}
