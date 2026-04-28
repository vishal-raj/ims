import 'package:flutter/material.dart';
import 'package:i_m_s/views/product_list/components/sort_dropdown.dart';

class ProductFilters extends StatelessWidget {
  final String query;
  final String sortBy;
  final Function(String) onSearch;
  final Function(String) onSort;

  const ProductFilters({
    super.key,
    required this.query,
    required this.sortBy,
    required this.onSearch,
    required this.onSort,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          SizedBox(
            width: 280,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: onSearch,
            ),
          ),

          SortDropdown(value: sortBy, onChanged: onSort),
        ],
      ),
    );
  }
}
