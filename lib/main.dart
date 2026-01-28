import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/keanggotaan_page.dart';
import 'pages/katalog_buku_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  static const Color brown = Color(0xFF7A4A00);
  static const Color gold = Color(0xFFD4AF37);

  final List<Widget> _pages = const [
    HomePage(),
    KeanggotaanPage(),
    KatalogBukuPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: gold,
        unselectedItemColor: brown.withOpacity(0.6),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Keanggotaan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Katalog Buku',
          ),
        ],
      ),
    );
  }
}
