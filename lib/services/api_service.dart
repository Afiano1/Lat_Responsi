// services/api_service.dart

import 'dart:convert'; // Untuk jsonDecode
import 'package:http/http.dart' as http; // Paket HTTP
import '../models/article.dart'; // Model Article

// Enum untuk membedakan menu: articles, blogs, reports
// Di soal bentuknya sama, jadi enak pakai enum begini
enum ArticleMenu { articles, blogs, reports }

class ApiService {
  // 📌 UBAH DI SINI KALAU BASE URL API KUISMU BERBEDA
  // Misal: 'https://api.example.com/v1'
  static const String _baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  // Fungsi untuk mapping enum ke path endpoint API
  // 📌 KALAU NAMA PATH DI API BERBEDA, GANTI RETURN-NYA
  static String _menuToPath(ArticleMenu menu) {
    switch (menu) {
      case ArticleMenu.articles:
        return 'articles'; // /articles/
      case ArticleMenu.blogs:
        return 'blogs'; // /blogs/
      case ArticleMenu.reports:
        return 'reports'; // /reports/
    }
  }

  // Fungsi ambil list artikel / blog / report
  static Future<List<Article>> fetchArticles({
    required ArticleMenu menu, // Menu yang dipilih (articles/blogs/reports)
    int limit = 10, // Jumlah data yang diambil per request
  }) async {
    final path = _menuToPath(menu); // Ubah enum ke string path
    // Contoh URL: https://api.spaceflightnewsapi.net/v4/articles/?limit=10
    final uri = Uri.parse('$_baseUrl/$path/?limit=$limit');

    // Kirim request GET ke API
    final response = await http.get(uri);

    // Cek status code
    if (response.statusCode == 200) {
      // 200 berarti OK
      final decoded =
          jsonDecode(response.body) as Map<String, dynamic>; // Decode JSON
      // Sesuai dokumentasi API, list ada di field 'results'
      // 📌 KALAU DI API KUISMU LIST ADA DI NAMA LAIN (misal 'data'),
      //    GANTI 'results' -> 'data'
      final List results = decoded['results'] as List;
      // Map tiap item JSON ke model Article
      return results.map((e) => Article.fromJson(e)).toList();
    } else {
      // Kalau gagal, lempar error
      throw Exception(
        'Gagal mengambil data ${response.statusCode}: ${response.body}',
      );
    }
  }

  // Fungsi ambil detail berdasarkan ID
  static Future<Article> fetchDetail({
    required ArticleMenu menu, // menu endpoints
    required int id, // id item
  }) async {
    final path = _menuToPath(menu); // path berdasarkan menu
    // Contoh URL: https://api.spaceflightnewsapi.net/v4/articles/27413/
    final uri = Uri.parse('$_baseUrl/$path/$id/');

    final response = await http.get(uri); // Kirim request GET

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      return Article.fromJson(decoded); // Buat model dari JSON
    } else {
      throw Exception(
        'Gagal mengambil detail ${response.statusCode}: ${response.body}',
      );
    }
  }
}
