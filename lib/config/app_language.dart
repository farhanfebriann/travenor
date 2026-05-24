
class AppLanguage {
  static String currentLanguage = 'en';

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'Home': 'Home',
      'Search': 'Search',
      'Saved': 'Saved',
      'Profile': 'Profile',
      'Settings': 'Settings',
      'Language': 'Language',
      'Dark Mode': 'Dark Mode',
      'Notifications': 'Notifications',
      'Account': 'Account',
      'Personal Information': 'Personal Information',
      'Security': 'Security',
      'Preferences': 'Preferences',
      'Log Out': 'Log Out',
      'Help & Support': 'Help & Support',
      'Previous Trips': 'Previous Trips',
      'Bookmarked': 'Bookmarked',
      'My Profile': 'My Profile',
      'Find your dream destination': 'Find your dream destination',
      'Search destinations, places...': 'Search destinations, places...',
      'Popular Destinations': 'Popular Destinations',
      'See All': 'See All',
      'Categories': 'Categories',
      'Results': 'Results',
      'Search Places': 'Search Places',
      'No results found': 'No results found',
      'Add Travel': 'Add Travel',
      'Destination Details': 'Destination Details',
      'Save Destination': 'Save Destination',
      'Reward Points': 'Reward Points',
      'Travel Trips': 'Travel Trips',
      'Bucket List': 'Bucket List',
      'Welcome Back!': 'Welcome Back!',
      'Sign in to continue your adventure.': 'Sign in to continue your adventure.',
    },
    'id': {
      'Home': 'Beranda',
      'Search': 'Cari',
      'Saved': 'Tersimpan',
      'Profile': 'Profil',
      'Settings': 'Pengaturan',
      'Language': 'Bahasa',
      'Dark Mode': 'Mode Gelap',
      'Notifications': 'Notifikasi',
      'Account': 'Akun',
      'Personal Information': 'Informasi Pribadi',
      'Security': 'Keamanan',
      'Preferences': 'Preferensi',
      'Log Out': 'Keluar',
      'Help & Support': 'Bantuan & Dukungan',
      'Previous Trips': 'Perjalanan Sebelumnya',
      'Bookmarked': 'Ditandai',
      'My Profile': 'Profil Saya',
      'Find your dream destination': 'Temukan destinasi impianmu',
      'Search destinations, places...': 'Cari destinasi, tempat...',
      'Popular Destinations': 'Destinasi Populer',
      'See All': 'Lihat Semua',
      'Categories': 'Kategori',
      'Results': 'Hasil',
      'Search Places': 'Cari Tempat',
      'No results found': 'Tidak ada hasil',
      'Add Travel': 'Tambah Perjalanan',
      'Destination Details': 'Detail Destinasi',
      'Save Destination': 'Simpan Destinasi',
      'Reward Points': 'Poin Hadiah',
      'Travel Trips': 'Perjalanan',
      'Bucket List': 'Daftar Impian',
      'Welcome Back!': 'Selamat Datang!',
      'Sign in to continue your adventure.': 'Masuk untuk melanjutkan petualangan.',
    }
  };

  static String get(String key) {
    return _localizedValues[currentLanguage]?[key] ?? key;
  }
}

extension StringTranslation on String {
  String get tr => AppLanguage.get(this);
}
