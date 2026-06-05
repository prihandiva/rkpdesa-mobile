import 'package:flutter/foundation.dart';

class ApiConstants {
  // Use your local IP or loopback address. 
  // For web: http://127.0.0.1/RKPDesa/public/api (or localhost)
  // For Android emulator: http://10.0.2.2/RKPDesa/public/api
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:8000/api';
    }
    return 'http://10.0.2.2:8000/api';
  }
  
  static const String login = '/login';
  static const String logout = '/logout';
  static const String profile = '/profile';
  static const String dashboard = '/dashboard';
  static const String rpjm = '/rpjm';
  static const String rkpdesa = '/rkpdesa';
  static const String usulan = '/usulan';
  static const String beritaAcara = '/berita-acara';
  static const String fcmToken = '/fcm-token';
  
  static const String notifikasi = '/notifikasi';
  static const String notifikasiMarkAllRead = '/notifikasi/mark-all-read';
}
