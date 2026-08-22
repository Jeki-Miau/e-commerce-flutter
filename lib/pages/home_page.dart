import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/product.dart';
import '../widgets/categories_widget.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/items_widget.dart';
import '../widgets/search_bar_widget.dart';
import 'account_page.dart';
import 'cart_page.dart';

/// Isi tab Home. Angka dan warna di sini sama persis spesifikasi modul —
/// jangan diubah. CATATAN: 0xFFEDFCF2 di sini BEDA satu digit dari warna
/// Cart (0xFFEDECF2) — inkonsistensi di modul asli sendiri, dipertahankan
/// literal, bukan salah ketik.
class HomePageContent extends StatefulWidget {
  const HomePageContent({super.key});

  @override
  State<HomePageContent> createState() => _HomePageContentState();
}

class _HomePageContentState extends State<HomePageContent> {
  List<Product> _filteredProducts = dummyProducts;

  void _onSearchChanged(String query) {
    setState(() {
      _filteredProducts = query.isEmpty
          ? dummyProducts
          : dummyProducts
                .where(
                  (p) => p.name.toLowerCase().contains(query.toLowerCase()),
                )
                .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const HomeAppBar(),
        Container(
          padding: const EdgeInsets.only(top: 15),
          decoration: const BoxDecoration(
            color: Color(0xFFEDFCF2),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(35),
              topRight: Radius.circular(35),
            ),
          ),
          child: Column(
            children: [
              SearchBarWidget(onChanged: _onSearchChanged),
              Container(
                alignment: Alignment.centerLeft,
                margin: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                child: const Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4C53A5),
                  ),
                ),
              ),
              const CategoriesWidget(),
              Container(
                alignment: Alignment.centerLeft,
                margin: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 10,
                ),
                child: const Text(
                  'Best Selling',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4C53A5),
                  ),
                ),
              ),
              ItemsWidget(products: _filteredProducts),
            ],
          ),
        ),
      ],
    );
  }
}

/// CATATAN: nama class "Homepage" (bukan "HomePage") dipertahankan persis
/// sesuai modul asli meski menyalahi konvensi PascalCase Dart standar.
class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  // Pelengkap animasi bump/curve bawaan curved_navigation_bar (ukuran +
  // opacity icon), bukan gantinya.
  List<Widget> _navItems(int currentIndex) {
    final icons = [
      Icons.home,
      Icons.shopping_cart,
      Icons.account_circle_sharp,
    ];
    return List.generate(icons.length, (i) {
      final isActive = i == currentIndex;
      return Icon(
        icons[i],
        size: isActive ? 34 : 30,
        color: isActive ? Colors.white : Colors.white70,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: const [HomePageContent(), CartPage(), AccountPage()],
      ),
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: Colors.transparent,
        height: 70,
        color: const Color(0xFF4C53A5),
        items: _navItems(_currentIndex),
        index: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          _pageController.jumpToPage(index);
        },
      ),
    );
  }
}
