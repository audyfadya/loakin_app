import 'package:flutter/material.dart';

// Mengimpor halaman checkout agar tombol Checkout dapat membuka HalamanCheckout.
import 'checkout.dart';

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

// StatefulWidget digunakan karena status centang checkbox dan total harga berubah saat item dipilih.
class HalamanKeranjang extends StatefulWidget {
  const HalamanKeranjang({super.key});

  @override
  State<HalamanKeranjang> createState() => _HalamanKeranjangState();
}

class _HalamanKeranjangState extends State<HalamanKeranjang> {
  // Daftar item produk di keranjang menggunakan aset yang sudah ada di aplikasi Loakin.
  final List<Map<String, dynamic>> _cartItems = [
    {
      'seller': '@salomonofficial',
      'title': 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)',
      'price': 450000,
      'image': 'assets/salomon.png',
      'isSelected': true,
    },
    {
      'seller': '@memphisorigins',
      'title': 'Memphis Origins - Shinigami Varsity Jacket',
      'price': 120000,
      'image': 'assets/jacket.png',
      'isSelected': false,
    },
    {
      'seller': '@toryburchid',
      'title': 'Tory Burch Miller Brown Leather',
      'price': 275000,
      'image': 'assets/tory burch.png',
      'isSelected': false,
    },
  ];

  // Fungsi helper untuk memformat angka integer menjadi teks Rupiah (mis. 450000 -> Rp 450.000).
  String _formatRupiah(int amount) {
    final str = amount.toString();
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(str[i]);
    }
    return 'Rp ${buffer.toString()}';
  }

  // Menghitung jumlah produk yang sedang dicentang.
  int get _totalSelectedCount =>
      _cartItems.where((item) => item['isSelected'] == true).length;

  // Menghitung total harga dari seluruh produk yang dicentang.
  int get _totalSelectedPrice => _cartItems
      .where((item) => item['isSelected'] == true)
      .fold(0, (sum, item) => sum + (item['price'] as int));

  @override
  Widget build(BuildContext context) {
    final int selectedCount = _totalSelectedCount;
    final int totalPrice = _totalSelectedPrice;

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
                      // Judul halaman dipusatkan di tengah.
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Keranjang Saya',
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
          // 2. KARTU DAFTAR PRODUK KERANJANG
          // ==========================================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: List.generate(_cartItems.length, (index) {
                    final item = _cartItems[index];
                    final bool isSelected = item['isSelected'] as bool;
                    final bool isLast = index == _cartItems.length - 1;

                    return Column(
                      children: [
                        InkWell(
                          // Menekan area item akan mengubah status centang checkbox.
                          onTap: () {
                            setState(() {
                              _cartItems[index]['isSelected'] = !isSelected;
                            });
                          },
                          borderRadius: BorderRadius.vertical(
                            top: index == 0
                                ? const Radius.circular(22)
                                : Radius.zero,
                            bottom: isLast
                                ? const Radius.circular(22)
                                : Radius.zero,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Baris atas item: checkbox + nama penjual.
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Checkbox(
                                        value: isSelected,
                                        activeColor: const Color(0xFF2465F5),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        onChanged: (val) {
                                          setState(() {
                                            _cartItems[index]['isSelected'] =
                                                val ?? false;
                                          });
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      item['seller'] as String,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 12),

                                // Baris bawah item: foto produk di kiri + nama & harga di kanan.
                                Padding(
                                  padding: const EdgeInsets.only(left: 34),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      // Foto produk dari assets.
                                      Container(
                                        width: 82,
                                        height: 82,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFF3F4F6),
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          image: DecorationImage(
                                            image: AssetImage(
                                              item['image'] as String,
                                            ),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 14),
                                      // Nama produk dan harga biru khas Loakin.
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item['title'] as String,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black87,
                                                height: 1.3,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              _formatRupiah(
                                                item['price'] as int,
                                              ),
                                              style: const TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w900,
                                                color: Color(0xFF2465F5),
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
                        // Garis pemisah tipis antar item di dalam kartu.
                        if (!isLast)
                          Divider(
                            height: 1,
                            thickness: 1,
                            color: Colors.grey.withValues(alpha: 0.12),
                          ),
                      ],
                    );
                  }),
                ),
              ),
            ),
          ),

          // ==========================================
          // 3. FLOATING BOTTOM BAR (TOTAL & TOMBOL CHECKOUT)
          // ==========================================
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 18),
              child: Container(
                padding: const EdgeInsets.fromLTRB(18, 10, 10, 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Keterangan jumlah produk terpilih di sisi kiri.
                    Text(
                      'Total $selectedCount Produk',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                    const Spacer(),
                    // Nominal total harga di tengah kanan.
                    Text(
                      _formatRupiah(totalPrice),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF2465F5),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Tombol Checkout: membuka HalamanCheckout tanpa animasi transisi.
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          _instantRoute(const HalamanCheckout()),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2465F5),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Checkout',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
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
