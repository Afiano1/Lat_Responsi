// pages/favorites_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // Untuk akses FavoritesProvider
import '../providers/favorites_provider.dart'; // Provider favorites

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil provider
    final favProvider = Provider.of<FavoritesProvider>(context);
    final favorites = favProvider.favorites; // List favorite

    if (favorites.isEmpty) {
      // Kalau belum ada favorite, tampilkan pesan
      return const Center(
        child: Text('Belum ada favorite'),
      );
    }

    // ListView berisi item-item favorite
    return ListView.builder(
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final article = favorites[index]; // Ambil artikel

        // Dismissible agar bisa swipe untuk hapus
        return Dismissible(
          key: ValueKey(article.id),
          direction: DismissDirection.horizontal,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(left: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          secondaryBackground: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) {
            // Hapus dari provider
            favProvider.removeFavoriteById(article.id);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Item favorite dihapus')),
            );
          },
          child: ListTile(
            title: Text(
              article.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Text(article.newsSite),
          ),
        );
      },
    );
  }
}
