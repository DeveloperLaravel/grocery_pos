import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:grocery_pos/app/di/injection.dart';

import '../../../../app/router/app_navigation.dart';
import '../../domain/entities/sale.dart';
import '../../domain/repositories/sales_repository.dart';


class SalesPage extends StatefulWidget {
  const SalesPage({super.key});

  @override
  State<SalesPage> createState() => _SalesPageState();
}

class _SalesPageState extends State<SalesPage> {
  final SalesRepository _repository = getIt<SalesRepository>();
  List<Sale> sales = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    if (!mounted) return;

    setState(() {
      _loading = true;
      _error = null;
    });

    final result = await _repository.getAllSales();

    if (!mounted) return;

    result.fold(
      (failure) => setState(() {
        _error = failure.toString();
        _loading = false;
      }),
      (value) => setState(() {
        sales = value;
        _loading = false;
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'الفواتير',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(onPressed: load, child: const Text('إعادة المحاولة')),
          ],
        ),
      );
    }

    if (sales.isEmpty) {
      return const Center(child: Text('لا توجد مبيعات'));
    }

    return RefreshIndicator(
      onRefresh: load,
      child: Card(
        child: ListView.separated(
          itemCount: sales.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (context, index) {
            final sale = sales[index];

            return ListTile(
              title: Text(sale.invoiceNumber),
              subtitle: Text(
                DateFormat('yyyy-MM-dd HH:mm').format(sale.createdAt),
              ),
              trailing: Text('${sale.total.toStringAsFixed(2)} د.ل'),
              onTap: () => AppNavigation.saleDetails(context, sale.id),
            );
          },
        ),
      ),
    );
  }
}
