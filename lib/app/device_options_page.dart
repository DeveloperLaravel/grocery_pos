import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'di/settings_factories.dart';
import '../features/system/synchronization/presentation/pages/device_options_page.dart';

class DeviceOptionsPage extends StatelessWidget {
  const DeviceOptionsPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => createDeviceOptionsBloc(),
    child: const DeviceOptionsView(),
  );
}
