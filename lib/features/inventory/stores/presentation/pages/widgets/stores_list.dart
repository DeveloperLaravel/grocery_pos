import 'package:flutter/material.dart';

import '../../../domain/entities/store.dart';
import 'store_card.dart';
import 'store_table.dart';
import 'stores_empty_state.dart';

class StoresList extends StatelessWidget {
  final List<Store> stores;
  final bool isLoading;

  final ValueChanged<Store> onDetails;
  final ValueChanged<Store> onEdit;
  final ValueChanged<Store> onSetMain;
  final ValueChanged<Store> onToggleStatus;

  final VoidCallback onAdd;

  const StoresList({
    super.key,
    required this.stores,
    required this.isLoading,
    required this.onDetails,
    required this.onEdit,
    required this.onSetMain,
    required this.onToggleStatus,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && stores.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (stores.isEmpty) {
      return StoresEmptyState(onAdd: onAdd);
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 750) {
          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stores.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final store = stores[index];

              return StoreCard(
                store: store,
                onDetails: () => onDetails(store),
                onEdit: () => onEdit(store),
                onSetMain: () => onSetMain(store),
                onToggleStatus: () => onToggleStatus(store),
              );
            },
          );
        }

        return StoreTable(
          stores: stores,
          onDetails: onDetails,
          onEdit: onEdit,
          onSetMain: onSetMain,
          onToggleStatus: onToggleStatus,
        );
      },
    );
  }
}