// services/auth_service.dart

import 'package:shared_preferences/shared_preferences.dart'; // Untuk simpan data lokal

// Service sederhana untuk login/registrasi lokal
// Tidak ada backend beneran, hanya simulasi menggunakan SharedPreferences
class AuthService {
  // Key untuk menyimpan data di SharedPreferences
  static const _keyUsername = 'username';
  static const _keyPassword = 'password';
  static const _keyIsLoggedIn = 'is_logged_in';

  // Fungsi registrasi: simpan username + password
  static Future<void> register({
    required String username,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance(); // Dapatkan instance
    await prefs.setString(_keyUsername, username); // Simpan username
    await prefs.setString(_keyPassword, password); // Simpan password
  }

  // Fungsi login: cek username + password sama dengan yang tersimpan
  static Future<bool> login({
    required String username,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance(); // Instance prefs
    final savedUser = prefs.getString(_keyUsername); // Ambil username tersimpan
    final savedPass = prefs.getString(_keyPassword); // Ambil password tersimpan

    // Kalau belum pernah registrasi, pasti gagal login
    if (savedUser == null || savedPass == null) {
      return false;
    }

    // Cek kecocokan
    final success = (savedUser == username && savedPass == password);
    if (success) {
      // Kalau berhasil, tandai is_logged_in = true
      await prefs.setBool(_keyIsLoggedIn, true);
    }
    return success; // Return true / false
  }

  // Fungsi logout: set is_logged_in = false
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
  }

  // Cek apakah user sedang logged in
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ??
        false; // default false kalau belum ada
  }

  // Ambil username yang sedang aktif
  static Future<String?> getCurrentUsername() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUsername);
  }
}
