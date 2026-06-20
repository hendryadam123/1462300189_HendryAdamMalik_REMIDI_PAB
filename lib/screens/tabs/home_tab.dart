import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../models/article.dart';
import '../../services/news_service.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  List<Article> _articles = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final articles = await NewsService.fetchArticles();
      setState(() { _articles = articles; _loading = false; });
    } catch (_) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return const Center(child: CircularProgressIndicator(color: Colors.blueAccent));
    if (_articles.isEmpty) return const Center(child: Text('Tidak ada artikel', style: TextStyle(color: Colors.white)));

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildBanner(),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text('Latest News', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _articles.length,
            itemBuilder: (ctx, i) => _buildCard(_articles[i], ctx),
          ),
        ],
      ),
    );
  }

  Widget _buildBanner() {
    final a = _articles.first;
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/detail', arguments: a),
      child: Stack(
        children: [
          CachedNetworkImage(
            imageUrl: a.imageUrl,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
            placeholder: (_, __) => Container(height: 220, color: const Color(0xFF1D2232)),
            errorWidget: (_, __, ___) => Container(height: 220, color: const Color(0xFF1D2232), child: const Icon(Icons.broken_image, color: Colors.grey, size: 50)),
          ),
          Positioned(
            bottom: 0, left: 0, right: 0,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black87, Colors.transparent]),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), color: Colors.blueAccent, child: const Text('HEADLINE', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold))),
                  const SizedBox(height: 6),
                  Text(a.title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.bold), maxLines: 2, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(Article a, BuildContext ctx) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(ctx, '/detail', arguments: a),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(color: const Color(0xFF1D2232), borderRadius: BorderRadius.circular(10)),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(topLeft: Radius.circular(10), bottomLeft: Radius.circular(10)),
              child: CachedNetworkImage(
                imageUrl: a.imageUrl,
                width: 100, height: 80,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(width: 100, height: 80, color: Colors.grey[800]),
                errorWidget: (_, __, ___) => Container(width: 100, height: 80, color: Colors.grey[800], child: const Icon(Icons.broken_image, color: Colors.grey)),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.newsSite, style: const TextStyle(color: Colors.blueAccent, fontSize: 11)),
                    const SizedBox(height: 4),
                    Text(a.title, style: const TextStyle(color: Colors.white, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
