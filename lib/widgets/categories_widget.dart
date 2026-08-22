import 'package:flutter/material.dart';

/// Angka dan warna di sini sama persis spesifikasi modul — jangan diubah.
///
/// CATATAN: nama kategori ke-4 'Elektronic' (bukan 'Electronic') diambil
/// literal dari spec code block — modul asli sendiri tidak konsisten soal
/// ejaan ini di bagian lain.
class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  static const List<String> categories = [
    'Outfit',
    'Makanan',
    'Skincare',
    'Elektronic',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < categories.length; i++)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(
                vertical: 5,
                horizontal: 10,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Image.asset(
                    'images/categories/${i + 1}.jpg',
                    width: 40,
                    height: 40,
                    // Kunci ke 40x40 kalau asset gagal load, supaya tidak
                    // mengulang bug overflow yang sama seperti di Cart.
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 40,
                      height: 40,
                      color: const Color(0xFFEDFCF2),
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        size: 18,
                        color: Color(0xFF4C53A5),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    categories[i],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                      color: Color(0xFF4C53A5),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
