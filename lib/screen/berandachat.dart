import 'package:flutter/material.dart';

import 'pesanan.dart';
import 'profil.dart';
import 'room.dart';
import 'utama.dart' hide RoomChat;

// Fungsi helper untuk berpindah halaman
Route<T> _instantRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    pageBuilder: (context, animation, secondaryAnimation) => page,
    // Durasi nol agar perpindahan halaman terjadi instan tanpa animasi geser/fade.
    transitionDuration: Duration.zero,
    reverseTransitionDuration: Duration.zero,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        child,
  );
}

// StatefulWidget digunakan untuk mengelola status aktif pada navigation bar.
class BerandaChat extends StatefulWidget {
  const BerandaChat({super.key});

  @override
  State<BerandaChat> createState() => _BerandaChatState();
}

class _BerandaChatState extends State<BerandaChat> {
  // Index 2 menandakan tab "Chat" sedang aktif saat berada di BerandaChat.
  final int _currentIndex = 2;

  @override
  Widget build(BuildContext context) {
    // Satu data percakapan yang ditampilkan tanpa keterangan harga net.
    final Map<String, String> chat = {
      'name': 'Salomon Official Store',
      'product': 'Salomon Genesis 2 GTX',
      'time': '10:24',
      'image': 'assets/salomon.png',
    };

    return Scaffold(
      // Warna latar belakang dasar halaman agar serasi dengan halaman Loakin lainnya.
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // ==========================================
          // 1. HEADER ATAS (TANPA TOMBOL KEMBALI)
          // ==========================================
          Container(
            decoration: const BoxDecoration(
              // Gambar latar belakang header dari folder assets.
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
                // Lapisan putih semi-transparan agar judul jelas terbaca.
                color: Colors.white.withValues(alpha: 0.50),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              // SafeArea menjaga teks judul tidak tertutup status bar perangkat.
              child: const SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(20, 22, 20, 24),
                  // Judul "Chat" dipusatkan langsung tanpa tombol kembali.
                  child: Center(
                    child: Text(
                      'Chat',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ==========================================
          // ITEM CHAT
          // ==========================================
          Padding(
            padding: const EdgeInsets.all(16),
            child: ListTile(
              tileColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 6,
              ),
              // profil produk foto avatar di sisi kiri.
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFF3F4F6),
                backgroundImage: AssetImage(chat['image']!),
              ),
              // Nama toko atau lawan bicara.
              title: Text(
                chat['name']!,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              // Waktu pesan di sisi kanan.
              trailing: Text(
                chat['time']!,
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
              // Saat diklik, masuk ke halaman RoomChat
              onTap: () {
                Navigator.push(
                  context,
                  _instantRoute(
                    RoomChat(
                      partnerName: chat['name']!,
                      productName: chat['product']!,
                      avatarImage: chat['image']!,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // ==========================================
      // 3. FLOATING NAVIGATION BAR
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
              // Menandai tab Chat (index 2) sebagai tab yang sedang aktif.
              bool isSelected = _currentIndex == index;

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (index == 0) {
                    // Kembali ke halaman utama
                    Navigator.pushReplacement(
                      context,
                      _instantRoute(const HalamanUtama()),
                    );
                  } else if (index == 1) {
                    // Pindah ke halaman Pesanan
                    Navigator.push(
                      context,
                      _instantRoute(const HalamanPesanan()),
                    );
                  } else if (index == 3) {
                    // Pindah ke halaman Profil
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
