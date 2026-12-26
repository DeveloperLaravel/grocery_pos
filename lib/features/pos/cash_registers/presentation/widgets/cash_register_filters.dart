import 'package:flutter/material.dart';

class CashRegisterFilters extends StatelessWidget {
  final TextEditingController searchController;
  final String searchQuery;
  final bool activeOnly;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<bool> onActiveOnlyChanged;

  const CashRegisterFilters({
    super.key,
    required this.searchController,
    required this.searchQuery,
    required this.activeOnly,
    required this.onSearchChanged,
    required this.onActiveOnlyChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Wrap(
        spacing: 12,
        runSpacing: 10,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          SizedBox(
            width: 300,
            child: TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: 'ابحث بالاسم أو الرمز...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        tooltip: 'مسح البحث',
                        onPressed: () {
                          searchController.clear();
                          onSearchChanged('');
                        },
                        icon: const Icon(Icons.close),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
            ),
          ),
          FilterChip(
            label: const Text('النشطة فقط'),
            selected: activeOnly,
            onSelected: onActiveOnlyChanged,
          ),
        ],
      ),
    );
  }
}
