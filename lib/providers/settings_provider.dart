import 'package:flutter/material.dart';

/// SettingsProvider bertugas mengatur konfigurasi visual aplikasi (Tema dan Bahasa).
/// Karena dibungkus dengan ChangeNotifier, setiap kali nilainya diubah,
/// seluruh antarmuka aplikasi akan di-render ulang secara otomatis.
class SettingsProvider extends ChangeNotifier {
  bool _isDarkMode = false; // Status apakah Dark Mode menyala
  String _languageCode = 'en'; // Kode bahasa saat ini (en = English, id = Indonesia)

  // Getter
  bool get isDarkMode => _isDarkMode;
  String get languageCode => _languageCode;

  /// Fungsi untuk mengganti mode Terang/Gelap (dipanggil dari tombol switch di halaman Settings).
  void toggleDarkMode(bool value) {
    _isDarkMode = value;
    notifyListeners(); // Merender ulang seluruh aplikasi dengan AppColors versi gelap/terang
  }

  /// Fungsi untuk mengganti bahasa aplikasi.
  void setLanguage(String code) {
    if (code == 'en' || code == 'id') {
      _languageCode = code;
      notifyListeners(); // Merender ulang seluruh teks yang menggunakan fungsi `.tr`
    }
  }
}
