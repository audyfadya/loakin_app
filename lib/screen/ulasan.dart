import 'package:flutter/material.dart';

// Mengimpor halaman utama agar tombol KIRIM ULASAN kembali ke HalamanUtama.
import 'utama.dart';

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

// StatefulWidget digunakan agar rating bintang (_rating) dan teks ulasan bisa diperbarui saat berinteraksi.
class HalamanUlasan extends StatefulWidget {
  // Nama produk yang sedang dinilai.
  final String productName;
  // Path gambar produk dari folder assets.
  final String image;

  const HalamanUlasan({
    super.key,
    this.productName = 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)',
    this.image = 'assets/salomon.png',
  });

  @override
  State<HalamanUlasan> createState() => _HalamanUlasanState();
}

class _HalamanUlasanState extends State<HalamanUlasan> {
  // Menyimpan jumlah bintang yang dipilih (bawaan 4 bintang).
  int _rating = 4;

  // Controller untuk input teks ulasan pengguna.
  final TextEditingController _reviewController = TextEditingController();

  @override
  void dispose() {
    // Membersihkan controller saat halaman ditutup agar memori tetap terjaga.
    _reviewController.dispose();
    super.dispose();
  }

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
                      // Judul halaman nilai pesanan di tengah.
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Nilai Pesanan',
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
          // 2. KARTU FORM PENILAIAN & ULASAN PRODUK
          // ==========================================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Bagian atas: foto produk dari assets + nama produk yang dinilai.
                    Row(
                      children: [
                        Container(
                          width: 68,
                          height: 68,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(14),
                            image: DecorationImage(
                              image: AssetImage(widget.image),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            widget.productName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                    ),

                    // Bagian rating bintang produk.
                    const Text(
                      'Penilaian Produk',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: List.generate(5, (index) {
                        final int starNumber = index + 1;
                        final bool isFilled = starNumber <= _rating;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _rating = starNumber;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: Icon(
                              isFilled
                                  ? Icons.star_rounded
                                  : Icons.star_border_rounded,
                              color: const Color(0xFFF59E0B),
                              size: 28,
                            ),
                          ),
                        );
                      }),
                    ),

                    const SizedBox(height: 16),

                    // Bagian tambah 2 foto atau video.
                    const Text(
                      'Tambahkan 2 foto atau video',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        // Slot 1 (lebar).
                        Expanded(
                          flex: 2,
                          child: Container(
                            height: 88,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.add_photo_alternate_outlined,
                                color: Colors.grey,
                                size: 28,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Slot 2 (lebih ramping).
                        Expanded(
                          flex: 1,
                          child: Container(
                            height: 88,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: const Center(
                              child: Icon(
                                Icons.videocam_outlined,
                                color: Colors.grey,
                                size: 26,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Bagian input teks ulasan.
                    const Text(
                      'Tulis ulasan minimal 50 karakter',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: TextField(
                        controller: _reviewController,
                        maxLines: 4,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                        decoration: const InputDecoration(
                          hintText:
                              'Bagikan pengalamanmu memakai produk ini...',
                          hintStyle: TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Tombol KIRIM ULASAN: mengarah kembali ke HalamanUtama tanpa animasi transisi.
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,
                            _instantRoute(const HalamanUtama()),
                            (route) => false,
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
                          'KIRIM ULASAN',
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
        ],
      ),
    );
  }
}
