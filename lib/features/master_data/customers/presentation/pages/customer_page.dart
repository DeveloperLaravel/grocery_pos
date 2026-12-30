import 'customer_editor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../widgets/customer_widgets.dart';
import '../../domain/usecases/customer_counts.dart';
import '../../domain/entities/customer.dart';
import '../bloc/customer_bloc.dart';
import '../bloc/customer_event.dart';
import '../bloc/customer_state.dart';

class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});

  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<CustomerBloc>().add(const CustomerEvent.watchCustomers());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    context.read<CustomerBloc>().add(
      CustomerEvent.searchCustomers(value.trim()),
    );
  }

  void _clearSearch() {
    _searchController.clear();
    _onSearchChanged('');
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: BlocConsumer<CustomerBloc, CustomerState>(
                  listenWhen: (previous, current) =>
                      previous.successMessage != current.successMessage ||
                      previous.errorMessage != current.errorMessage,
                  listener: (context, state) {
                    final message = state.successMessage ?? state.errorMessage;

                    if (message == null || message.isEmpty) return;

                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(message),
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                  },
                  builder: (context, state) {
                    return Column(
                      children: [
                        _buildSearchField(context),
                        _buildStatistics(context, state.counts),
                        Expanded(child: _buildCustomerContent(context, state)),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'customers-add',
          onPressed: () => _openAddCustomer(context),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          icon: const Icon(Icons.person_add_alt_1),
          label: const Text('إضافة عميل'),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.primary.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.people_alt_outlined,
              color: Theme.of(context).colorScheme.primary,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'العملاء',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'إدارة بيانات العملاء وحساباتهم',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
              context.read<CustomerBloc>().add(
                const CustomerEvent.loadCustomers(),
              );
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearchChanged,
        textInputAction: TextInputAction.search,
        decoration: InputDecoration(
          hintText: 'ابحث بالاسم أو رقم الهاتف أو الكود...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: _searchController.text.isEmpty
              ? null
              : IconButton(
                  onPressed: _clearSearch,
                  icon: const Icon(Icons.close),
                ),
          filled: true,
          fillColor: Theme.of(context).cardColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.3),
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
        ),
      ),
    );
  }

  Widget _buildStatistics(BuildContext context, CustomerCounts counts) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: CustomerStatisticsCard(
              title: 'إجمالي العملاء',
              value: counts.total.toString(),
              icon: Icons.groups_outlined,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: CustomerStatisticsCard(
              title: 'النشطون',
              value: counts.active.toString(),
              icon: Icons.person_outline,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: CustomerStatisticsCard(
              title: 'غير النشطين',
              value: counts.inactive.toString(),
              icon: Icons.person_off_outlined,
              color: Theme.of(context).colorScheme.tertiary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerContent(BuildContext context, CustomerState state) {
    if (state.isLoading && state.customers.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.customers.isEmpty) {
      return CustomerErrorView(
        message: state.errorMessage!,
        onRetry: () {
          context.read<CustomerBloc>().add(const CustomerEvent.loadCustomers());
        },
      );
    }

    if (state.customers.isEmpty) {
      return EmptyCustomersView(
        hasSearch: _searchController.text.trim().isNotEmpty,
        onClear: _clearSearch,
        onAdd: () => _openAddCustomer(context),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<CustomerBloc>().add(const CustomerEvent.loadCustomers());
      },
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 100),
        itemCount: state.customers.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final customer = state.customers[index];

          return CustomerCard(
            customer: customer,
            onTap: () => _openCustomerDetails(context, customer),
            onToggleStatus: () => _toggleCustomerStatus(context, customer),
            onDelete: () => _confirmDelete(context, customer),
          );
        },
      ),
    );
  }

  void _openAddCustomer(BuildContext context) {
    editCustomer(context);
  }

  void _openCustomerDetails(BuildContext context, Customer customer) {
    editCustomer(context, customer);
  }

  void _toggleCustomerStatus(BuildContext context, Customer customer) {
    context.read<CustomerBloc>().add(
      CustomerEvent.toggleCustomerStatus(
        id: customer.id,
        isActive: !customer.isActive,
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context, Customer customer) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('حذف العميل'),
          content: Text('هل أنت متأكد من حذف العميل "${customer.name}"؟'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error,
                foregroundColor: Theme.of(context).colorScheme.onError,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      context.read<CustomerBloc>().add(
        CustomerEvent.deleteCustomer(customer.id),
      );
    }
  }
}
