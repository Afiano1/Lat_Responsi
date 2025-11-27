// models/article.dart

// Model data untuk menampung data artikel / blog / report dari API
class Article {
  final int id; // ID unik tiap item
  final String title; // Judul
  final String summary; // Ringkasan konten
  final String newsSite; // Nama sumber / site
  final DateTime publishedAt; // Tanggal publikasi
  final String imageUrl; // URL gambar
  final String url; // URL asli artikel

  Article({
    // Constructor dengan named parameters
    required this.id,
    required this.title,
    required this.summary,
    required this.newsSite,
    required this.publishedAt,
    required this.imageUrl,
    required this.url,
  });

  // Factory method untuk membuat Article dari JSON
  // 📌 KALAU STRUKTUR JSON API DI KUIS BERBEDA,
  //    GANTI NAMA FIELD DI SINI (json['...'])
  factory Article.fromJson(Map<String, dynamic> json) {
    return Article(
      id: json['id'] as int, // Pastikan sesuai tipe di API
      title: json['title'] ?? '', // Ambil 'title' dari JSON
      summary: json['summary'] ?? '', // Ambil 'summary' dari JSON
      newsSite: json['news_site'] ?? '', // Ambil 'news_site'
      publishedAt: DateTime.tryParse(json['published_at'] ?? '') ??
          DateTime.now(), // Parse tanggal, fallback ke sekarang kalau gagal
      imageUrl: json['image_url'] ??
          'https://via.placeholder.com/300x200.png?text=No+Image', // Gambar default kalau null
      url: json['url'] ?? '', // URL untuk "Read more"
    );
  }
}
