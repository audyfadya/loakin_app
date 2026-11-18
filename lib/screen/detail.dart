import 'package:flutter/material.dart';

// Mengimpor room.dart agar tombol Nego langsung masuk ke RoomChat dengan container nego aktif.
import 'room.dart';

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

// StatefulWidget digunakan karena jumlah item pada tombol keranjang berubah saat ditekan.
class HalamanDetail extends StatefulWidget {
  // Nama atau judul produk yang ditampilkan.
  final String title;
  // Harga produk dalam format teks.
  final String price;
  // Path gambar produk dari folder assets.
  final String image;
  // Nama toko atau penjual yang juga dipakai sebagai partner chat.
  final String sellerName;
  // Deskripsi singkat produk.
  final String description;

  const HalamanDetail({
    super.key,
    required this.title,
    required this.price,
    required this.image,
    this.sellerName = 'Salomon Official Store',
    this.description = 'Barang pilihan di Loakin dengan detail sesuai foto. Tekan tombol Nego untuk masuk ke chat dan mulai menawar harga.',
  });

  @override
  State<HalamanDetail> createState() => _HalamanDetailState();
}

class _HalamanDetailState extends State<HalamanDetail> {
  // Menyimpan jumlah item yang dimasukkan ke keranjang lewat tombol keranjang.
  int _jumlahKeranjang = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna latar belakang dasar konsisten dengan tema aplikasi Loakin.
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // ==========================================
          // 1. HEADER ATAS LENGKUNG (TANPA LOGO CHAT KANAN)
          // ==========================================
          Container(
            decoration: const BoxDecoration(
              // Gambar latar belakang header khas Loakin dari folder assets.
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
                      // Judul halaman dipusatkan di sisa ruang horizontal.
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
                      // Penyeimbang lebar di kanan agar judul tetap berada di tengah.
                      const SizedBox(width: 48),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ==========================================
          // 2. KONTEN FOTO LINGKARAN, INFO & DESKRIPSI PRODUK
          // ==========================================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Frame gambar produk berbentuk lingkaran di bagian tengah.
                  Center(
                    child: Container(
                      width: 190,
                      height: 190,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF2465F5)
                              .withValues(alpha: 0.20),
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

                  // Kartu informasi nama produk, harga, dan penjual.
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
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
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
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
            ),
          ),

          // ==========================================
          // 3. BAR TOMBOL BAWAH (KERANJANG, NEGO, BELI)
          // ==========================================
          SafeArea(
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
                  // Tombol lingkaran Keranjang di sisi kiri.
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _jumlahKeranjang++;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Ditambahkan ke keranjang ($_jumlahKeranjang item)',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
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

                  // Tombol kapsul Nego: saat dipencet masuk ke RoomChat dan mengaktifkan container nego di dalam chat.
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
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
                        );
                      },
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
                            // Ikon nego berwarna biru khas Loakin.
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

                  // Tombol kapsul Beli di sisi kanan dengan warna aksen biru Loakin.
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Proses beli: ${widget.title}'),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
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
          ),
        ],
      ),
    );
  }
}
