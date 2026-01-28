import 'package:flutter/material.dart';
import '../widgets/app_bar_logo.dart';

class KatalogBukuPage extends StatelessWidget {
  const KatalogBukuPage({super.key});

  static const brown = Color(0xFF7A4A00);
  static const gold = Color(0xFFF5B700);
  static const softGold = Color(0xFFFFF6DD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// APPBAR (NO BACK ARROW)
appBar: const AppBarLogo(),

      /// BODY
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TITLE
                const Text(
                  'Katalog Buku',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: brown,
                  ),
                ),

                const SizedBox(height: 24),

                /// FILTER CARD
                Container(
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Filter Data',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: brown,
                        ),
                      ),

                      const SizedBox(height: 12),

                      /// SEARCH
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Cari nama buku',
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      /// DROPDOWN
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField(
                              items: const [
                                DropdownMenuItem(
                                  value: 'semua',
                                  child: Text('Semua Kategori'),
                                ),
                              ],
                              onChanged: (value) {},
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: DropdownButtonFormField(
                              items: const [
                                DropdownMenuItem(
                                  value: 'default',
                                  child: Text('Urutkan Sesuai'),
                                ),
                              ],
                              onChanged: (value) {},
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      /// BUTTON
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: gold,
                            ),
                            child: const Text(
                              'Cari',
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          const SizedBox(width: 12),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: brown),
                            ),
                            child: const Text(
                              'Reset',
                              style: TextStyle(color: brown),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                /// LIST BUKU
                _bookCard(
                  title: '5cm',
                  author: 'Donny Dhirgantoro',
                  category: 'Fiksi',
                  available: true,
                ),

                const SizedBox(height: 16),

                _bookCard(
                  title: 'Dilan 1990',
                  author: 'Pidi Baiq',
                  category: 'Fiksi',
                  available: false,
                ),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// CARD BUKU
  Widget _bookCard({
    required String title,
    required String author,
    required String category,
    required bool available,
  }) {
    return Container(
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
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: brown,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('by $author'),
                      const SizedBox(height: 4),
                      Text(
                        category,
                        style: const TextStyle(color: Colors.orange),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: available ? Colors.green : Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    available ? 'Tersedia' : 'Tidak Tersedia',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Detail Buku',
              style: TextStyle(color: brown),
            ),
          ),
        ],
      ),
    );
  }
}
