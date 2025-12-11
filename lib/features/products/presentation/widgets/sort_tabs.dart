import 'package:flutter/material.dart';
import 'package:nikey/features/products/domain/entities/product_sort.dart';

class SortTabs extends StatelessWidget {
  final SortType currentSort;
  final void Function(SortType) onSortChanged;

  const SortTabs({
    super.key,
    required this.currentSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: SortType.values.map((sort) {
        final isSelected = sort == currentSort;
        return GestureDetector(
          onTap: () => onSortChanged(sort),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue : Colors.grey[300],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              sort.name, // می‌توانید mapping فارسی هم داشته باشید
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
