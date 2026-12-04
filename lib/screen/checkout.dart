import 'package:flutter/material.dart';

// Mengimpor halaman QRIS agar tombol Buat Pesanan membuka HalamanQris.
import 'qris.dart';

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

// StatefulWidget digunakan karena pilihan pengiriman (_selectedShippingIndex) mengubah total harga.
class HalamanCheckout extends StatefulWidget {
  // Nama atau judul produk yang di-checkout.
  final String title;
  // Harga produk dalam format teks.
  final String price;
  // Path gambar produk dari folder assets.
  final String image;
  // Nama penjual / username toko.
  final String sellerName;
  // Varian produk (ukuran / warna).
  final String variant;

  const HalamanCheckout({
    super.key,
    this.title = 'Salomon Genesis 2 GTX Hiking Shoes (Size 40)',
    this.price = 'Rp 450.000',
    this.image = 'assets/salomon.png',
    this.sellerName = '@salomonofficial',
    this.variant = 'Size 40, Khaki',
  });

  @override
  State<HalamanCheckout> createState() => _HalamanCheckoutState();
}

class _HalamanCheckoutState extends State<HalamanCheckout> {
  // Menyimpan indeks opsi pengiriman yang sedang dipilih (0 = Reguler, 1 = Same day).
  int _selectedShippingIndex = 0;

  // Daftar opsi pengiriman beserta estimasi tanggal dan biaya ongkir.
  final List<Map<String, dynamic>> _shippingOptions = [
    {'title': 'Reguler', 'date': '30 Nov', 'cost': 0},
    {'title': 'Same day', 'date': '27 Nov', 'cost': 10000},
  ];

  // Mengambil angka nominal saja dari string harga (mis. 'Rp 450.000' -> 450000).
  int _parsePrice(String rawPrice) {
    final digitsOnly = rawPrice.replaceAll(RegExp(r'[^0-9]'), '');
    return int.tryParse(digitsOnly) ?? 450000;
  }

  // Memformat angka integer menjadi format Rupiah dengan pemisah ribuan titik.
  String _formatRupiah(int amount) {
    final String numStr = amount.toString();
    final StringBuffer buffer = StringBuffer();
    int count = 0;
    for (int i = numStr.length - 1; i >= 0; i--) {
      buffer.write(numStr[i]);
      count++;
      if (count % 3 == 0 && i != 0) {
        buffer.write('.');
      }
    }
    return 'Rp ${buffer.toString().split('').reversed.join()}';
  }

  // Harga dasar produk.
  int get _basePrice => _parsePrice(widget.price);

  // Biaya ongkir sesuai opsi pengiriman terpilih.
  int get _shippingCost =>
      _shippingOptions[_selectedShippingIndex]['cost'] as int;

  // Total akhir (harga produk + ongkir).
  int get _grandTotal => _basePrice + _shippingCost;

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
                      // Judul halaman checkout di tengah.
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Checkout',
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
          // 2. KONTEN ALAMAT, PRODUK, PENGIRIMAN & PEMBAYARAN QRIS
          // ==========================================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              child: Column(
                children: [
                  // Kartu alamat pengiriman penerima.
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
                    child: const Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.location_on_rounded,
                            color: Colors.black87,
                            size: 20,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 6,
                                children: [
                                  Text(
                                    'I Mean Rice',
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w900,
                                      color: Colors.black87,
                                    ),
                                  ),
                                  Text(
                                    '(+62) 878-5432-1098',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Text(
                                'St.louis Petterburg',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                  height: 1.4,
                                ),
                              ),
                              Text(
                                'Sidomukti, Kota Salatiga',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Kartu detail produk, opsi pengiriman, dan ringkasan subtotal.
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
                        // Nama / username penjual.
                        Text(
                          widget.sellerName,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            // Thumbnail gambar produk dari assets.
                            Container(
                              width: 72,
                              height: 72,
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F4F6),
                                borderRadius: BorderRadius.circular(12),
                                image: DecorationImage(
                                  image: AssetImage(widget.image),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.title,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                      height: 1.3,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    widget.variant,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    _formatRupiah(_basePrice),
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
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                        ),
                        const Text(
                          'Opsi Pengiriman',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Daftar opsi pengiriman yang bisa dipilih untuk mengubah ongkir.
                        ...List.generate(_shippingOptions.length, (index) {
                          final option = _shippingOptions[index];
                          final bool isSelected =
                              _selectedShippingIndex == index;

                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: index == _shippingOptions.length - 1
                                  ? 0
                                  : 10,
                            ),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedShippingIndex = index;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? const Color(0xFF2465F5)
                                            .withValues(alpha: 0.08)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: isSelected
                                        ? const Color(0xFF2465F5)
                                        : const Color(0xFFE2E8F0),
                                    width: 1.5,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.local_shipping_outlined,
                                              size: 17,
                                              color: Color(0xFF2465F5),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              option['date'] as String,
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                                color: Color(0xFF2465F5),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          option['title'] as String,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      _formatRupiah(option['cost'] as int),
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w900,
                                        color: Color(0xFF2465F5),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }),
                        const Padding(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          child: Divider(height: 1, color: Color(0xFFF1F5F9)),
                        ),
                        // Ringkasan total harga produk + ongkir di dalam kartu.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total 1 Produk',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              _formatRupiah(_grandTotal),
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF2465F5),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Kartu Metode Pembayaran: hanya QRIS.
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
                          'Metode Pembayaran',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Opsi pembayaran QRIS yang aktif/terpilih.
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2465F5)
                                .withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFF2465F5),
                              width: 1.5,
                            ),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.qr_code_2_rounded,
                                size: 22,
                                color: Color(0xFF2465F5),
                              ),
                              SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'QRIS',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    Text(
                                      'Scan QRIS semua e-wallet & bank',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.radio_button_checked_rounded,
                                size: 18,
                                color: Color(0xFF2465F5),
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

          // ==========================================
          // 3. FLOATING BAR BAWAH & TOMBOL BUAT PESANAN
          // ==========================================
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              child: Container(
                height: 65,
                padding: const EdgeInsets.fromLTRB(18, 8, 10, 8),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Total 1 Produk',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.black54,
                      ),
                    ),
                    Row(
                      children: [
                        // Nominal total pembayaran akhir.
                        Text(
                          _formatRupiah(_grandTotal),
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF2465F5),
                          ),
                        ),
                        const SizedBox(width: 10),
                        // Tombol Buat Pesanan: masuk ke halaman pembayaran QRIS.
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              _instantRoute(
                                HalamanQris(
                                  totalText: _formatRupiah(_grandTotal),
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF2465F5),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25),
                            ),
                          ),
                          child: const Text(
                            'Buat Pesanan',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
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
