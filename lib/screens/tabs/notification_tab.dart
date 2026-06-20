import 'package:flutter/material.dart';

class NotificationTab extends StatelessWidget {
  const NotificationTab({super.key});

  static const _notifications = [
    {'title': 'Artikel baru tersedia!', 'body': 'SpaceX meluncurkan roket Falcon 9 ke ISS.', 'time': '2 jam lalu'},
    {'title': 'Breaking News', 'body': 'NASA mengumumkan misi baru ke Mars.', 'time': '5 jam lalu'},
    {'title': 'Update Terbaru', 'body': 'Teleskop James Webb menemukan exoplanet baru.', 'time': '1 hari lalu'},
    {'title': 'SpaceNews Core', 'body': 'Selamat datang! Nikmati berita luar angkasa terkini.', 'time': '2 hari lalu'},
    {'title': 'Pembaruan Aplikasi', 'body': 'Fitur favorit kini tersedia. Simpan artikel favoritmu!', 'time': '3 hari lalu'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _notifications.length,
      itemBuilder: (_, i) {
        final n = _notifications[i];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
          decoration: BoxDecoration(color: const Color(0xFF1D2232), borderRadius: BorderRadius.circular(10)),
          child: ListTile(
            leading: const CircleAvatar(backgroundColor: Colors.blueAccent, child: Icon(Icons.notifications, color: Colors.white, size: 18)),
            title: Text(n['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
            subtitle: Text(n['body']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            trailing: Text(n['time']!, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          ),
        );
      },
    );
  }
}
