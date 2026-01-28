import 'package:flutter/material.dart';
import '../widgets/app_bar_logo.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const brown = Color(0xFF7A4A00);
  static const gold = Color(0xFFF5B700);
  static const softGold = Color(0xFFFFF6DD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// APPBAR
appBar: const AppBarLogo(),

      /// BODY
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, softGold],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const Text(
                  'Selamat Datang di',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 6),

                const Text(
                  'Perpustakaan',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),

                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [gold, brown],
                  ).createShader(bounds),
                  child: const Text(
                    'HopeReads',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                Image.asset(
                  'assets/images/hero.png',
                  height: 260,
                ),

                const SizedBox(height: 40),

                /// KEANGGOTAAN
                _menuCard(
                  icon: Icons.person,
                  title: 'Keanggotaan Saya',
                  subtitle: 'Lihat informasi tentang keanggotaanmu',
                ),

                const SizedBox(height: 20),

                /// KATALOG
                _menuCard(
                  icon: Icons.menu_book,
                  title: 'Katalog Buku',
                  subtitle: 'Lihat dan cari koleksi data buku',
                ),

                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: softGold,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: brown),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward, color: brown),
        ],
      ),
    );
  }
}
