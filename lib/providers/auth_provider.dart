import 'package:flutter/material.dart';
import '../../data/database/database_helper.dart';

/// AuthProvider berfungsi sebagai "Otak" atau pengelola status (State Management) untuk akun pengguna.
/// Kelas ini memberitahu seluruh aplikasi apakah ada user yang sedang login, 
/// serta menyimpan data sementara (nama, email, foto profil) agar mudah ditampilkan di UI (seperti halaman Home/Profile).
class AuthProvider extends ChangeNotifier {
  String _name = '';
  String _email = '';
  String _profileImage = '';
  bool _isAuthenticated = false; // Status apakah user sudah berhasil login

  // Getter (Akses data dari luar kelas)
  String get name => _name;
  String get email => _email;
  String get profileImage => _profileImage;
  bool get isAuthenticated => _isAuthenticated;

  /// Fungsi untuk Login.
  /// Mengecek ke DatabaseHelper. Jika cocok, data akan disimpan ke dalam variabel lokal provider ini
  /// dan `notifyListeners()` dipanggil agar layar otomatis berubah (navigasi ke Home).
  Future<String?> login(String email, String password) async {
    final user = await DatabaseHelper.instance.loginUser(email, password);
    if (user != null) {
      _name = user['name'];
      _email = user['email'];
      _profileImage = user['profileImage'] ?? '';
      _isAuthenticated = true;
      notifyListeners(); // Memberi tahu semua widget yang memantau provider ini untuk me-render ulang (rebuild)
      return null; // Null berarti sukses (tidak ada pesan error)
    }
    return 'Invalid email or password'; // String ini akan menjadi pesan error yang muncul di SnackBar
  }

  /// Fungsi untuk Mendaftar (Register).
  /// Menyimpan data baru ke database. Jika sukses, pengguna langsung dianggap login.
  Future<String?> register(String name, String email, String password) async {
    final id = await DatabaseHelper.instance.registerUser(name, email, password);
    if (id != -1) {
      _name = name;
      _email = email;
      _profileImage = '';
      _isAuthenticated = true;
      notifyListeners();
      return null; // Sukses
    }
    return 'Email already registered'; // Gagal karena email sudah ada di SQLite
  }

  /// Menyimpan perubahan foto profil ke database, lalu memperbarui UI di aplikasi.
  Future<void> updateProfileImage(String imagePath) async {
    await DatabaseHelper.instance.updateProfileImage(_email, imagePath);
    _profileImage = imagePath;
    notifyListeners(); // Otomatis mengubah foto di layar Home & Profile
  }

  /// Menyimpan perubahan nama profil ke database, lalu memperbarui UI secara real-time.
  Future<void> updateProfile(String name) async {
    await DatabaseHelper.instance.updateUserName(_email, name);
    _name = name;
    notifyListeners(); // Teks "Good Morning! [Nama]" di Home akan langsung berubah berkat fungsi ini
  }

  /// Fungsi untuk Logout (Keluar).
  /// Menghapus semua data dari memori sementara provider ini agar akun aman.
  void logout() {
    _name = '';
    _email = '';
    _profileImage = '';
    _isAuthenticated = false;
    notifyListeners();
  }
}
