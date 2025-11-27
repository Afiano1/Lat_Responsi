// lib/pages/home_page.dart

import 'package:flutter/material.dart';
// ✅ IMPORT INI WAJIB supaya class Provider dikenal
import 'package:provider/provider.dart';

import '../models/article.dart';
import '../providers/favorites_provider.dart';
import '../services/api_service.dart';
import '../widgets/article_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final Map<ArticleMenu, Future<List<Article>>> _futures = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    _futures[ArticleMenu.articles] = ApiService.fetchArticles(
      menu: ArticleMenu.articles,
    );
    _futures[ArticleMenu.blogs] = ApiService.fetchArticles(
      menu: ArticleMenu.blogs,
    );
    _futures[ArticleMenu.reports] = ApiService.fetchArticles(
      menu: ArticleMenu.reports,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  ArticleMenu _menuFromIndex(int index) {
    switch (index) {
      case 0:
        return ArticleMenu.articles;
      case 1:
        return ArticleMenu.blogs;
      case 2:
        return ArticleMenu.reports;
      default:
        return ArticleMenu.articles;
    }
  }

  @override
  Widget build(BuildContext context) {
    // ⬇️ di sini butuh Provider dari package:provider
    final favProvider = Provider.of<FavoritesProvider>(context);

    return Column(
      children: [
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 4,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.explore, color: Colors.deepPurple),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Jelajahi berita seputar spaceflight 🚀',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        TabBar(
          controller: _tabController,
          labelColor: Colors.deepPurple,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.deepPurple,
          tabs: const [
            Tab(text: 'Articles'),
            Tab(text: 'Blogs'),
            Tab(text: 'Reports'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: List.generate(3, (index) {
              final menu = _menuFromIndex(index);
              final future = _futures[menu]!;

              return FutureBuilder<List<Article>>(
                future: future,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  final data = snapshot.data ?? [];
                  if (data.isEmpty) {
                    return const Center(child: Text('Tidak ada data'));
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      final newFuture = ApiService.fetchArticles(menu: menu);
                      setState(() {
                        _futures[menu] = newFuture;
                      });
                      await newFuture;
                    },
                    child: ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, i) {
                        final article = data[i];
                        final isFav = favProvider.isFavorite(article.id);
                        return ArticleCard(
                          article: article,
                          isFavorite: isFav,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(
                                  articleId: article.id,
                                  menu: menu,
                                ),
                              ),
                            );
                          },
                          onFavoriteTap: () {
                            favProvider.toggleFavorite(article);
                          },
                        );
                      },
                    ),
                  );
                },
              );
            }),
          ),
        ),
      ],
    );
  }
}
