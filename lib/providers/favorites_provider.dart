import 'package:flutter/foundation.dart';
import '../helpers/database_helper.dart'; // Catatan: ini merujuk ke database helper lama/lainnya (pastikan jalurnya benar, misal data/database)
import '../models/destination_model.dart';

/// FavoritesProvider bertugas mengatur destinasi wisata apa saja yang di-bookmark (disimpan) oleh pengguna.
/// Provider ini langsung terhubung dengan SQLite Database agar data tersimpan permanen.
class FavoritesProvider extends ChangeNotifier {
  // Mengambil instansi dari database SQLite
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  
  // List lengkap berisi data destinasi yang di-favoritkan
  List<Map<String, dynamic>> _favorites = [];
  
  // Set ini hanya berisi ID destinasi favorit.
  // Set digunakan agar proses pencarian (isFavorite) jauh lebih cepat dibandingkan List.
  final Set<String> _favoriteIds = {};

  List<Map<String, dynamic>> get favorites => _favorites;
  Set<String> get favoriteIds => _favoriteIds;

  FavoritesProvider() {
    loadFavorites(); // Saat provider dipanggil pertama kali, langsung muat data dari database
  }

  /// Membaca semua data favorit dari tabel 'favorites' di SQLite,
  /// lalu memindahkannya ke dalam variabel List dan Set agar mudah ditampilkan di UI.
  Future<void> loadFavorites() async {
    _favorites = await _dbHelper.getFavorites();
    _favoriteIds.clear();
    for (final fav in _favorites) {
      _favoriteIds.add(fav['id'] as String);
    }
    notifyListeners();
  }

  /// Mengecek dengan cepat apakah suatu ID wisata ada di dalam daftar favorit.
  bool isFavorite(String id) => _favoriteIds.contains(id);

  /// Fungsi untuk mengubah status Bookmark (tombol pita di gambar wisata).
  /// Jika sudah ada, hapus. Jika belum ada, tambahkan ke database.
  Future<void> toggleFavorite(DestinationModel destination) async {
    if (_favoriteIds.contains(destination.id)) {
      // PROSES HAPUS (UN-FAVORITE)
      await _dbHelper.deleteFavorite(destination.id);
      _favoriteIds.remove(destination.id);
      _favorites.removeWhere((f) => f['id'] == destination.id);
    } else {
      // PROSES TAMBAH (FAVORITE)
      await _dbHelper.insertFavorite(destination.toMap());
      _favoriteIds.add(destination.id);
      _favorites.add(destination.toMap());
    }
    notifyListeners(); // Merender ulang ikon pita agar berubah warnanya (aktif/non-aktif)
  }
}
