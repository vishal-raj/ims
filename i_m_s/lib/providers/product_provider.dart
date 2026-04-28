import 'package:flutter/material.dart';
import 'package:i_m_s/models/product.dart';
import 'package:uuid/uuid.dart';

class ProductProvider extends ChangeNotifier {
  final _uuid = const Uuid();

  final List<Product> _products = [
    Product(
      id: '1',
      name: 'Laptop',
      quantity: 10,
      price: 50000,
      createdAt: DateTime.parse("2026-04-10"),
    ),
    Product(
      id: '2',
      name: 'Mouse',
      quantity: 50,
      price: 500,
      createdAt: DateTime.parse("2026-04-12"),
    ),
    Product(
      id: '3',
      name: 'Keyboard',
      quantity: 10,
      price: 1500,
      createdAt: DateTime.parse("2026-04-14"),
    ),
    Product(
      id: '4',
      name: 'Cable',
      quantity: 5,
      price: 600,
      createdAt: DateTime.parse("2026-04-15"),
    ),
    Product(
      id: '5',
      name: 'Monitor',
      quantity: 4,
      price: 15000,
      createdAt: DateTime.parse("2026-04-16"),
    ),
    Product(
      id: '6',
      name: 'CPU',
      quantity: 3,
      price: 25000,
      createdAt: DateTime.parse("2026-04-17"),
    ),
  ];

  List<Product> get products => _products;

  void addProduct(String name, int qty, double price) {
    _products.add(
      Product(id: _uuid.v4(), name: name, quantity: qty, price: price),
    );
    notifyListeners();
  }

  void updateProduct(Product p, String name, int qty, double price) {
    p.name = name;
    p.quantity = qty;
    p.price = price;
    p.updatedAt = DateTime.now();
    notifyListeners();
  }

  void stockIn(Product p, int qty) {
    p.quantity += qty;
    notifyListeners();
  }

  void stockOut(Product p, int qty) {
    p.quantity -= qty;
    notifyListeners();
  }
}
