import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/banner_model.dart';

class ApiService {
  // Base URL MockAPI kamu
  static const String baseUrl = 'https://6a0b06d621e4456256971ac5.mockapi.io';

  Future<List<BannerModel>> fetchBanners() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/banners'));
      
      if (response.statusCode == 200) {
        List jsonResponse = json.decode(response.body);
        return jsonResponse.map((data) => BannerModel.fromJson(data)).toList();
      } else {
        throw Exception('Gagal memuat banner iklan');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
