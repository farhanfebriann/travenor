# 📋 Panduan Presentasi & Demo Aplikasi Travenor

Dokumen ini disusun khusus untuk membantu Anda melakukan presentasi dan demo aplikasi di depan dosen, penguji, atau audiens. Semua penjelasan teknis, letak kode, dan alur database telah dirangkum di bawah ini.

---

## 💾 1. Penjelasan Database

**Database apa yang digunakan?**
Aplikasi Travenor menggunakan **SQLite** (melalui *package* `sqflite` di Flutter). Ini adalah *Relational Database Management System* (RDBMS) yang berjalan secara lokal (langsung di dalam memori internal HP atau Emulator).

**Dari mana asalnya?**
Database tidak memerlukan server (seperti MySQL/XAMPP). File database bernama `travenor.db` dibuat dan dikelola secara otomatis oleh file **`lib/data/database/database_helper.dart`**.

**Apa fungsi databasenya di aplikasi ini?**
1. **Menyimpan Akun (Tabel `users`)**: Saat Anda mendemokan proses *Sign Up*, data *Nama*, *Email*, dan *Password* disimpan permanen di tabel ini.
2. **Validasi Login**: Saat *Sign In*, aplikasi akan menjalankan *query* ke tabel `users` untuk mengecek kecocokan email dan password. Jika tidak cocok, login ditolak.
3. **Menyimpan Foto Profil**: Jika Anda mengganti foto profil, *path* (lokasi file gambar di HP) disimpan ke dalam kolom `profileImage` di tabel `users`.
4. **Menyimpan Favorit (Tabel `favorites`)**: Menyimpan tempat wisata mana saja yang sudah di-bookmark/favoritkan oleh pengguna.

---

## 🛠️ 2. Penjelasan Fitur & Lokasi Kode

Saat presentasi, Anda bisa membuka file-file berikut untuk menunjukkan logika programnya:

### A. Fitur Login & Register Ketat
- **Cara Kerja**: Aplikasi mencegah masuknya pengguna tanpa mendaftar terlebih dahulu. Data didaftarkan ke SQLite, dan sesi *login* dipegang oleh Provider.
- **Lokasi Kode**:
  - `lib/screens/auth/sign_up_screen.dart` (Antarmuka registrasi).
  - `lib/screens/auth/sign_in_screen.dart` (Antarmuka login).
  - `lib/providers/auth_provider.dart` (Otak yang mengatur *state* apakah user sedang login atau belum, serta menampung data nama & email sementaranya).

### B. Fitur Profil Dinamis & Ganti Foto Profil
- **Cara Kerja**: Nama dan email di halaman Profil berubah sesuai dengan siapa yang sedang login. Fitur ganti foto menggunakan fungsi galeri HP bawaan (menggunakan *package* `image_picker`).
- **Lokasi Kode**:
  - `lib/screens/profile/profile_screen.dart` (Menampilkan nama, email, dan foto dari `AuthProvider`).
  - `lib/screens/profile/edit_profile_screen.dart` (Ada fungsi `_pickImage()` yang memanggil galeri untuk mengambil foto).

### C. Fitur Tambah Travel Tingkat Lanjut
- **Cara Kerja**: Admin/User dapat menambahkan destinasi wisata baru melalui form yang komprehensif. Form ini mencakup input untuk **Nama**, **Wilayah / Location**, **Deskripsi / Keterangan**, dan mendukung unggah **Foto/Gambar langsung dari Galeri HP** (menggunakan *Image Picker*). Setelah disimpan, *state management* (Provider) akan langsung meng-update UI Home dan Search.
- **Lokasi Kode**:
  - Tombol "+" (*Floating Action Button*) berada di: `lib/screens/home/home_screen.dart` (baris paling bawah sebelum penutup `Scaffold`).
  - Halaman form tambah wisata: `lib/screens/add_travel/add_travel_screen.dart`.
  - Otak penyimpanan *list travel*: `lib/providers/destination_provider.dart`.

### D. Fitur Search Bar
- **Cara Kerja**: Mengetik sesuatu di kotak pencarian akan langsung memfilter *list* destinasi yang dikelola oleh `DestinationProvider`.
- **Lokasi Kode**:
  - `lib/screens/search/search_screen.dart`.

### E. Fitur Tambahan (Settings, Help & Support)
- **Cara Kerja**: Halaman ini merupakan halaman fungsional UI statis agar saat tombol Setting atau Help diklik dari profil, aplikasinya berjalan (*navigasi* berhasil) dan tidak nge-*bug*.
- **Lokasi Kode**:
  - `lib/screens/profile/settings_screen.dart`
  - `lib/screens/profile/help_support_screen.dart`

### F. Fitur Dark Mode & Multi-Bahasa (Lokalisasi)
- **Cara Kerja**: Aplikasi mendukung perpindahan tema (Terang ke Gelap) dan bahasa (Inggris ke Indonesia) secara langsung (real-time) tanpa perlu *restart*. Menggunakan `SettingsProvider` yang mengatur status `isDarkMode` dan `languageCode`. Seluruh warna di dalam aplikasi memanggil konfigurasi ini. Fungsi teks bahasa dibungkus dengan ekstensi `.tr` (Translate) yang otomatis merubah string berdasarkan bahasa aktif.
- **Lokasi Kode**:
  - `lib/providers/settings_provider.dart` (Otak penyimpan status).
  - `lib/config/app_language.dart` (Kamus penerjemah).
  - `lib/config/app_colors.dart` (Konfigurasi warna yang menyesuaikan tema).

### G. Fitur Iklan Banners (Integrasi REST API)
- **Cara Kerja**: Aplikasi ini menampilkan slider iklan promosi dinamis di halaman utama. Data iklan (Judul, Gambar, dan Link Tujuan) tidak diketik secara statis (hardcode) melainkan diambil secara langsung *(fetch)* dari server luar (MockAPI.io) menggunakan protokol HTTP GET. Jika banner di-klik, aplikasi menggunakan *url_launcher* untuk membuka link promosi langsung di browser HP.
- **Lokasi Kode**:
  - `lib/data/services/api_service.dart` (Logika penarik data API dengan *package* http).
  - `lib/components/banner_slider.dart` (Widget antarmuka slider iklannya).
  - `lib/data/models/banner_model.dart` (Cetakan data pengubah JSON API menjadi objek Dart).

### H. Kustomisasi Logo Aplikasi (App Icon)
- **Cara Kerja**: Aplikasi memiliki ikon khusus buatan sendiri yang menggantikan logo *default* bawaan Flutter. Logo ini diterapkan menggunakan *package* tambahan `flutter_launcher_icons` yang bertugas me-*resize* dan meletakkan gambar secara otomatis ke dalam sistem terdalam Android maupun iOS.
- **Lokasi Kode & File**:
  - File mentah logo: `assets/images/app_logo.png`
  - Konfigurasi pemasang: `flutter_launcher_icons.yaml`
  - Lokasi hasil *generate* di sistem Android: `android/app/src/main/res/` (Masuk ke dalam folder `mipmap-hdpi`, `mipmap-xhdpi`, dst. Nama filenya `ic_launcher.png`).
  - Lokasi hasil *generate* di sistem iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`

---

## 📂 3. Susunan Folder & Arsitektur (Project Structure)

Untuk menjelaskan struktur proyek kepada penguji, aplikasi ini menggunakan pola **Moduler / Feature-Based**. Semuanya berpusat di folder `lib/`. 

Berikut susunan alurnya dari awal aplikasi dibuka:

```text
lib/
├── main.dart                      <- Titik awal (Entry Point) aplikasi. Di sini Provider (Auth & Destination) diinisialisasi.
├── routes.dart                    <- Pengatur jalan/navigasi. Semua rute layar (seperti '/home', '/login') didaftarkan di sini.
│
├── config/                        <- Berisi konstanta, warna, dan tema global (AppColors, AppConstants).
│
├── data/
│   ├── database/
│   │   └── database_helper.dart   <- (SANGAT PENTING) Konfigurasi Database SQLite, tabel users & tabel favorites.
│   ├── models/
│   │   └── banner_model.dart      <- Struktur data untuk iklan banner dari API.
│   └── services/
│       └── api_service.dart       <- File khusus untuk komunikasi HTTP (Narik data JSON dari MockAPI).
│
├── components/                    <- Komponen widget UI tambahan.
│   └── banner_slider.dart         <- Desain UI untuk slider iklan dinamis di halaman utama.
│
├── providers/                     <- (State Management / Otak Logika Aplikasi)
│   ├── auth_provider.dart         <- Menyimpan data user yang sedang online.
│   ├── destination_provider.dart  <- Menyimpan list data travel agar bisa diubah/ditambah.
│   └── favorites_provider.dart    <- Mengatur fitur bookmark.
│
├── models/                        <- Struktur cetakan data (seperti DestinationModel untuk bentuk data travel).
│
└── screens/                       <- Berisi SEMUA Tampilan Antarmuka (UI). Dipisah berdasarkan fitur:
    ├── auth/                      <- File Login, Register, Lupa Password.
    ├── main_wrapper/              <- File Bottom Navigation Bar (Bar navigasi bawah).
    ├── home/                      <- File home_screen.dart (Beranda aplikasi & tombol Tambah Travel).
    ├── search/                    <- File pencarian destinasi.
    ├── add_travel/                <- File form untuk memasukkan data travel baru.
    └── profile/                   <- Berisi profil pengguna, halaman Edit Profil, Settings, dan Help & Support.
```

---

## 🧠 4. Otak Utama Aplikasi (File yang Paling Sering Ditanyakan)

Sebagai contekan tambahan saat presentasi, file-file di bawah ini adalah file dengan "logika berat" yang paling sering dipertanyakan penguji. Semuanya **sudah diberi keterangan lengkap (komentar Bahasa Indonesia)** di dalam kodenya untuk memudahkan Anda belajar:

### 1. Database & Jaringan (Penyimpanan Data & API)
- `lib/data/database/database_helper.dart`: Mengatur koneksi SQLite, pembuatan tabel, fungsi insert, dan query data.
- `lib/data/services/api_service.dart`: Mengatur pemanggilan HTTP Request (GET) ke server eksternal (MockAPI) dengan penanganan *error* (Try-Catch) dan konversi data JSON.

### 2. State Management (Provider Pengelola Status)
- `lib/providers/destination_provider.dart`: Menjelaskan bagaimana *list* destinasi wisata disimpan dan ditambah (dari fitur *Add Travel*).
- `lib/providers/favorites_provider.dart`: Menjelaskan proses *Bookmark* wisata (tambah/hapus) langsung ke dalam SQLite.
- `lib/providers/settings_provider.dart`: Menjelaskan alur kerja *Dark Mode* dan pergantian Bahasa.
- `lib/providers/auth_provider.dart`: Menjelaskan logika cek kecocokan data saat Login, Register, dan penggantian Profil.

### 3. Layar Berlogika Tinggi (Screens)
- `lib/screens/auth/sign_in_screen.dart`: Penjelasan alur kode form untuk Login.
- `lib/screens/auth/sign_up_screen.dart`: Penjelasan alur kode validasi untuk Register.
- `lib/screens/add_travel/add_travel_screen.dart`: Penjelasan alur menyimpan foto galeri lokal dan mengirim data destinasi baru.

---

## 💡 5. Tips Saat Demo Presentasi

1. **Persiapan**: Pastikan emulator Android berjalan mulus.
2. **Demo "Gagal Login"**: Coba isi email dan password asal di menu *Sign In*. Tunjukkan notifikasi "*Invalid email or password*" untuk membuktikan keamanan berjalannya fungsi Database.
3. **Demo "Register & Sukses Login"**: Masuk ke menu *Sign Up*, isi nama dan email Anda. Lalu *Sign In* dengan akun tersebut. Buka menu Profil, tunjukkan bahwa nama dan email Anda sudah tertera di atas.
4. **Demo Ganti Foto**: Masuk ke menu *Edit Profile*, tekan ikon kamera, pilih foto dari galeri emulator, lalu klik *Save*. Tunjukkan bahwa foto profil di halaman sebelumnya langsung berganti!
5. **Demo Tambah Travel**: Buka halaman *Home*, tekan tombol `Add Travel` di kanan bawah.
   - Ketik nama wisata (misal: "Pantai Losari").
   - Ketik wilayahnya di kolom **Wilayah / Location** (misal: "Makassar, Sulawesi Selatan").
   - Ceritakan detailnya di kolom **Description / Keterangan**.
   - Tekan area **Image / Gambar** untuk mengambil foto pemandangan dari Galeri HP/Emulator.
   - Simpan, dan *scroll* di halaman Home untuk menunjukkan tempat tersebut sudah muncul lengkap dengan gambar aslinya! Buka juga menu *Search* dan ketik "Losari" untuk membuktikan fungsinya terintegrasi.
6. **Demo Fitur Iklan API & Tautan Luar**: Di halaman *Home*, tunjukkan slider iklan yang berputar sendiri di bawah kolom kategori. Jelaskan kepada penguji bahwa gambar ini diambil *live* dari server luar (MockAPI) melalui integrasi REST API HTTP GET. Lalu **klik salah satu gambar** untuk mendemokan bahwa aplikasinya mampu berinteraksi dengan browser sistem di HP (berpindah mulus membuka halaman web promosi).
7. **Demo Fitur 'Hidup' (Dark Mode & Bahasa)**: Masuk ke menu Profil lalu pilih **Settings**. Tunjukkan tombol saklar (switch) **Dark Mode** dan ubah bahasanya menjadi Indonesia. Tekan tombol back dan tunjukkan bagaimana tampilan aplikasi kini otomatis berwarna gelap dan semua menu telah berubah ke Bahasa Indonesia!
