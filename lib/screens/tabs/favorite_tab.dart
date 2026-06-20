import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FavoriteTab extends StatelessWidget {
  const FavoriteTab({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('favorites')
          .doc(uid)
          .collection('articles')
          .snapshots(),
      builder: (ctx, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: Colors.blueAccent));
        }
        final docs = snap.data?.docs ?? [];
        if (docs.isEmpty) {
          return const Center(child: Text('Belum ada artikel favorit.', style: TextStyle(color: Colors.grey)));
        }
        return ListView.builder(
          itemCount: docs.length,
          itemBuilder: (_, i) {
            final data = docs[i].data() as Map<String, dynamic>;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(color: const Color(0xFF1D2232), borderRadius: BorderRadius.circular(10)),
              child: ListTile(
                leading: const Icon(Icons.favorite, color: Colors.red),
                title: Text(data['title'] ?? '', style: const TextStyle(color: Colors.white, fontSize: 13)),
                subtitle: Text('ID: ${data['articleId']}', style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ),
            );
          },
        );
      },
    );
  }
}
