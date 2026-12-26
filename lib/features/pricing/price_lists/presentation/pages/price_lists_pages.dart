import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../app/di/injection.dart';
import '../../../price_list_items/presentation/pages/price_lists_pages.dart';
import '../bloc/price_lists_bloc.dart';

class PriceListsScreen extends StatelessWidget {
  const PriceListsScreen({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => getIt<PriceListsBloc>(),
        child: const PriceListsPage(),
      );
}
