import 'package:flutter/material.dart';

// Mengimpor halaman ulasan agar tombol NILAI PESANAN dapat membuka HalamanUlasan.
import 'ulasan.dart';

// Fungsi helper untuk berpindah halaman tanpa animasi transisi (geser/fade).
Route<T> _instantRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    // Membangun widget halaman tujuan yang ingin ditampilkan.
    pageBuilder: (context, animation, secondaryAnimation) => page,
    // Durasi transisi masuk diset nol agar perpindahan halaman instan.
    transitionDuration: Duration.zero,
    // Durasi transisi keluar juga diset nol.
    reverseTransitionDuration: Duration.zero,
    // Mengembalikan child langsung tanpa efek animasi transisi tambahan.
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        child,
  );
}

// Halaman konfirmasi transaksi berhasil menggunakan aset centang.jpeg dari folder assets.
class HalamanTransaksi extends StatelessWidget {
  // Kode transaksi yang ditampilkan di bagian atas kartu.
  final String orderCode;
  // Nominal pembayaran yang ditampilkan.
  final String totalText;
  // Path gambar centang berformat .jpeg dari folder assets.
  final String checkAsset;

  const HalamanTransaksi({
    super.key,
    this.orderCode = 'S202508264001',
    this.totalText = 'Rp 450.000',
    this.checkAsset = 'assets/centang.jpg',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna latar belakang dasar konsisten dengan tema aplikasi Loakin.
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // ==========================================
          // 1. HEADER ATAS LENGKUNG KHAS LOAKIN
          // ==========================================
          Container(
            decoration: const BoxDecoration(
              // Gambar latar belakang header dari folder assets.
              image: DecorationImage(
                image: AssetImage('assets/bg.jpg'),
                fit: BoxFit.cover,
              ),
              // Sudut bawah dibuat melengkung.
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                // Lapisan putih semi-transparan di atas gambar agar teks dan tombol jelas terbaca.
                color: Colors.white.withValues(alpha: 0.50),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              // SafeArea menjaga isi header tidak tertutup status bar perangkat.
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 18, 20, 22),
                  child: Row(
                    children: [
                      // Tombol kembali ke halaman sebelumnya.
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.black87,
                          size: 20,
                        ),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.white,
                        ),
                      ),
                      // Judul halaman transaksi di tengah.
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Transaksi',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      // Penyeimbang lebar di kanan agar judul tetap berada di tengah.
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ==========================================
          // 2. KARTU STATUS TRANSAKSI & TOMBOL NILAI PESANAN
          // ==========================================
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Kode transaksi dan nominal pembayaran.
                      Text(
                        orderCode,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        totalText,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF2465F5),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Gambar centang.jpeg dari folder assets.
                      SizedBox(
                        width: 150,
                        height: 150,
                        child: Image.asset(checkAsset, fit: BoxFit.contain),
                      ),

                      const SizedBox(height: 20),

                      // Status pembayaran diterima dan transaksi berhasil.
                      const Text(
                        'Pembayaran telah\nditerima!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          color: Colors.black87,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Transaksi BERHASIL!!!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF2465F5),
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Tombol NILAI PESANAN: membuka halaman ulasan.
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              _instantRoute(const HalamanUlasan()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2465F5),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(vertical: 13),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: const Text(
                            'NILAI PESANAN',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
