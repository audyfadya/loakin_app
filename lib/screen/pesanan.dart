import 'package:flutter/material.dart';

import 'berandachat.dart';
import 'profil.dart';
import 'utama.dart';

Route _instantRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
  );
}

// StatefulWidget digunakan agar tab filter status pesanan bisa berubah saat ditekan.
class HalamanPesanan extends StatefulWidget {
  const HalamanPesanan({super.key});

  @override
  State<HalamanPesanan> createState() => _HalamanPesananState();
}

class _HalamanPesananState extends State<HalamanPesanan> {
  // Menyimpan indeks tab filter status pesanan yang dipilih (0 = Semua).
  int _selectedTabIndex = 0;

  // Index 1 menandakan menu "Pesanan" sedang aktif di navigation bar bawah.
  final int _navIndex = 1;

  // Daftar tab filter status pesanan.
  final List<String> _tabs = ['Semua', 'Belum Bayar', 'Diproses', 'Selesai'];

  // data pesanan yang ditampilkan di halaman Pesanan.
  final List<Map<String, String>> _orders = [
    {
      'title': 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)',
      'price': 'Rp 450.000',
      'status': 'Diproses',
      'image': 'assets/salomon.png',
    },
    {
      'title': 'Hoodie Oversized Vintage Thrift Tebal',
      'price': 'Rp 120.000',
      'status': 'Belum Bayar',
      'image': 'assets/jacket.png',
    },
    {
      'title': 'Tas Selempang Kulit Asli Brand Lokal',
      'price': 'Rp 275.000',
      'status': 'Selesai',
      'image': 'assets/tory burch.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Menyaring daftar pesanan berdasarkan tab status yang sedang dipilih.
    final activeTab = _tabs[_selectedTabIndex];
    final filteredOrders = activeTab == 'Semua'
        ? _orders
        : _orders.where((order) => order['status'] == activeTab).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // ==========================================
          // 1. HEADER ATAS & TAB FILTER STATUS PESANAN
          // ==========================================
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/bg.jpg'),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.50),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                  child: Column(
                    children: [
                      // Judul halaman di bagian atas header.
                      const Center(
                        child: Text(
                          'Pesanan Saya',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Deretan tab untuk memfilter pesanan berdasarkan status.
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(_tabs.length, (index) {
                            final bool isSelected = _selectedTabIndex == index;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedTabIndex = index;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? const Color(0xFF2465F5)
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    _tabs[index],
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ==========================================
          // 2. DAFTAR KARTU PESANAN
          // ==========================================
          Expanded(
            child: filteredOrders.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada pesanan pada status ini.',
                      style: TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    // Padding bawah dilebihkan agar kartu paling bawah tidak tertutup floating navbar.
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
                    itemCount: filteredOrders.length,
                    itemBuilder: (context, index) {
                      final order = filteredOrders[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.04),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            // Thumbnail foto produk yang dipesan.
                            Container(
                              width: 68,
                              height: 68,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: AssetImage(order['image']!),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Informasi status, nama produk, dan harga.
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    order['status']!,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF2465F5),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    order['title']!,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    order['price']!,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      // ==========================================
      // 3. FLOATING NAVIGATION BAR (ANIMASI NAVBAR TETAP ADA)
      // ==========================================
      bottomNavigationBar: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Container(
          height: 65,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(4, (index) {
              final icons = [
                Icons.home_rounded,
                Icons.star_rounded,
                Icons.chat_bubble_outline_rounded,
                Icons.person_outline_rounded,
              ];

              final labels = ['Beranda', 'Pesanan', 'Chat', 'Profil'];
              // Menandai tab Pesanan (index 1) sebagai tab aktif.
              bool isSelected = _navIndex == index;

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (index == 0) {
                    // Kembali ke halaman utama tanpa animasi transisi halaman.
                    Navigator.pushReplacement(
                      context,
                      _instantRoute(const HalamanUtama()),
                    );
                  } else if (index == 2) {
                    // Pindah ke halaman BerandaChat tanpa animasi transisi halaman.
                    Navigator.push(context, _instantRoute(const BerandaChat()));
                  } else if (index == 3) {
                    // Pindah ke halaman Profil tanpa animasi transisi halaman.
                    Navigator.push(
                      context,
                      _instantRoute(const HalamanProfil()),
                    );
                  }
                },
                // AnimatedContainer dipertahankan agar animasi pada item navbar tetap berjalan.
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  padding: EdgeInsets.symmetric(
                    horizontal: isSelected ? 16 : 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF2465F5).withValues(alpha: 0.12)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        icons[index],
                        color: isSelected
                            ? const Color(0xFF2465F5)
                            : Colors.grey,
                        size: 24,
                      ),
                      if (isSelected) ...[
                        const SizedBox(width: 6),
                        Text(
                          labels[index],
                          style: const TextStyle(
                            color: Color(0xFF2465F5),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
