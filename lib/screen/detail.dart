import 'package:flutter/material.dart';

import 'checkout.dart';
import 'keranjang.dart';
import 'room.dart';

// Helper navigasi tanpa animasi transisi halaman (instan).
Route<T> _instantRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    pageBuilder: (_, __, ___) => page,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
    transitionsBuilder: (_, __, ___, child) => child,
  );
}

class HalamanDetail extends StatefulWidget {
  final String title;
  final String price;
  final String image;
  final String sellerName;
  final String description;

  const HalamanDetail({
    super.key,
    required this.title,
    required this.price,
    required this.image,
    this.sellerName = 'Toko Lari Bandung',
    this.description = 'Barang pilihan di Loakin dengan detail sesuai foto. Gunakan tombol Nego untuk menawar harga di chat atau Beli untuk lanjut checkout.',
  });

  @override
  State<HalamanDetail> createState() => _HalamanDetailState();
}

class _HalamanDetailState extends State<HalamanDetail> {
  // Dekorasi kartu putih standar khas Loakin.
  BoxDecoration _cardDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(18),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.04),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna latar belakang dasar khas aplikasi Loakin.
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          _buildHeader(), // Header lengkung dengan tombol kembali.
          Expanded(
            child: _buildBody(),
          ), // Konten foto produk, info & deskripsi.
          _buildBottomActions(), // Bar bawah: Keranjang, Nego & Beli.
        ],
      ),
    );
  }

  // --- 1. HEADER LENGKUNG ATAS ---
  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/bg.jpg'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.50),
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(30),
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 20, 22),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.black87,
                    size: 20,
                  ),
                  style: IconButton.styleFrom(backgroundColor: Colors.white),
                ),
                const Expanded(
                  child: Center(
                    child: Text(
                      'Detail Produk',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 48), // Penyeimbang agar judul di tengah.
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- 2. KONTEN & DESKRIPSI PRODUK ---
  Widget _buildBody() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Foto produk berbentuk lingkaran di tengah.
          Center(
            child: Container(
              width: 190,
              height: 190,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF2465F5).withValues(alpha: 0.20),
                  width: 3,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, 5),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage(widget.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          // Kartu nama produk, harga, dan penjual.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.price,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF2465F5),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Penjual: ${widget.sellerName}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Kartu deskripsi produk.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: _cardDecoration(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Deskripsi Produk',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- 3. BAR TOMBOL BAWAH (KERANJANG, NEGO, BELI) ---
  Widget _buildBottomActions() {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 14,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            // Tombol Keranjang: membuka halaman keranjang.dart.
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                _instantRoute(const HalamanKeranjang()),
              ),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFF2465F5).withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.shopping_cart_outlined,
                  color: Color(0xFF2465F5),
                  size: 22,
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Tombol Nego: membuka RoomChat dengan box nego aktif.
            Expanded(
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  _instantRoute(
                    RoomChat(
                      partnerName: widget.sellerName,
                      productName: widget.title,
                      avatarImage: widget.image,
                      productPrice: widget.price,
                      showNegoBox: true,
                    ),
                  ),
                ),
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: Colors.grey.withValues(alpha: 0.30),
                      width: 1.4,
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.forum_outlined,
                        color: Color(0xFF2465F5),
                        size: 20,
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Nego',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Tombol Beli: navigasi langsung ke halaman checkout (HalamanCheckout).
            Expanded(
              child: SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    _instantRoute(
                      HalamanCheckout(
                        title: widget.title,
                        price: widget.price,
                        image: widget.image,
                        sellerName: widget.sellerName,
                      ),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2465F5),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Beli',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
