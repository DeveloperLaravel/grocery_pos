import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../app/di/injection.dart';
import '../bloc/sale_taxes_bloc.dart';
import '../bloc/sale_taxes_event.dart';
import '../bloc/sale_taxes_state.dart';

class SaleTaxesPage extends StatelessWidget {
  final int saleId;
  const SaleTaxesPage({super.key, required this.saleId});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) =>
            getIt<SaleTaxesBloc>()..add(SaleTaxesEvent.watch(saleId)),
        child: Scaffold(
          appBar: AppBar(title: const Text('ضرائب الفاتورة')),
          body: BlocBuilder<SaleTaxesBloc, SaleTaxesState>(
            builder: (context, state) {
              if (state.isLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state.errorMessage != null) {
                return const Center(child: Text('تعذر تحميل البيانات'));
              }
              if (state.taxes.isEmpty) {
                return const Center(child: Text('لا توجد سجلات'));
              }
              return ListView.builder(
                  itemCount: state.taxes.length,
                  itemBuilder: (_, i) {
                    final row = state.taxes[i];
                    return ListTile(
                        title: Text(row.taxName),
                        trailing: Text(row.taxAmount.toStringAsFixed(3)));
                  });
            },
          ),
        ),
      );
}
