import 'package:flutter/material.dart';

import 'berandachat.dart';
import 'checkout.dart';
import 'detail.dart';
import 'keranjang.dart';
import 'notifikasi.dart';
import 'pesanan.dart';
import 'profil.dart';
import 'room.dart';
import 'search.dart';

class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // Warna biru utama aplikasi disimpan di satu variabel agar tidak diketik berulang kali.
  static const _primaryBlue = Color(0xFF2465F5);

  // Menyimpan indeks tab aktif pada navbar bawah (0 = Beranda).
  int _currentIndex = 0;

  // Helper navigasi instan (tanpa animasi) agar tidak perlu menulis Navigator.push berulang kali.
  void _goTo(Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, _, _) => page,
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
      ),
    );
  }

  // Helper dekorasi wadah putih + bayangan halus untuk kartu, ikon, search bar, dan navbar.
  BoxDecoration _whiteBox({double radius = 16, bool isCircle = false, double shadow = 0.04}) {
    return BoxDecoration(
      color: Colors.white,
      shape: isCircle ? BoxShape.circle : BoxShape.rectangle,
      borderRadius: isCircle ? null : BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: shadow),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildTopHeader(), // Header atas: sapaan, keranjang, notifikasi, search & kategori.
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 90),
              child: Column(
                children: [
                  _buildSectionHeader(), // Judul section "Rekomendasi Untukmu".
                  const SizedBox(height: 16),
                  _buildProductGrid(), // Grid 2 kolom daftar produk.
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildFloatingNavbar(), // Navbar kapsul melayang di bawah.
    );
  }

  // --- 1. HEADER LENGKUNG ATAS ---
  Widget _buildTopHeader() {
    return Container(
      decoration: BoxDecoration(
        // Melengkungkan sudut bawah kiri & kanan sekaligus dalam 1 baris.
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
        image: DecorationImage(
          image: const AssetImage('assets/bg.jpg'),
          fit: BoxFit.cover,
          // Lapisan putih transparan 50% langsung pada gambar (tanpa butuh Container bertumpuk).
          colorFilter: ColorFilter.mode(Colors.white.withValues(alpha: 0.50), BlendMode.srcOver),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 35, 20, 30),
          child: Column(
            children: [
              _buildGreetingRow(),
              const SizedBox(height: 24),
              _buildSearchBar(),
              const SizedBox(height: 28),
              _buildCategories(),
            ],
          ),
        ),
      ),
    );
  }

  // Baris sapaan kiri + tombol ikon keranjang & notifikasi di kanan.
  Widget _buildGreetingRow() {
    return Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Hai, Sobat Loakin!', style: TextStyle(fontSize: 15, color: Colors.black54)),
              SizedBox(height: 6),
              Text(
                'Yuk Temuin Gaya mu di Loakin!',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900, color: Colors.black87, height: 1.2),
              ),
            ],
          ),
        ),
        _circleIcon(Icons.shopping_cart_outlined, () => _goTo(const HalamanKeranjang())),
        const SizedBox(width: 8),
        _circleIcon(Icons.notifications_none, () => _goTo(const HalamanNotifikasi())),
      ],
    );
  }

  // Helper tombol lingkaran putih.
  Widget _circleIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: _whiteBox(isCircle: true, shadow: 0.03),
        child: Icon(icon, color: Colors.black87, size: 22),
      ),
    );
  }

  // Bilah pencarian yang mengarah ke HalamanSearch saat diketuk.
  Widget _buildSearchBar() {
    return GestureDetector(
      onTap: () => _goTo(const HalamanSearch()),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: _whiteBox(radius: 30),
        child: const Row(
          children: [
            Icon(Icons.search, color: Colors.grey, size: 22),
            SizedBox(width: 8),
            Expanded(
              child: Text('Cari produk...', style: TextStyle(color: Colors.grey, fontSize: 13)),
            ),
            Icon(Icons.tune, color: Colors.black, size: 22),
          ],
        ),
      ),
    );
  }

  // Deretan 4 kategori produk horizontal.
  Widget _buildCategories() {
    final categories = [
      (icon: Icons.grid_view_rounded, name: 'Semua'),
      (icon: Icons.snowshoeing, name: 'Sepatu'),
      (icon: Icons.checkroom, name: 'Pakaian'),
      (icon: Icons.shopping_bag_outlined, name: 'Tas'),
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: categories.map((cat) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: _whiteBox(shadow: 0.05),
              child: Icon(cat.icon, color: Colors.black87, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              cat.name,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
            ),
          ],
        );
      }).toList(),
    );
  }

  // --- 2. JUDUL SECTION & GRID PRODUK ---
  Widget _buildSectionHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Rekomendasi Untukmu',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        Text(
          'Lihat Semua',
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: _primaryBlue),
        ),
      ],
    );
  }

  Widget _buildProductGrid() {
    final products = [
      (title: 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)', price: 'Rp 450.000', image: 'assets/salomon.png'),
      (title: 'Memphis Origins - Shinigami Varsity Jacket', price: 'Rp 120.000', image: 'assets/jacket.png'),
      (title: 'Tory Burch Miller Brown Leather', price: 'Rp 275.000', image: 'assets/tory burch.png'),
      (title: 'Pull & Bear Gray Jeans (Size 33)', price: 'Rp 350.000', image: 'assets/pulbear.png'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.60,
      ),
      itemBuilder: (context, index) {
        final item = products[index];
        final isFirst = index == 0; // Hanya kartu pertama yang aktif untuk prototipe.

        return GestureDetector(
          onTap: isFirst ? () => _goTo(HalamanDetail(title: item.title, price: item.price, image: item.image)) : null,
          child: Container(
            decoration: _whiteBox(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar produk di bagian atas kartu.
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                      image: DecorationImage(image: AssetImage(item.image), fit: BoxFit.cover),
                    ),
                  ),
                ),
                // Nama, harga, dan tombol Nego & Beli.
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black87),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.price,
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: _primaryBlue),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          // Tombol Nego -> membuka RoomChat dengan box nego aktif.
                          Expanded(
                            child: OutlinedButton(
                              onPressed: isFirst
                                  ? () => _goTo(
                                      RoomChat(
                                        partnerName: 'Toko Lari Bandung',
                                        productName: item.title,
                                        avatarImage: item.image,
                                        productPrice: item.price,
                                        showNegoBox: true,
                                      ),
                                    )
                                  : () {},
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.zero,
                                side: const BorderSide(color: _primaryBlue),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Nego', style: TextStyle(fontSize: 11, color: _primaryBlue)),
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Tombol Beli -> membuka HalamanCheckout.
                          Expanded(
                            child: ElevatedButton(
                              onPressed: isFirst
                                  ? () =>
                                        _goTo(HalamanCheckout(title: item.title, price: item.price, image: item.image))
                                  : () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primaryBlue,
                                padding: EdgeInsets.zero,
                                elevation: 0,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              ),
                              child: const Text('Beli', style: TextStyle(fontSize: 11, color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // --- 3. FLOATING NAVIGATION BAR BAWAH ---
  Widget _buildFloatingNavbar() {
    final items = [
      (icon: Icons.home_rounded, label: 'Beranda', page: null),
      (icon: Icons.star_rounded, label: 'Pesanan', page: const HalamanPesanan()),
      (icon: Icons.chat_bubble_outline_rounded, label: 'Chat', page: const BerandaChat()),
      (icon: Icons.person_outline_rounded, label: 'Profil', page: const HalamanProfil()),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: Container(
        height: 65,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(color: Colors.white.withValues(alpha: 0.08), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final item = items[index];
            final isSelected = _currentIndex == index;

            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => item.page != null ? _goTo(item.page!) : setState(() => _currentIndex = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.symmetric(horizontal: isSelected ? 16 : 12, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected ? _primaryBlue.withValues(alpha: 0.12) : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, color: isSelected ? _primaryBlue : Colors.grey, size: 24),
                    if (isSelected) ...[
                      const SizedBox(width: 6),
                      Text(
                        item.label,
                        style: const TextStyle(color: _primaryBlue, fontWeight: FontWeight.bold, fontSize: 12),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
