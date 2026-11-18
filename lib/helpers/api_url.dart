import 'package:flutter/foundation.dart';

class ApiUrl {
  // Untuk Android Emulator gunakan '10.0.2.2'.
  // Untuk Web / Desktop gunakan 'localhost'.
  // Jika menggunakan HP fisik asli melalui Wi-Fi, ganti dengan IP laptop: '192.168.0.119'.
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost/toko-api/public';
    } else if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2/toko-api/public';
    } else {
      return 'http://localhost/toko-api/public';
    }
  }

  static String get registrasi => '$baseUrl/registrasi';
  static String get login => '$baseUrl/login';
  static String get listProduk => '$baseUrl/produk';
  static String get createProduk => '$baseUrl/produk';

  static String updateProduk(int id) {
    return '$baseUrl/produk/$id/update';
  }

  static String showProduk(int id) {
    return '$baseUrl/produk/$id';
  }

  static String deleteProduk(int id) {
    return '$baseUrl/produk/$id';
  }
}
