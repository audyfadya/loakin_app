import 'package:flutter/material.dart';

// Mengimpor halaman beranda chat agar tab Chat di navbar bisa dibuka.
import 'berandachat.dart';
// Mengimpor halaman pesanan agar tab Pesanan di navbar bisa dibuka.
import 'pesanan.dart';
// Mengimpor halaman profil agar tab Profil di navbar bisa dibuka.
import 'profil.dart';

// Fungsi helper untuk berpindah halaman tanpa animasi transisi (geser/fade).
Route<T> _instantRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    // Membangun halaman tujuan yang ingin ditampilkan.
    pageBuilder: (context, animation, secondaryAnimation) => page,
    // Durasi transisi masuk di-set ke Duration.zero agar pindah halaman langsung tanpa animasi.
    transitionDuration: Duration.zero,
    // Durasi transisi keluar juga di-set ke Duration.zero.
    reverseTransitionDuration: Duration.zero,
    // Mengembalikan child langsung tanpa efek animasi transisi tambahan.
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        child,
  );
}

// Fungsi utama yang pertama kali dijalankan saat aplikasi dimulai.
void main() {
  runApp(const MyApp());
}

// Widget akar aplikasi yang membungkus MaterialApp.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Menyembunyikan banner "DEBUG" di pojok kanan atas layar.
      debugShowCheckedModeBanner: false,
      title: 'Loakin App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Warna latar belakang dasar halaman aplikasi.
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
      ),
      // Halaman awal yang dibuka saat aplikasi dijalankan.
      home: const HalamanUtama(),
    );
  }
}

// StatefulWidget digunakan karena tampilan memiliki state (_currentIndex) yang berubah saat tab dipilih.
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
      backgroundColor: const Color(0xFFF9FAFB),
      // SingleChildScrollView agar seluruh konten halaman beranda bisa di-scroll ke bawah.
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ==========================================
            // 1. HEADER ATAS (BACKGROUND, SEARCH, KATEGORI)
            // ==========================================
            Container(
              decoration: const BoxDecoration(
                // Memasang gambar latar belakang dari folder assets.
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
                  // Lapisan putih semi-transparan di atas gambar agar tulisan dan ikon jelas terbaca.
                  color: Colors.white.withValues(alpha: 0.50),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                // SafeArea menjaga agar isi header tidak tertutup status bar / notch di atas.
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 35, 20, 30),
                    child: Column(
                      children: [
                        // Sapaan serta tombol ikon keranjang dan notifikasi.
                        _buildHeader(),
                        const SizedBox(height: 24),
                        // Kolom pencarian produk dan ikon filter.
                        _buildSearchBar(),
                        const SizedBox(height: 28),
                        // Deretan ikon kategori produk.
                        _buildCategories(),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            // Jarak pemisah antara area header dan daftar produk.
            const SizedBox(height: 20),

            // ==========================================
            // 2. GRID DAFTAR PRODUK
            // ==========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildSectionTitle('Rekomendasi Untukmu'),
                  const SizedBox(height: 16),
                  _buildProductGrid(),
                ],
              ),
            ),

            // Ruang ekstra di bawah agar kartu produk paling bawah tidak tertutup floating navbar.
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
            // Sudut membulat penuh menyerupai kapsul.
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
              // Menandai apakah tab ini sedang aktif dipilih.
              bool isSelected = _currentIndex == index;

              return GestureDetector(
                // Memastikan seluruh area tab merespons sentuhan/klik.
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
                    // Memperbarui _currentIndex untuk tab yang aktif di halaman ini.
                    setState(() {
                      _currentIndex = index;
                    });
                  }
                },
                // AnimatedContainer tetap dipakai agar animasi perubahan padding & warna di navbar tetap jalan.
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
                      // Label teks hanya muncul pada tab yang sedang aktif.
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
  // Menampilkan teks sapaan di kiri serta ikon keranjang dan notifikasi di kanan.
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
        // Bagian kanan: ikon keranjang dan notifikasi berdampingan.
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
  // Menampilkan input pencarian produk dan tombol ikon filter di sisi kanan.
  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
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
          Icon(Icons.search, color: Colors.grey, size: 22),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari produk...',
                hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                border: InputBorder.none,
              ),
            ),
          ),
          Icon(Icons.tune, color: Color(0xFF2465F5), size: 22),
        ],
      ),
    );
  }

  // --- 3. FUNGSI KATEGORI ---
  // Menampilkan 4 kategori utama secara sejajar horizontal.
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
  // Menampilkan judul bagian di kiri dan teks "Lihat Semua" di kanan.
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
  // Menampilkan daftar kartu produk dalam 2 kolom tanpa badge condition.
  Widget _buildProductGrid() {
    final products = [
      {
        'title': 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)',
        'price': 'Rp 450.000',
        'image': 'assets/salomon.png',
      },
      {
        'title': 'Hoodie Oversized Vintage Thrift Tebal',
        'price': 'Rp 120.000',
        'image': 'assets/jacket.png',
      },
      {
        'title': 'Tas Selempang Kulit Asli Brand Lokal',
        'price': 'Rp 275.000',
        'image': 'assets/tory burch.png',
      },
      {
        'title': 'Pull & Bear Jeans Size 36',
        'price': 'Rp 350.000',
        'image': 'assets/pulbear.png',
      },
    ];

    return GridView.builder(
      // shrinkWrap & NeverScrollableScrollPhysics agar tinggi grid mengikuti isi dan di-scroll oleh SingleChildScrollView induk.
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
        return Container(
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
              // Area gambar produk.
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
              // Area nama produk, harga, dan tombol Nego & Beli.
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
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              padding: EdgeInsets.zero,
                              side: const BorderSide(color: Color(0xFF2465F5)),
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
        );
      },
    );
  }
}
