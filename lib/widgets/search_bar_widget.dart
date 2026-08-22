import 'package:flutter/material.dart';

/// Angka dan warna di sini sama persis spesifikasi modul — jangan diubah.
///
/// TIDAK ada icon search di kiri — itu Tugas Pengembangan Fase 6, sengaja
/// belum ditambahkan.
class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15),
      padding: const EdgeInsets.symmetric(horizontal: 15),
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              onChanged: onChanged,
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Search here...',
              ),
            ),
          ),
          const Icon(Icons.camera_alt, size: 27, color: Color(0xFF4C53A5)),
        ],
      ),
    );
  }
}
