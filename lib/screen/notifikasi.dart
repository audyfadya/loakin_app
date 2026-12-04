import 'package:flutter/material.dart';

// StatelessWidget digunakan karena halaman notifikasi statis tanpa interaksi klik.
class HalamanNotifikasi extends StatelessWidget {
  const HalamanNotifikasi({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> notifications = [
      {
        'title': 'Paket telah sampai',
        'subtitle': 'Salomon Genesis 2 GTX Hiking Shoes (Size 40) sudah diterima di alamat tujuan.',
        'time': 'Baru saja',
        'image': 'assets/salomon.png',
        'isRead': false,
      },
      {
        'title': 'Permintaan nego diterima',
        'subtitle':
            'Salomon menyetujui tawaran nego kamu untuk Salomon Genesis 2 GTX.',
        'time': '15 mnt lalu',
        'image': 'assets/salomon.png',
        'isRead': false,
      },
    ];

    return Scaffold(
      // Warna latar belakang dasar konsisten dengan tema aplikasi Loakin.
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // ==========================================
          // 1. HEADER ATAS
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
                // Lapisan putih semi-transparan agar teks dan tombol jelas terbaca.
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
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Notifikasi',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ==========================================
          // 2. DAFTAR NOTIFIKASI
          // ==========================================
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final item = notifications[index];
                final bool isRead = item['isRead'] as bool;

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Foto avatar lingkaran dari aset produk.
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: const Color(0xFFF3F4F6),
                        backgroundImage: AssetImage(item['image'] as String),
                      ),
                      const SizedBox(width: 12),
                      // Judul, keterangan, dan waktu notifikasi.
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    item['title'] as String,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  item['time'] as String,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item['subtitle'] as String,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.black54,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Bulatan penanda notifikasi belum dibaca di sisi kanan.
                      if (!isRead) ...[
                        const SizedBox(width: 8),
                        Container(
                          margin: const EdgeInsets.only(top: 4),
                          width: 9,
                          height: 9,
                          decoration: const BoxDecoration(
                            color: Color(0xFF2465F5),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
