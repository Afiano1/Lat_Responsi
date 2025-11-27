// providers/favorites_provider.dart

import 'package:flutter/foundation.dart'; // Untuk ChangeNotifier
import '../models/article.dart'; // Model article

// Provider untuk menyimpan daftar favorite di memory (runtime)
class FavoritesProvider extends ChangeNotifier {
  // List internal yang menyimpan Article favorite
  final List<Article> _favorites = [];

  // Getter: agar list tidak bisa dimodif langsung dari luar
  List<Article> get favorites => List.unmodifiable(_favorites);

  // Cek apakah id tertentu ada di favorite
  bool isFavorite(int id) {
    return _favorites.any((a) => a.id == id);
  }

  // Toggle favorite:
  // - kalau belum ada -> tambahkan
  // - kalau sudah ada -> hapus
  void toggleFavorite(Article article) {
    final idx = _favorites.indexWhere((a) => a.id == article.id);
    if (idx >= 0) {
      _favorites.removeAt(idx); // Hapus kalau sudah ada
    } else {
      _favorites.add(article); // Tambah kalau belum ada
    }
    notifyListeners(); // Beritahu widget yang mendengarkan
  }

  // Hapus favorite berdasarkan id (dipakai saat swipe di FavoritesPage)
  void removeFavoriteById(int id) {
    _favorites.removeWhere((a) => a.id == id);
    notifyListeners();
  }
}
