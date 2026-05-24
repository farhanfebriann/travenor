import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// File ini berfungsi sebagai jembatan (helper) antara aplikasi Flutter dan database SQLite lokal.
/// Pola yang digunakan adalah "Singleton", artinya hanya ada SATU koneksi database
/// yang dibuka selama aplikasi berjalan untuk menghemat memori.
class DatabaseHelper {
  // Instance tunggal dari DatabaseHelper (Singleton pattern)
  static final DatabaseHelper instance = DatabaseHelper._internal();
  static Database? _database;

  DatabaseHelper._internal();

  // Fungsi getter untuk memanggil database. Jika belum ada, maka akan diinisialisasi (dibuat).
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // Fungsi untuk membuat/membuka file database bernama "travenor.db" di dalam penyimpanan HP
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'travenor.db');

    // openDatabase akan membuat file .db jika belum ada, lalu menjalankan _createTables
    return openDatabase(
      path,
      version: 1,
      onCreate: _createTables,
    );
  }

  // Fungsi yang dipanggil HANYA SEKALI saat database pertama kali dibuat.
  // Di sinilah kita mendefinisikan struktur tabel (kolom dan tipe datanya).
  Future<void> _createTables(Database db, int version) async {
    // 1. Membuat tabel 'favorites' untuk menyimpan data wisata yang di-bookmark
    await db.execute('''
      CREATE TABLE favorites (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        location TEXT NOT NULL,
        imageUrl TEXT NOT NULL,
        rating REAL NOT NULL,
        price REAL NOT NULL
      )
    ''');

    // 2. Membuat tabel 'users' untuk menyimpan data akun pengguna saat Register
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        profileImage TEXT
      )
    ''');
  }

  // ── Fungsi-Fungsi Tabel Users (Otentikasi & Profil) ────────────────────────

  /// Fungsi untuk Mendaftarkan Akun (Register/Sign Up).
  /// Mengembalikan ID baris jika sukses, atau -1 jika gagal (misal: email sudah dipakai).
  Future<int> registerUser(String name, String email, String password) async {
    final db = await database;
    try {
      return await db.insert(
        'users',
        {'name': name, 'email': email, 'password': password},
        conflictAlgorithm: ConflictAlgorithm.fail, // Gagal jika email kembar (UNIQUE)
      );
    } catch (e) {
      return -1; // Error biasanya terjadi karena email sudah terdaftar
    }
  }

  /// Fungsi untuk Masuk (Login/Sign In).
  /// Mengecek apakah email dan password ada yang cocok di dalam tabel 'users'.
  Future<Map<String, dynamic>?> loginUser(String email, String password) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ? AND password = ?',
      whereArgs: [email, password],
      limit: 1, // Kita hanya butuh 1 data yang cocok
    );
    if (result.isNotEmpty) {
      return result.first; // Berhasil login, kembalikan data user
    }
    return null; // Gagal login (data tidak ditemukan)
  }

  /// Fungsi untuk menyimpan lokasi file (path) foto profil baru ke database
  Future<int> updateProfileImage(String email, String imagePath) async {
    final db = await database;
    return await db.update(
      'users',
      {'profileImage': imagePath},
      where: 'email = ?',
      whereArgs: [email],
    );
  }

  /// Fungsi untuk menyimpan perubahan nama profil ke database
  Future<int> updateUserName(String email, String name) async {
    final db = await database;
    return await db.update(
      'users',
      {'name': name},
      where: 'email = ?',
      whereArgs: [email],
    );
  }

  // ── Fungsi-Fungsi Tabel Favorites (Bookmark) ──────────────────────────────

  /// Menyimpan destinasi wisata ke daftar favorit (Bookmark)
  Future<void> insertFavorite(Map<String, dynamic> destination) async {
    final db = await database;
    await db.insert(
      'favorites',
      destination,
      conflictAlgorithm: ConflictAlgorithm.replace, // Jika sudah ada, timpa (replace)
    );
  }

  /// Mengambil semua data dari tabel favorites untuk ditampilkan di layar
  Future<List<Map<String, dynamic>>> getFavorites() async {
    final db = await database;
    return db.query('favorites');
  }

  /// Menghapus destinasi dari tabel favorites berdasarkan ID-nya
  Future<void> deleteFavorite(String id) async {
    final db = await database;
    await db.delete(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Mengecek apakah sebuah destinasi (ID) sudah ada di tabel favorites
  /// Berguna untuk menentukan apakah icon bookmark harus berwarna penuh atau garis luar saja
  Future<bool> isFavorite(String id) async {
    final db = await database;
    final result = await db.query(
      'favorites',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return result.isNotEmpty; // Jika tidak kosong = berarti sudah di-favoritkan
  }

  /// Menutup koneksi database (jarang dipanggil secara manual, tapi *best practice*)
  Future<void> close() async {
    final db = await database;
    db.close();
  }
}
