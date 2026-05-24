import 'package:flutter/material.dart';
import '../../models/destination_model.dart';
import '../../utils/dummy_data.dart';

/// DestinationProvider bertugas sebagai penyimpan data (State Management) khusus untuk daftar destinasi wisata.
/// Semua halaman (Home, Search, Explore) akan membaca data dari provider ini.
class DestinationProvider extends ChangeNotifier {
  // Secara bawaan (default), kita memuat data palsu dari DummyData agar aplikasi tidak kosong.
  final List<DestinationModel> _destinations = List.from(DummyData.destinations);

  // Fungsi untuk mengambil/membaca daftar destinasi
  List<DestinationModel> get destinations => _destinations;

  /// Fungsi ini dipanggil dari halaman AddTravelScreen.
  /// Berfungsi untuk menambahkan destinasi baru ke dalam daftar.
  void addDestination(DestinationModel destination) {
    _destinations.add(destination); // Tambahkan data baru ke dalam list
    notifyListeners(); // Umumkan ke seluruh aplikasi bahwa ada data baru agar UI otomatis diperbarui
  }
}
