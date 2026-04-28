import 'package:flutter/material.dart';
import 'package:i_m_s/models/product.dart';
import 'package:i_m_s/providers/product_provider.dart';
import 'package:provider/provider.dart';

class AddEditProductScreen extends StatefulWidget {
  final Product? product;
  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();
  final priceCtrl = TextEditingController();

  bool isLoading = false;

  @override
  void initState() {
    if (widget.product != null) {
      nameCtrl.text = widget.product!.name;
      qtyCtrl.text = widget.product!.quantity.toString();
      priceCtrl.text = widget.product!.price.toString();
    }
    super.initState();
  }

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
                Text(
                  widget.product == null ? "Add Product" : "Edit Product",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: Center(
                child: Container(
                  width: 500,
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
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: nameCtrl,
                          decoration: _input("Product Name", Icons.inventory),
                          validator: (val) =>
                              val == null || val.isEmpty ? "Required" : null,
                        ),

                        const SizedBox(height: 16),

                        TextFormField(
                          controller: qtyCtrl,
                          keyboardType: TextInputType.number,
                          decoration: _input("Quantity", Icons.numbers),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "Required";
                            }
                            if (int.tryParse(val) == null) {
                              return "Invalid number";
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 16),

                        TextFormField(
                          controller: priceCtrl,
                          keyboardType: TextInputType.number,
                          decoration: _input("Price", Icons.currency_rupee),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "Required";
                            }
                            if (double.tryParse(val) == null) {
                              return "Invalid price";
                            }
                            return null;
                          },
                        ),

                        const Spacer(),

                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Cancel"),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: isLoading
                                    ? null
                                    : () async {
                                        if (!_formKey.currentState!.validate())
                                          return;

                                        setState(() => isLoading = true);

                                        await Future.delayed(
                                          const Duration(milliseconds: 600),
                                        );

                                        if (widget.product == null) {
                                          provider.addProduct(
                                            nameCtrl.text,
                                            int.parse(qtyCtrl.text),
                                            double.parse(priceCtrl.text),
                                          );
                                        } else {
                                          provider.updateProduct(
                                            widget.product!,
                                            nameCtrl.text,
                                            int.parse(qtyCtrl.text),
                                            double.parse(priceCtrl.text),
                                          );
                                        }

                                        if (mounted) {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                widget.product == null
                                                    ? "Product Added"
                                                    : "Product Updated",
                                              ),
                                            ),
                                          );

                                          Navigator.pop(context);
                                        }
                                      },
                                child: isLoading
                                    ? const SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Text("Save"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _input(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
