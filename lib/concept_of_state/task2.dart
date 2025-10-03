import 'package:flutter/material.dart';

// StatelessWidget - product info will not change
class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10.0),
      child: ListTile(
        leading: const Icon(Icons.shopping_cart),
        title: Text(productName,
            style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Price: \$${price.toStringAsFixed(2)}"),
      ),
    );
  }
}
