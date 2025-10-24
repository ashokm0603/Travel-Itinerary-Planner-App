import 'package:flutter/material.dart';

class FabMenu extends StatelessWidget {
  final VoidCallback onSearch;
  final VoidCallback onFilter;

  const FabMenu({super.key, required this.onSearch, required this.onFilter});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton.small(
          heroTag: 'search',
          onPressed: onSearch,
          child: const Icon(Icons.search),
        ),
        const SizedBox(height: 8),
        FloatingActionButton.small(
          heroTag: 'filter',
          onPressed: onFilter,
          child: const Icon(Icons.filter_list),
        ),
        const SizedBox(height: 8),
        FloatingActionButton(
          heroTag: 'main',
          onPressed: () {/* primary action */},
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
