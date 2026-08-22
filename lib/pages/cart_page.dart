import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/cart_item.dart';
import '../widgets/cart_app_bar.dart';
import '../widgets/cart_bottom_nav_bar.dart';
import '../widgets/cart_item_tile.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // Copy, bukan referensi langsung ke dummyCartItems — mutasi di sini tidak
  // boleh mengubah data dummy sumber.
  final List<CartItem> _items = dummyCartItems
      .map((item) => item.copyWith())
      .toList();

  bool _showCouponInput = false;
  final _couponController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Tombol Apply harus re-render (disabled/enabled) tiap teks berubah.
    _couponController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  void _incrementQty(String id) {
    setState(() {
      final item = _items.firstWhere((item) => item.id == id);
      item.quantity++;
    });
  }

  void _decrementQty(String id) {
    setState(() {
      final item = _items.firstWhere((item) => item.id == id);
      if (item.quantity > 1) {
        item.quantity--;
      }
    });
  }

  void _removeItem(String id) {
    setState(() {
      _items.removeWhere((item) => item.id == id);
    });
  }

  double get _totalPrice {
    return _items.fold(0.0, (sum, item) => sum + item.price * item.quantity);
  }

  void _checkout() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text('Checkout belum tersedia')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CartAppBar(),
          // Expanded, bukan height:700 literal — angka 700 dari modul
          // overflow di device dengan layar lebih pendek dari (AppBar +
          // 700 + BottomAppBar 140). Expanded mengisi sisa layar apa pun
          // ukurannya; radius/warna container tetap identik spec.
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(top: 15),
              decoration: const BoxDecoration(
                color: Color(0xFFEDECF2),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(35),
                  topRight: Radius.circular(35),
                ),
              ),
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (context, index) {
                  final item = _items[index];
                  return CartItemTile(
                    item: item,
                    onIncrement: () => _incrementQty(item.id),
                    onDecrement: () => _decrementQty(item.id),
                    onDelete: () => _removeItem(item.id),
                  );
                },
              ),
            ),
          ),
          // Bagian A: komponen dasar dari kode modul Fase 2 yang terlewat
          // — toggle tampil/sembunyi input kupon.
          GestureDetector(
            onTap: () {
              setState(() => _showCouponInput = !_showCouponInput);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              padding: const EdgeInsets.all(10),
              child: Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF4C53A5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(Icons.add, color: Colors.white),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'Add Coupon Code',
                      style: TextStyle(
                        color: Color(0xFF4C53A5),
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Bagian B (Tugas Pengembangan 3.3.8): spec tidak menyebut margin
          // pembungkus untuk Row ini — ditambah horizontal:15 supaya
          // sejajar dengan Bagian A di atasnya, bukan nempel ke tepi layar.
          if (_showCouponInput)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _couponController,
                      decoration: InputDecoration(
                        hintText: 'Masukkan kode kupon',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _couponController.text.isEmpty
                        ? null
                        : () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Kupon ${_couponController.text} diterapkan',
                                ),
                              ),
                            );
                          },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4C53A5),
                    ),
                    child: const Text(
                      'Apply',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
      bottomNavigationBar: CartBottomNavBar(
        totalPrice: _totalPrice,
        onCheckout: _checkout,
      ),
    );
  }
}
