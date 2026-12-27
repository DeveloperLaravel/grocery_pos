import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../bloc/sales_bloc.dart';
import '../bloc/sales_event.dart';
import '../bloc/sales_state.dart';

/// Each route owns its own BLoC. Both routes use the same loading rules.
class InvoiceScope extends StatelessWidget {
  final int saleId;
  final Widget child;
  const InvoiceScope({super.key, required this.saleId, required this.child});

  @override
  Widget build(BuildContext context) => BlocProvider<SalesBloc>(
    key: ValueKey(saleId),
    create: (_) => getIt<SalesBloc>()..add(SalesEvent.detailsRequested(saleId)),
    child: child,
  );

  static Future<void> refresh(BuildContext context, int saleId) {
    final bloc = context.read<SalesBloc>();
    final done = bloc.stream.where((state) => !state.isLoadingDetails)
        .take(1).drain<void>();
    bloc.add(SalesEvent.detailsRequested(saleId));
    return done;
  }
}

extension InvoiceStatus on SalesState {
  bool get awaitingInvoice => isLoadingDetails ||
      (selectedSale == null && errorMessage == null);
}
