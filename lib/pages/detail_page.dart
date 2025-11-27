// pages/detail_page.dart

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Untuk buka URL di browser
import '../models/article.dart'; // Model article
import '../services/api_service.dart'; // API service

class DetailPage extends StatefulWidget {
  final int articleId; // ID artikel yang dipilih
  final ArticleMenu menu; // Menu asal (articles/blogs/reports)

  const DetailPage({
    super.key,
    required this.articleId,
    required this.menu,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<Article> _future; // Future untuk detail artikel

  @override
  void initState() {
    super.initState();
    // Panggil API untuk ambil detail berdasarkan id dan menu
    _future = ApiService.fetchDetail(
      menu: widget.menu,
      id: widget.articleId,
    );
  }

  // Fungsi untuk membuka URL di browser
  Future<void> _openUrl(String url) async {
    final uri = Uri.parse(url); // Parsing string ke Uri
    final canLaunch = await canLaunchUrl(uri); // Cek bisa dibuka atau tidak
    if (canLaunch) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal membuka url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // FutureBuilder menunggu future _future selesai
    return FutureBuilder<Article>(
      future: _future,
      builder: (context, snapshot) {
        // Judul AppBar: kalau belum ada data, pakai default
        final title =
            snapshot.data?.title ?? 'Detail ${widget.menu.name.toUpperCase()}';

        return Scaffold(
          appBar: AppBar(
            title: Text(
              title,
              style: const TextStyle(color: Colors.white),
            ),
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4E54C8), Color(0xFF8F94FB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            ),
          ),
          floatingActionButton: snapshot.hasData
              ? FloatingActionButton.extended(
                  // FAB untuk buka artikel asli
                  onPressed: () => _openUrl(snapshot.data!.url),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('Buka Sumber'),
                )
              : null,
          body: snapshot.connectionState == ConnectionState.waiting
              ? const Center(child: CircularProgressIndicator())
              : snapshot.hasError
                  ? Center(child: Text('Error: ${snapshot.error}'))
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ClipRRect(
                            // Gambar utama artikel
                            borderRadius: BorderRadius.circular(16),
                            child: Image.network(
                              snapshot.data!.imageUrl,
                              height: 220,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Icon(Icons.image, size: 80),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            snapshot.data!.title,
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              const Icon(Icons.public, size: 16),
                              const SizedBox(width: 4),
                              Text(snapshot.data!.newsSite),
                              const SizedBox(width: 16),
                              const Icon(Icons.access_time, size: 16),
                              const SizedBox(width: 4),
                              Text(
                                snapshot.data!.publishedAt
                                    .toLocal()
                                    .toString()
                                    .substring(0, 16),
                                style: const TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            snapshot.data!.summary,
                            textAlign: TextAlign.justify,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 24),
                          Align(
                            alignment: Alignment.centerRight,
                            child: OutlinedButton.icon(
                              // Tombol tambahan "Read more"
                              onPressed: () => _openUrl(snapshot.data!.url),
                              icon: const Icon(Icons.open_in_new),
                              label: const Text('Read more...'),
                            ),
                          ),
                        ],
                      ),
                    ),
        );
      },
    );
  }
}
