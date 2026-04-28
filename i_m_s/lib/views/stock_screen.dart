import 'package:flutter/material.dart';
import 'package:i_m_s/models/product.dart';
import 'package:i_m_s/providers/product_provider.dart';
import 'package:provider/provider.dart';

class StockScreen extends StatefulWidget {
  final Product product;
  const StockScreen({super.key, required this.product});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  final qtyCtrl = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ProductProvider>();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(width: 10),
                const Text(
                  "Stock Management",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Text(
                      widget.product.name[0].toUpperCase(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.product.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text("₹${widget.product.price}"),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: widget.product.quantity < 10
                          ? Colors.red.withValues(alpha: 0.1)
                          : Colors.green.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Qty: ${widget.product.quantity}",
                      style: TextStyle(
                        color: widget.product.quantity < 10
                            ? Colors.red
                            : Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Center(
              child: Container(
                width: 400,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    TextField(
                      controller: qtyCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Enter Quantity",
                        prefixIcon: const Icon(Icons.numbers),
                        filled: true,
                        fillColor: Colors.grey[100],
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () async {
                                    final qty = int.tryParse(qtyCtrl.text);

                                    if (qty == null) {
                                      _showError("Please enter quantity");
                                      return;
                                    }

                                    if (qty <= 0) {
                                      _showError(
                                        "Quantity must be greater than 0",
                                      );
                                      return;
                                    }

                                    setState(() => isLoading = true);
                                    await Future.delayed(
                                      const Duration(milliseconds: 500),
                                    );

                                    provider.stockIn(widget.product, qty);

                                    _success("Stock Added");
                                  },
                            icon: const Icon(Icons.add),
                            label: const Text("Stock In"),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: isLoading
                                ? null
                                : () async {
                                    final qty = int.tryParse(qtyCtrl.text);

                                    if (qty == null) {
                                      _showError("Please enter quantity");
                                      return;
                                    }

                                    if (qty <= 0) {
                                      _showError(
                                        "Quantity must be greater than 0",
                                      );
                                      return;
                                    }

                                    if (qty > widget.product.quantity) {
                                      _showError("Not enough stock available");
                                      return;
                                    }

                                    try {
                                      setState(() => isLoading = true);

                                      await Future.delayed(
                                        const Duration(milliseconds: 500),
                                      );

                                      provider.stockOut(widget.product, qty);

                                      _success("Stock Removed");
                                    } catch (e) {
                                      _showError("Insufficient stock");
                                    }
                                  },
                            icon: const Icon(Icons.remove),
                            label: const Text("Stock Out"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _success(String msg) {
    setState(() => isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

    Navigator.pop(context);
  }

  void _showError(String msg) {
    setState(() => isLoading = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(backgroundColor: Colors.red, content: Text(msg)));
  }
}
