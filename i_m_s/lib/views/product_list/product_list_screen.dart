import 'package:flutter/material.dart';
import 'package:i_m_s/models/product.dart';
import 'package:i_m_s/providers/product_provider.dart';
import 'package:i_m_s/routes/route_path.dart';
import 'package:i_m_s/views/product_list/components/empty_state.dart';
import 'package:i_m_s/views/product_list/components/product_filters.dart';
import 'package:i_m_s/views/product_list/components/product_item_card.dart';
import 'package:provider/provider.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String query = '';
  String sortBy = 'Newest';

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductProvider>();

    List<Product> products = provider.products
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    _applySorting(products);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Products",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pushNamed(RoutePath.addEditProductScreen, arguments: null);
                },
                icon: const Icon(Icons.add),
                label: const Text("Add Product"),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ProductFilters(
            query: query,
            sortBy: sortBy,
            onSearch: (val) => setState(() => query = val),
            onSort: (val) => setState(() => sortBy = val),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: products.isEmpty
                ? const EmptyState()
                : ListView.separated(
                    itemCount: products.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 10),
                    itemBuilder: (_, i) =>
                        ProductItemCard(product: products[i]),
                  ),
          ),
        ],
      ),
    );
  }

  void _applySorting(List<Product> list) {
    switch (sortBy) {
      case 'Price Low':
        list.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price High':
        list.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'Qty Low':
        list.sort((a, b) => a.quantity.compareTo(b.quantity));
        break;
      case 'Qty High':
        list.sort((a, b) => b.quantity.compareTo(a.quantity));
        break;
      case 'Newest':
        list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
      case 'Oldest':
        list.sort((a, b) => a.createdAt.compareTo(b.createdAt));
        break;
    }
  }
}
