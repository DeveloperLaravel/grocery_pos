import '../widgets/invoice_view.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../widgets/invoice_scope.dart';
import '../../../../app/router/app_navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sales_bloc.dart';
import '../bloc/sales_state.dart';

class SaleDetailsPage extends StatelessWidget {
  final int saleId;
  const SaleDetailsPage({super.key, required this.saleId});

  @override
  Widget build(BuildContext context) => InvoiceScope(
    saleId: saleId,
    child: BlocBuilder<SalesBloc, SalesState>(
      builder: (context, state) => InvoiceView(
        state: state,
        refresh: () => InvoiceScope.refresh(context, saleId),
        openTaxes: () => context.push('/sale-taxes/$saleId'),
        printSale: () => AppNavigation.salePrint(context, saleId),
      ),
    ),
  );
}
