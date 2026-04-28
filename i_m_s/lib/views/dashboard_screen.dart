import 'package:flutter/material.dart';
import 'package:i_m_s/providers/product_provider.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<ProductProvider>().products;

    int totalStock = products.fold(0, (sum, p) => sum + p.quantity);

    final lowStock = products.where((p) => p.quantity < 5).toList();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Dashboard",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              _buildGrid(context, products.length, totalStock, lowStock.length),

              const SizedBox(height: 30),

              const Text(
                "Low Stock Items",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 10),

              lowStock.isEmpty
                  ? _emptyState()
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: lowStock.length,
                      itemBuilder: (_, i) {
                        final p = lowStock[i];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Card(
                            child: ListTile(
                              leading: const Icon(Icons.inventory_2),
                              title: Text(p.name),
                              trailing: Text(
                                "Qty: ${p.quantity}",
                                style: const TextStyle(color: Colors.red),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(
    BuildContext context,
    int totalProducts,
    int totalStock,
    int lowStock,
  ) {
    final width = MediaQuery.of(context).size.width;

    int crossAxisCount;

    if (width < 600) {
      crossAxisCount = 1;
    } else if (width < 1000) {
      crossAxisCount = 2;
    } else {
      crossAxisCount = 3;
    }

    return GridView.count(
      crossAxisCount: crossAxisCount,
      shrinkWrap: true,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 2.5,
      children: [
        _card(
          title: 'Products',
          value: totalProducts.toString(),
          icon: Icons.inventory,
          color: Colors.blue,
        ),
        _card(
          title: 'Total Stock',
          value: totalStock.toString(),
          icon: Icons.bar_chart,
          color: Colors.green,
        ),
        _card(
          title: 'Low Stock',
          value: lowStock.toString(),
          icon: Icons.warning,
          color: Colors.red,
        ),
      ],
    );
  }

  Widget _card({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.inventory_2, size: 80, color: Colors.grey),
          SizedBox(height: 10),
          Text("No low stock items"),
        ],
      ),
    );
  }
}
