import 'package:intl/intl.dart';

class Product {
  String id;
  String name;
  int quantity;
  double price;
  DateTime createdAt;
  DateTime? updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.quantity,
    required this.price,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : createdAt = createdAt ?? DateTime.now();

  final _formatter = DateFormat("dd MMM yyyy");

  String get createdAtFormatted => _formatter.format(createdAt);

  String get updatedAtFormatted =>
      updatedAt == null ? '-' : _formatter.format(updatedAt!);
}
