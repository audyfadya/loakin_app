import 'package:flutter/material.dart';

// StatefulWidget digunakan karena kata kunci pencarian, kategori aktif, dan daftar hasil berubah saat dipilih.
class HalamanSearch extends StatefulWidget {
  const HalamanSearch({super.key});

  @override
  State<HalamanSearch> createState() => _HalamanSearchState();
}

class _HalamanSearchState extends State<HalamanSearch> {
  // Controller untuk mengatur dan membaca teks yang diketik pada kolom pencarian.
  final TextEditingController _searchController = TextEditingController();

  // Menyimpan kata kunci pencarian saat ini.
  String _query = '';

  // Menyimpan kategori filter yang sedang aktif (harus cocok dengan salah satu item di _categories).
  String _selectedCategory = 'Semua';

  // Hanya menyimpan dua kategori yang bisa dipencet agar kode tetap ringkas tanpa onTap: null.
  final List<String> _categories = ['Semua', 'Sepatu'];

  // Contoh data produk untuk disaring berdasarkan kategori dan kata kunci pencarian.
  final List<Map<String, String>> _products = [
    {
      'title': 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)',
      'priceText': 'Rp 450.000',
      'category': 'Sepatu',
      'image': 'assets/salomon.png',
    },
    {
      'title': 'Memphis Origins - Shinigami Varsity Jacket',
      'priceText': 'Rp 120.000',
      'category': 'Pakaian',
      'image': 'assets/jacket.png',
    },
    {
      'title': 'Tory Burch Miller Brown Leather',
      'priceText': 'Rp 275.000',
      'category': 'Tas',
      'image': 'assets/tory burch.png',
    },
    {
      'title': 'Pull & Bear Gray Jeans (Size 33)',
      'priceText': 'Rp 350.000',
      'category': 'Pakaian',
      'image': 'assets/pulbear.png',
    },
  ];

  @override
  void dispose() {
    // Membersihkan TextEditingController saat halaman ditutup agar memori tetap terjaga.
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Menyaring produk berdasarkan kategori yang dipilih dan kata kunci pencarian.
    final List<Map<String, String>> filteredProducts = _products.where((item) {
      final matchesCategory =
          _selectedCategory == 'Semua' || item['category'] == _selectedCategory;
      final title = item['title']!.toLowerCase();
      final matchesQuery =
          _query.trim().isEmpty || title.contains(_query.trim().toLowerCase());
      return matchesCategory && matchesQuery;
    }).toList();

    return Scaffold(
      // Warna latar belakang dasar konsisten dengan tema aplikasi Loakin.
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // ==========================================
          // 1. HEADER ATAS & SEARCH BAR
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
                // Lapisan putih semi-transparan di atas gambar agar kolom pencarian jelas terbaca.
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
                  padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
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
                      const SizedBox(width: 10),
                      // Kolom pencarian aktif di dalam header.
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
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
                          child: Row(
                            children: [
                              const Icon(
                                Icons.search,
                                color: Colors.grey,
                                size: 20,
                              ),
                              const SizedBox(width: 8),
                              // TextField untuk mengetikkan kata kunci pencarian.
                              Expanded(
                                child: TextField(
                                  controller: _searchController,
                                  autofocus: true,
                                  onChanged: (value) {
                                    setState(() {
                                      _query = value;
                                    });
                                  },
                                  decoration: const InputDecoration(
                                    hintText: 'Cari produk...',
                                    hintStyle: TextStyle(
                                      color: Colors.grey,
                                      fontSize: 13,
                                    ),
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                              // Tombol hapus teks pencarian saat kolom tidak kosong.
                              if (_query.isNotEmpty)
                                GestureDetector(
                                  onTap: () {
                                    _searchController.clear();
                                    setState(() {
                                      _query = '';
                                    });
                                  },
                                  child: const Icon(
                                    Icons.close_rounded,
                                    color: Colors.grey,
                                    size: 18,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ==========================================
          // 2. FILTER KATEGORI & DAFTAR HASIL PRODUK
          // ==========================================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul bagian filter kategori.
                  const Text(
                    'Filter Kategori',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Hanya 2 kategori di _categories yang ditampilkan dan langsung bisa dipencet.
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categories.map((category) {
                      final bool isSelected = _selectedCategory == category;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedCategory = category;
                          });
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFF2465F5)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.03),
                                blurRadius: 6,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            category,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: isSelected ? Colors.white : Colors.black87,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 22),

                  // Judul daftar hasil pencarian dan filter.
                  const Text(
                    'Hasil Pencarian',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Menampilkan pesan kosong jika tidak ada produk yang cocok, atau daftar produk.
                  if (filteredProducts.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 32),
                      child: Center(
                        child: Text(
                          'Produk tidak ditemukan.',
                          style: TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final item = filteredProducts[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(10),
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
                          child: Row(
                            children: [
                              // Gambar produk di sisi kiri.
                              Container(
                                width: 64,
                                height: 64,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  image: DecorationImage(
                                    image: AssetImage(item['image']!),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Informasi kategori, nama produk, dan harga.
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['category']!,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF2465F5),
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      item['title']!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item['priceText']!,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w900,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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
