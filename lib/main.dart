// main.dart
import 'package:flutter/material.dart'; // Paket UI utama Flutter
import 'package:provider/provider.dart'; // Untuk state management sederhana
import 'providers/favorites_provider.dart'; // Provider untuk data favorite
import 'pages/splash_page.dart'; // Halaman splash sebagai entry pertama app

void main() {
  // Fungsi utama yang dijalankan pertama kali
  runApp(const MyApp()); // Menjalankan widget MyApp sebagai root
}

class MyApp extends StatelessWidget {
  // Root widget aplikasi
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Build context adalah "konteks" posisi widget di tree
    return MultiProvider(
      // MultiProvider: kita bisa daftar beberapa provider sekaligus
      providers: [
        ChangeNotifierProvider(
          // Provider untuk FavoritesProvider
          create: (_) => FavoritesProvider(), // Inisialisasi instance
        ),
      ],
      child: MaterialApp(
        // Akar MaterialApp
        title: 'Spaceflight News', // Judul aplikasi
        debugShowCheckedModeBanner: false, // Menghilangkan banner debug
        theme: ThemeData(
          // Theme global aplikasi
          colorScheme: ColorScheme.fromSeed(
            // Gunakan Material 3 color dari seed
            seedColor: Colors.deepPurple, // Warna dasar (bisa diganti)
            brightness: Brightness.light, // Mode terang
          ),
          useMaterial3: true, // Mengaktifkan Material 3
          scaffoldBackgroundColor: const Color(0xFFF3F4F6), // Warna background umum
          appBarTheme: const AppBarTheme(
            // Styling AppBar
            centerTitle: true, // Title berada di tengah
            elevation: 0, // Tanpa bayangan bawaan
            backgroundColor: Colors.transparent, // Transparan, nanti pakai container sendiri
          ),
        ),
        home: const SplashPage(), // Halaman pertama yang dibuka
      ),
    );
  }
}
