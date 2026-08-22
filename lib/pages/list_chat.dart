import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/chat_preview.dart';

/// Angka dan warna di sini sama persis spesifikasi modul — jangan diubah.
class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});

  @override
  State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  final List<ChatPreview> chats = dummyChats;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Color(0xFF4C53A5)),
        title: const Text(
          'List Chat',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 25,
            color: Color(0xFF4C53A5),
          ),
        ),
        // Search tetap dummy (tanpa fungsi) — sesuai tujuan pembelajaran
        // modul 5.1.6 yang eksplisit bilang komponen ini "tanpa fungsi
        // backend".
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Filter TETAP dummy (onPressed kosong) — desain sengaja modul,
          // bukan bug yang perlu diperbaiki di fase ini.
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 19.0,
              vertical: 8.0,
            ),
            color: Colors.white,
            child: Row(
              children: [
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Semua',
                    style: TextStyle(
                      color: Color(0xFF4C53A5),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Belum Dibaca',
                    style: TextStyle(color: Color.fromARGB(255, 114, 123, 216)),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: chats.length,
              itemBuilder: (context, index) {
                final chat = chats[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(chat.avatarAsset),
                    radius: 25,
                    // AssetImage tidak punya errorBuilder seperti
                    // Image.asset — ini jaring pengaman kalau avatar
                    // gagal load, biar tidak error merah di console tanpa
                    // mengubah radius/ukuran.
                    onBackgroundImageError: (exception, stackTrace) {},
                  ),
                  title: Text(
                    chat.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(chat.lastMessage),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        chat.time,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                      if (chat.isUnread)
                        Container(
                          margin: const EdgeInsets.only(top: 5),
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Text(
                            '1',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                    ],
                  ),
                  onTap: () async {
                    // DEVIASI dari modul: pushNamed di modul asli TANPA
                    // arguments sama sekali (baris argumen di-comment), dan
                    // target route ChatDetail di modul di-hardcode ke
                    // ChatScreen(contactName:'Nike Official') untuk SEMUA
                    // chat. Di sini, chat (ChatPreview) benar-benar
                    // dikirim sebagai argumen.
                    await Navigator.pushNamed(
                      context,
                      '/chat-detail',
                      arguments: chat,
                    );
                    // DEVIASI: modul asli pakai `if (index==0)` untuk
                    // badge merah — itu selalu menandai item pertama
                    // sebagai belum dibaca apapun isinya, bukan status
                    // baca sungguhan. Di sini badge berdasarkan field
                    // isUnread yang benar-benar berubah saat chat dibuka.
                    setState(() {
                      chat.isUnread = false;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
