import 'package:flutter/material.dart';
import 'package:i_m_s/models/product.dart';
import 'package:i_m_s/routes/route_path.dart';

class ProductItemCard extends StatelessWidget {
  final Product product;

  const ProductItemCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final p = product;

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 5),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: Colors.indigo,
                child: Text(
                  p.name[0].toUpperCase(),
                  style: const TextStyle(color: Colors.white),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text("₹${p.price}"),
                    Text(p.createdAtFormatted),
                  ],
                ),
              ),

              _qtyChip(p),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pushNamed(RoutePath.addEditProductScreen, arguments: p);
                },
              ),
              IconButton(
                icon: const Icon(Icons.swap_horiz),
                onPressed: () {
                  Navigator.of(
                    context,
                  ).pushNamed(RoutePath.stockScreen, arguments: p);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _qtyChip(Product p) {
    final isLow = p.quantity < 5;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: isLow
            ? Colors.red.withValues(alpha: 0.1)
            : Colors.green.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        "Qty: ${p.quantity}",
        style: TextStyle(color: isLow ? Colors.red : Colors.green),
      ),
    );
  }
}
