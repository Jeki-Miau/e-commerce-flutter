import 'package:flutter/material.dart';

import '../models/product.dart';

/// Class terpisah (bukan for-loop di ItemsWidget) karena tiap kartu perlu
/// terima Product individual dan mengirim argumen saat tap.
///
/// Angka dan warna di sini sama persis spesifikasi modul — jangan diubah.
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 15, right: 15, top: 8),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: const Color(0xFF4C53A5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '-${product.discountPercent}%',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Icon(Icons.favorite_border, color: Colors.red),
            ],
          ),
          InkWell(
            // DEVIASI 2 (lihat PRD): modul asli pushNamed ke "itemsPage"
            // tanpa arguments, halaman tujuannya sendiri tidak pernah
            // didefinisikan. Diperbaiki ke '/product-detail' dengan Product
            // benar-benar terkirim lewat arguments.
            onTap: () => Navigator.pushNamed(
              context,
              '/product-detail',
              arguments: product,
            ),
            child: Container(
              margin: const EdgeInsets.all(10),
              child: Image.asset(
                product.imageUrl,
                height: 100,
                width: 100,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 100,
                  width: 100,
                  color: const Color(0xFFEDFCF2),
                  child: const Icon(
                    Icons.image_not_supported_outlined,
                    color: Color(0xFF4C53A5),
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.only(bottom: 8),
            alignment: Alignment.centerLeft,
            child: Text(
              product.name,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF4C53A5),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Container(
            alignment: Alignment.centerLeft,
            child: Text(
              product.description,
              style: const TextStyle(fontSize: 14, color: Color(0xFF4C53A5)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '\$${product.price.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4C53A5),
                  ),
                ),
                const Icon(
                  Icons.shopping_cart,
                  size: 20,
                  color: Color(0xFF4C53A5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
