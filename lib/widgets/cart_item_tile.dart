import 'package:flutter/material.dart';

import '../models/cart_item.dart';

/// Satu baris item cart. Class terpisah (bukan for-loop hardcoded di
/// CartPage) karena qty dan delete harus nyata per item.
///
/// Angka dan warna di sini sama persis spesifikasi modul — jangan diubah.
class CartItemTile extends StatelessWidget {
  const CartItemTile({
    super.key,
    required this.item,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDelete,
  });

  final CartItem item;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 110,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      // TIDAK ADA boxShadow di sini, sesuai modul asli.
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: 15),
            child: Image.asset(
              item.imageUrl,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
              // Kalau asset gagal load, default error widget Flutter
              // mengabaikan width/height dan melebar ke seluruh Row
              // (penyebab overflow kanan) — kunci ke kotak 70x70.
              errorBuilder: (context, error, stackTrace) => Container(
                width: 70,
                height: 70,
                color: const Color(0xFFEDECF2),
                child: const Icon(
                  Icons.image_not_supported_outlined,
                  color: Color(0xFF4C53A5),
                ),
              ),
            ),
          ),
          // Expanded: nama produk panjang / gambar error-placeholder yang
          // lebar tidak boleh mendorong tombol qty keluar card (overflow
          // kanan). Tidak mengubah fontSize/warna, cuma batas lebar.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  item.name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4C53A5),
                  ),
                ),
                Text(
                  '\$${item.price}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4C53A5),
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: onDelete,
                child: const Icon(Icons.delete, color: Colors.red),
              ),
              Row(
                children: [
                  InkWell(
                    onTap: onIncrement,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.5),
                            spreadRadius: 1,
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.add, size: 18),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      '${item.quantity}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4C53A5),
                      ),
                    ),
                  ),
                  InkWell(
                    // Guard "tidak boleh turun di bawah 1" ada di
                    // CartPage._decrementQty, bukan di widget ini.
                    onTap: onDecrement,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withValues(alpha: 0.5),
                            spreadRadius: 1,
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.remove, size: 18),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
