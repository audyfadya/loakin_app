import 'package:flutter/material.dart';

// StatefulWidget digunakan karena daftar pesan kosong di awal dan bertambah saat pesan dikirim.
class RoomChat extends StatefulWidget {
  // Nama lawan bicara / toko yang ditampilkan di header room chat.
  final String partnerName;
  // Info singkat barang yang sedang dibahas.
  final String productName;
  // Path aset gambar avatar / produk.
  final String avatarImage;

  const RoomChat({
    super.key,
    required this.partnerName,
    required this.productName,
    required this.avatarImage,
  });

  @override
  State<RoomChat> createState() => _RoomChatState();
}

class _RoomChatState extends State<RoomChat> {
  // Controller untuk membaca input pesan dan membersihkannya setelah dikirim.
  final TextEditingController _messageController = TextEditingController();

  // Controller untuk menggulir daftar pesan otomatis ke pesan paling bawah.
  final ScrollController _scrollController = ScrollController();

  // Chat kosong di awal, lalu bertambah saat pengguna mengirim pesan baru.
  final List<Map<String, dynamic>> _messages = [];

  // Fungsi untuk mengirim pesan baru dari input pengguna.
  void _sendMessage() {
    // Hapus spasi berlebih di awal/akhir teks.
    final text = _messageController.text.trim();

    // Jika kosong, hentikan fungsi agar tidak mengirim pesan kosong.
    if (text.isEmpty) return;

    setState(() {
      // Tambahkan pesan baru tanpa field 'time'.
      _messages.add({'text': text, 'isMe': true});
    });

    // Kosongkan kolom input setelah pesan berhasil dikirim.
    _messageController.clear();

    // Gulir otomatis ke bawah agar bubble pesan terbaru selalu terlihat.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    // Bersihkan controller saat halaman ditutup agar memori tetap terjaga.
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warna latar belakang dasar serasi dengan halaman Loakin lainnya.
      backgroundColor: const Color(0xFFF9FAFB),
      body: Column(
        children: [
          // ==========================================
          // 1. HEADER ROOM CHAT
          // ==========================================
          Container(
            decoration: const BoxDecoration(
              // Gambar latar belakang header dari folder assets.
              image: DecorationImage(
                image: AssetImage('assets/bg.jpg'),
                fit: BoxFit.cover,
              ),
              // Sudut bawah melengkung.
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Container(
              decoration: BoxDecoration(
                // Lapisan putih semi-transparan agar tulisan dan ikon jelas terbaca.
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
                  padding: const EdgeInsets.fromLTRB(16, 16, 20, 20),
                  child: Row(
                    children: [
                      // Tombol kembali ke halaman sebelumnya (berandachat.dart).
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
                      const SizedBox(width: 12),
                      // Avatar lawan bicara / produk.
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: const Color(0xFFF3F4F6),
                        backgroundImage: AssetImage(widget.avatarImage),
                      ),
                      const SizedBox(width: 12),
                      // Nama lawan bicara dan info produk di bawahnya.
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.partnerName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w900,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              widget.productName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2465F5),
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

          // ==========================================
          // 2. AREA PESAN (KOSONG DI AWAL)
          // ==========================================
          Expanded(
            child: _messages.isEmpty
                ? const Center(
                    // Pesan petunjuk tipis saat belum ada chat yang dikirim.
                    child: Text(
                      'Belum ada pesan. Mulai ketik pesanmu di bawah.',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      final bool isMe = msg['isMe'] as bool;

                      // Menampilkan bubble pesan di sisi kanan untuk pesan yang dikirim.
                      return Align(
                        alignment: isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          // Batasi lebar bubble agar tetap nyaman dibaca.
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.74,
                          ),
                          decoration: BoxDecoration(
                            color: isMe
                                ? const Color(0xFF2465F5)
                                : Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(16),
                              topRight: const Radius.circular(16),
                              bottomLeft: Radius.circular(isMe ? 16 : 4),
                              bottomRight: Radius.circular(isMe ? 4 : 16),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: isMe
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              // Menampilkan isi teks pesan saja tanpa waktu.
                              Text(
                                msg['text'] as String,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: isMe ? Colors.white : Colors.black87,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),

          // ==========================================
          // 3. KOLOM INPUT & TOMBOL KIRIM PESAN
          // ==========================================
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
              color: Colors.transparent,
              child: Row(
                children: [
                  // Kolom input teks untuk mengetik pesan.
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _messageController,
                        textInputAction: TextInputAction.send,
                        // Kirim pesan saat tombol send/enter pada keyboard ditekan.
                        onSubmitted: (_) => _sendMessage(),
                        decoration: const InputDecoration(
                          hintText: 'Tulis pesan...',
                          hintStyle: TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Tombol kirim pesan berwarna biru aksen Loakin.
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xFF2465F5),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      onPressed: _sendMessage,
                      icon: const Icon(
                        Icons.send_rounded,
                        color: Colors.white,
                        size: 20,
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
