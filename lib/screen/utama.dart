import 'package:flutter/material.dart';

import 'berandachat.dart';
// Mengimpor halaman detail produk agar kartu produk aktif dapat membuka detail.dart.
import 'detail.dart';
import 'pesanan.dart';
import 'profil.dart';
// Mengimpor halaman room chat agar tombol Nego dapat masuk ke RoomChat.
import 'room.dart';
import 'search.dart';

// Fungsi helper untuk berpindah halaman tanpa animasi transisi route.
Route _instantRoute(Widget page) {
  return PageRouteBuilder(
    // Membangun halaman tujuan yang ingin ditampilkan.
    pageBuilder: (_, __, ___) => page,
    // Durasi transisi masuk diset nol agar perpindahan halaman instan.
    transitionDuration: Duration.zero,
    // Durasi transisi keluar juga diset nol.
    reverseTransitionDuration: Duration.zero,
  );
}

// StatefulWidget digunakan karena state (_currentIndex) berubah saat tab dipilih.
class HalamanUtama extends StatefulWidget {
  const HalamanUtama({super.key});

  @override
  State<HalamanUtama> createState() => _HalamanUtamaState();
}

class _HalamanUtamaState extends State<HalamanUtama> {
  // Menyimpan indeks menu aktif pada navigation bar bawah (0 = Beranda).
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna latar belakang dasar konsisten dengan tema aplikasi Loakin.
      backgroundColor: const Color(0xFFF9FAFB),
      // SingleChildScrollView agar seluruh konten beranda bisa di-scroll ke bawah.
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ==========================================
            // 1. HEADER ATAS (BACKGROUND, SEARCH, KATEGORI)
            // ==========================================
            Container(
              decoration: const BoxDecoration(
                // Memasang gambar latar belakang header dari folder assets.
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
                  // Lapisan putih semi-transparan di atas gambar agar teks dan ikon jelas terbaca.
                  color: Colors.white.withValues(alpha: 0.50),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                // SafeArea menjaga agar isi header tidak tertutup status bar perangkat.
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 35, 20, 30),
                    child: Column(
                      children: [
                        // Sapaan pengguna serta ikon keranjang dan notifikasi.
                        _buildHeader(),
                        const SizedBox(height: 24),
                        // Kolom pencarian yang membuka halaman search.dart saat ditekan.
                        _buildSearchBar(),
                        const SizedBox(height: 28),
                        // Daftar kategori produk.
                        _buildCategories(),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Jarak pemisah antara area header dan bagian daftar produk.
            const SizedBox(height: 20),

            // ==========================================
            // 2. GRID DAFTAR PRODUK
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Judul bagian rekomendasi produk.
                  _buildSectionTitle('Rekomendasi Untukmu'),
                  const SizedBox(height: 16),
                  // Grid produk 2 kolom tanpa badge condition.
                  _buildProductGrid(),
                ],
              ),
            ),

            // Ruang ekstra di bawah agar kartu produk terbawah tidak tertutup floating navbar.
            const SizedBox(height: 90),
          ],
        ),
      ),

      // ==========================================
      // 3. FLOATING NAVIGATION BAR (ANIMASI NAVBAR TETAP ADA)
      // ==========================================
      bottomNavigationBar: Container(
        color: Colors.transparent,
        // Memberi jarak luar agar navigation bar tampak melayang.
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Container(
          height: 65,
          decoration: BoxDecoration(
            color: Colors.white,
            // Sudut membulat menyerupai kapsul.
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
            // Membuat 4 menu navigasi: Beranda (0), Pesanan (1), Chat (2), Profil (3).
            children: List.generate(4, (index) {
              final icons = [
                Icons.home_rounded,
                Icons.star_rounded,
                Icons.chat_bubble_outline_rounded,
                Icons.person_outline_rounded,
              ];

              final labels = ['Beranda', 'Pesanan', 'Chat', 'Profil'];
              // Menandai apakah item menu ini sedang aktif.
              bool isSelected = _currentIndex == index;

              return GestureDetector(
                // Memastikan seluruh area menu merespons sentuhan/klik.
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (index == 1) {
                    // Membuka halaman Pesanan tanpa animasi transisi halaman.
                    Navigator.push(
                      context,
                      _instantRoute(const HalamanPesanan()),
                    );
                  } else if (index == 2) {
                    // Membuka halaman BerandaChat tanpa animasi transisi halaman.
                    Navigator.push(context, _instantRoute(const BerandaChat()));
                  } else if (index == 3) {
                    // Membuka halaman Profil tanpa animasi transisi halaman.
                    Navigator.push(
                      context,
                      _instantRoute(const HalamanProfil()),
                    );
                  } else {
                    // Memperbarui _currentIndex untuk tab Beranda di halaman ini.
                    setState(() {
                      _currentIndex = index;
                    });
                  }
                },
                // AnimatedContainer dipertahankan agar animasi perubahan padding & warna di navbar tetap jalan.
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
                      // Label teks hanya ditampilkan pada tab yang sedang aktif.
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

  // --- 1. FUNGSI HEADER ---
  // Menampilkan teks sapaan di kiri serta tombol ikon keranjang dan notifikasi di kanan.
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hai, Sobat Loakin!',
                style: TextStyle(fontSize: 15, color: Colors.black54),
              ),
              SizedBox(height: 6),
              Text(
                'Yuk Temuin Gaya mu di Loakin!',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                  color: Colors.black87,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        // Tombol ikon keranjang dan notifikasi di sisi kanan.
        Row(
          children: [
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.black87,
                size: 22,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ],
              ),
              child: const Icon(
                Icons.notifications_none,
                color: Colors.black87,
                size: 22,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // --- 2. FUNGSI SEARCH BAR ---
  // Saat ditekan, mengarahkan pengguna ke halaman pencarian & filter (HalamanSearch).
  Widget _buildSearchBar() {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, _instantRoute(const HalamanSearch()));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Row(
          children: [
            // Ikon kaca pembesar di sisi kiri.
            Icon(Icons.search, color: Colors.grey, size: 22),
            SizedBox(width: 8),
            // Teks petunjuk pencarian.
            Expanded(
              child: Text(
                'Cari produk...',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
            ),
            // Ikon filter berwarna hitam.
            Icon(Icons.tune, color: Color.fromARGB(255, 0, 0, 0), size: 22),
          ],
        ),
      ),
    );
  }

  // --- 3. FUNGSI KATEGORI ---
  // Menampilkan daftar kategori produk secara sejajar horizontal.
  Widget _buildCategories() {
    final categories = [
      {'icon': Icons.grid_view_rounded, 'name': 'Semua'},
      {'icon': Icons.snowshoeing, 'name': 'Sepatu'},
      {'icon': Icons.checkroom, 'name': 'Pakaian'},
      {'icon': Icons.shopping_bag_outlined, 'name': 'Tas'},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(categories.length, (index) {
        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                categories[index]['icon'] as IconData,
                color: Colors.black87,
                size: 24,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              categories[index]['name'] as String,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        );
      }),
    );
  }

  // --- 4. JUDUL SECTION ---
  // Menampilkan judul bagian di kiri dan tautan "Lihat Semua" di kanan.
  Widget _buildSectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const Text(
          'Lihat Semua',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2465F5),
          ),
        ),
      ],
    );
  }

  // --- 5. GRID DAFTAR PRODUK ---
  // onTap kartu produk lain null, sedangkan tombol Nego & Beli memakai () {} agar tetap berwarna biru.
  Widget _buildProductGrid() {
    // Data produk tanpa field 'condition'.
    final products = [
      {
        'title': 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)',
        'price': 'Rp 450.000',
        'image': 'assets/salomon.png',
      },
      {
        'title': 'Memphis Origins - Shinigami Varsity Jacket',
        'price': 'Rp 120.000',
        'image': 'assets/jacket.png',
      },
      {
        'title': 'Tory Burch Miller Brown Leather',
        'price': 'Rp 275.000',
        'image': 'assets/tory burch.png',
      },
      {
        'title': 'Pull & Bear Gray Jeans (Size 33)',
        'price': 'Rp 350.000',
        'image': 'assets/pulbear.png',
      },
    ];

    return GridView.builder(
      // shrinkWrap & NeverScrollableScrollPhysics agar tinggi grid menyesuaikan isi dan di-scroll oleh SingleChildScrollView induk.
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
        final product = products[index];
        // Hanya kartu pertama (index == 0) yang aktif onTap untuk prototipe.
        final bool isFirst = index == 0;

        return GestureDetector(
          onTap: isFirst
              ? () {
                  Navigator.push(
                    context,
                    _instantRoute(
                      HalamanDetail(
                        title: product['title']!,
                        price: product['price']!,
                        image: product['image']!,
                      ),
                    ),
                  );
                }
              : null,
          child: Container(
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar produk di bagian atas kartu.
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      image: DecorationImage(
                        image: AssetImage(product['image']!),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // Detail nama produk, harga, dan tombol aksi Nego & Beli.
                Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product['title']!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        product['price']!,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF2465F5),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          // Tombol Nego: pada kartu lain pakai () {} agar tetap biru dan tidak abu-abu.
                          Expanded(
                            child: OutlinedButton(
                              onPressed: isFirst
                                  ? () {
                                      Navigator.push(
                                        context,
                                        _instantRoute(
                                          RoomChat(
                                            partnerName:
                                                'Salomon Official Store',
                                            productName: product['title']!,
                                            avatarImage: product['image']!,
                                            productPrice: product['price']!,
                                            showNegoBox: true,
                                          ),
                                        ),
                                      );
                                    }
                                  : () {},
                              style: OutlinedButton.styleFrom(
                                padding: EdgeInsets.zero,
                                side: const BorderSide(
                                  color: Color(0xFF2465F5),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Nego',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF2465F5),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Tombol Beli: dikosongkan dulu karena halaman checkout belum dibuat, pakai () {} agar tetap biru.
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF2465F5),
                                padding: EdgeInsets.zero,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Beli',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white,
                                ),
                              ),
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
}
