import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/article.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFavorite = false;

  Future<void> _toggleFavorite(Article article) async {
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final ref = FirebaseFirestore.instance
        .collection('favorites')
        .doc(uid)
        .collection('articles')
        .doc(article.id.toString());

    if (_isFavorite) {
      await ref.delete();
      setState(() => _isFavorite = false);
    } else {
      await ref.set({'articleId': article.id, 'title': article.title});
      setState(() => _isFavorite = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final article = ModalRoute.of(context)!.settings.arguments as Article;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E21),
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Detail Artikel', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border, color: _isFavorite ? Colors.red : Colors.white),
            onPressed: () => _toggleFavorite(article),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: article.imageUrl,
              width: double.infinity,
              height: 240,
              fit: BoxFit.cover,
              placeholder: (_, __) => Container(height: 240, color: const Color(0xFF1D2232)),
              errorWidget: (_, __, ___) => Container(height: 240, color: const Color(0xFF1D2232), child: const Icon(Icons.broken_image, color: Colors.grey, size: 60)),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.blueAccent, borderRadius: BorderRadius.circular(4)),
                    child: Text(article.newsSite, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 12),
                  Text(article.title, style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.grey),
                  const SizedBox(height: 12),
                  Text(article.summary, style: const TextStyle(color: Colors.grey, fontSize: 15, height: 1.6)),
                  const SizedBox(height: 24),
                  Text('Published: ${article.publishedAt.substring(0, 10)}', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
