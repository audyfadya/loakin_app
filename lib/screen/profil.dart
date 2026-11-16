import 'package:flutter/material.dart';

import 'berandachat.dart';
import 'pesanan.dart';
import 'splash_screen.dart';
import 'utama.dart';

// Fungsi helper untuk berpindah halaman
Route _instantRoute(Widget page) {
  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
  );
}

class HalamanProfil extends StatefulWidget {
  const HalamanProfil({super.key});

  @override
  State<HalamanProfil> createState() => _HalamanProfilState();
}

class _HalamanProfilState extends State<HalamanProfil> {
  // Index 3 menandakan menu "Profil" sedang aktif pada floating navigation bar.
  final int _navIndex = 3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna latar belakang dasar konsisten dengan tema Loakin.
      backgroundColor: const Color(0xFFF9FAFB),
      // SingleChildScrollView agar seluruh konten profil bisa di-scroll dengan nyaman.
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==========================================
            // 1. HEADER ATAS, TOMBOL LOG OUT & KARTU USER
            // ==========================================
            Container(
              decoration: const BoxDecoration(
                // Gambar latar belakang header khas Loakin dari folder assets[cite: 1].
                image: DecorationImage(
                  image: AssetImage('assets/bg.jpg'),
                  fit: BoxFit.cover,
                ),
                // Sudut bawah kiri dan kanan dibuat melengkung.
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  // Lapisan putih semi-transparan di atas bg.jpg agar teks/tombol jelas terbaca.
                  color: Colors.white.withValues(alpha: 0.50),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                // SafeArea menjaga agar konten tidak tertutup status bar perangkat.
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
                    child: Column(
                      children: [
                        // Baris judul "Profil" di tengah dan tombol "Log Out" di kanan.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Penyeimbang lebar di kiri agar teks "Profil" berada tepat di tengah.
                            const SizedBox(width: 76),
                            const Text(
                              'Profil',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w900,
                                color: Colors.black87,
                              ),
                            ),
                            // Tombol Log Out untuk kembali ke SplashScreen[cite: 1, 5].
                            GestureDetector(
                              onTap: () {
                                // Menghapus riwayat halaman sebelumnya dan kembali ke SplashScreen tanpa animasi route[cite: 1, 5].
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  _instantRoute(const SplashScreen()),
                                  (route) => false,
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 7,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: const Color(0xFF2465F5)
                                        .withValues(alpha: 0.25),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.04,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: const Text(
                                  'Log Out',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF2465F5),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Kartu informasi pengguna (avatar, nama "User", dan email).
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              // Lingkaran avatar pengguna dengan latar lembut.
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2465F5)
                                      .withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.person_outline_rounded,
                                  size: 28,
                                  color: Color(0xFF2465F5),
                                ),
                              ),
                              const SizedBox(width: 14),
                              // Nama dan email pengguna.
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'User',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    SizedBox(height: 3),
                                    Text(
                                      'useremail12@gmail.com',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 22),

            // ==========================================
            // 2. BAGIAN MENU "AKUN"
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul section "Akun".
                  const Text(
                    'Akun',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Kartu putih pembungkus item pengaturan akun.
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Item 1: Kelola Profil.
                        _buildMenuItem(
                          icon: Icons.person_outline_rounded,
                          title: 'Kelola Profil',
                          onTap: () {},
                        ),
                        const Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Color(0xFFEEEEEE),
                        ),
                        // Item 2: Kata Sandi & Keamanan.
                        _buildMenuItem(
                          icon: Icons.lock_outline_rounded,
                          title: 'Kata Sandi & Keamanan',
                          onTap: () {},
                        ),
                        const Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Color(0xFFEEEEEE),
                        ),
                        // Item 3: Bahasa dengan keterangan "Indonesia" di sisi kanan.
                        _buildMenuItem(
                          icon: Icons.language_rounded,
                          title: 'Bahasa',
                          trailingText: 'Indonesia',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // ==========================================
            // 3. BAGIAN MENU "PESANAN SAYA"
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul section "Pesanan Saya".
                  const Text(
                    'Pesanan Saya',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Kartu putih pembungkus item status & keranjang pesanan.
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Satu-satunya item yang bisa diklik di section Pesanan Saya.
                        _buildMenuItem(
                          icon: Icons.account_balance_wallet_outlined,
                          title: 'Belum Bayar',
                          onTap: () {
                            Navigator.push(
                              context,
                              _instantRoute(const HalamanPesanan()),
                            );
                          },
                        ),
                        const Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Color(0xFFEEEEEE),
                        ),
                        // Tampilan menu lain nya
                        _buildMenuItem(
                          icon: Icons.check_rounded,
                          title: 'Pesanan Selesai',
                          onTap: null,
                        ),
                        const Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Color(0xFFEEEEEE),
                        ),
                        _buildMenuItem(
                          icon: Icons.shopping_cart_outlined,
                          title: 'Keranjang Saya',
                          onTap: null,
                        ),
                        const Divider(
                          height: 1,
                          indent: 16,
                          endIndent: 16,
                          color: Color(0xFFEEEEEE),
                        ),
                        // Tampilan menu lain nya
                        _buildMenuItem(
                          icon: Icons.verified_outlined,
                          title: 'Sedang Diproses',
                          onTap: null,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Ruang ekstra di bawah agar kartu paling bawah tidak tertutup floating navbar.
            const SizedBox(height: 95),
          ],
        ),
      ),

      // ==========================================
      // 4. FLOATING NAVIGATION BAR
      // ==========================================
      bottomNavigationBar: Container(
        color: Colors.transparent,
        // Memberi jarak luar agar navigation bar tampak melayang.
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
            // 4 menu navigasi: Beranda (0), Pesanan (1), Chat (2), Profil (3).
            children: List.generate(4, (index) {
              final icons = [
                Icons.home_rounded,
                Icons.star_rounded,
                Icons.chat_bubble_outline_rounded,
                Icons.person_outline_rounded,
              ];

              final labels = ['Beranda', 'Pesanan', 'Chat', 'Profil'];
              // Menandai tab Profil (index 3) sebagai tab yang aktif di halaman ini.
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
                  } else if (index == 1) {
                    // Pindah ke halaman Pesanan tanpa animasi transisi halaman.
                    Navigator.push(
                      context,
                      _instantRoute(const HalamanPesanan()),
                    );
                  } else if (index == 2) {
                    // Pindah ke halaman BerandaChat tanpa animasi transisi halaman.
                    Navigator.push(context, _instantRoute(const BerandaChat()));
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

  // Fungsi pembantu untuk membuat baris menu; onTap dibuat opsional (VoidCallback?).
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    String? trailingText,
    required VoidCallback? onTap,
  }) {
    return InkWell(
      // Jika onTap null, InkWell tidak akan merespons sentuhan/klik.
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            // Ikon menu di sisi kiri.
            Icon(icon, size: 21, color: Colors.black87),
            const SizedBox(width: 14),
            // Judul item menu.
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ),
            // Keterangan opsional di kanan (misalnya "Indonesia" pada menu Bahasa).
            if (trailingText != null)
              Text(
                trailingText,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
