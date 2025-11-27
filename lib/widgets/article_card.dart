// widgets/article_card.dart

import 'package:flutter/material.dart';
import '../models/article.dart';

// Widget reusable untuk menampilkan 1 item artikel / blog / report
class ArticleCard extends StatelessWidget {
  final Article article; // Data artikel
  final VoidCallback? onTap; // Aksi saat card ditekan
  final VoidCallback? onFavoriteTap; // Aksi saat icon favorite ditekan
  final bool isFavorite; // Status apakah item ini favorite

  const ArticleCard({
    super.key,
    required this.article,
    this.onTap,
    this.onFavoriteTap,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Beri jarak luar sedikit
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Material(
        // Material untuk efek ripple + elevation
        color: Colors.white, // Background card putih
        borderRadius: BorderRadius.circular(16), // Sudut membulat
        elevation: 2, // Sedikit bayangan
        shadowColor: Colors.black12, // Warna bayangan soft
        child: InkWell(
          // InkWell agar ada efek klik
          borderRadius: BorderRadius.circular(16),
          onTap: onTap, // Panggil callback ketika ditekan
          child: Padding(
            // Padding dalam card
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start, // Atur alignment
              children: [
                ClipRRect(
                  // Clip gambar jadi rounded
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    // Container untuk gambar
                    width: 90,
                    height: 90,
                    color: Colors.grey.shade200, // Warna background
                    child: Image.network(
                      article.imageUrl, // Load gambar dari network
                      fit: BoxFit.cover, // Crop agar memenuhi
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.broken_image, size: 40),
                    ),
                  ),
                ),
                const SizedBox(width: 12), // Jarak antara gambar dan teks
                Expanded(
                  // Kolom teks mengambil sisa lebar
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article.title, // Judul artikel
                        maxLines: 2, // Maksimal 2 baris
                        overflow: TextOverflow.ellipsis, // Ellipsis jika kepanjangan
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(
                            Icons.public,
                            size: 14,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              article.newsSite, // Nama sumber
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style:
                                  Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: Colors.grey.shade700,
                                      ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.access_time,
                            size: 14,
                            color: Colors.grey.shade600,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            // Tampilkan tanggal singkat
                            article.publishedAt
                                .toLocal()
                                .toString()
                                .substring(0, 16),
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.grey.shade600,
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                IconButton(
                  // Tombol favorite
                  onPressed: onFavoriteTap,
                  icon: Icon(
                    isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: isFavorite ? Colors.red : Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
