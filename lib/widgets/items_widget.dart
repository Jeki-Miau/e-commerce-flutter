import 'package:flutter/material.dart';

import '../models/product.dart';
import 'product_card.dart';

class ItemsWidget extends StatelessWidget {
  const ItemsWidget({super.key, required this.products});

  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      childAspectRatio: 0.68,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      shrinkWrap: true,
      children: products.map((p) => ProductCard(product: p)).toList(),
    );
  }
}
