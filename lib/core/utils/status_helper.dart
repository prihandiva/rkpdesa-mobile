import 'package:flutter/material.dart';

class StatusHelper {
  static Color getBgColor(String status) {
    switch (status.toLowerCase().trim()) {
      case 'proses':
        return const Color(0xFFDBEAFE);
      case 'pending':
        return const Color(0xFFFEF3C7);
      case 'terverifikasi':
        return const Color(0xFFD1FAE5);
      case 'gagal terverifikasi':
        return const Color(0xFFFEE2E2);
      case 'menunggu persetujuan bpd':
        return const Color(0xFFEDE9FE);
      case 'disetujui':
        return const Color(0xFFDCFCE7);
      case 'ditolak':
        return const Color(0xFFFCE7F3);
      default:
        return Colors.grey.shade200;
    }
  }

  static Color getTextColor(String status) {
    switch (status.toLowerCase().trim()) {
      case 'proses':
        return const Color(0xFF1D4ED8);
      case 'pending':
        return const Color(0xFF92400E);
      case 'terverifikasi':
        return const Color(0xFF065F46);
      case 'gagal terverifikasi':
        return const Color(0xFF991B1B);
      case 'menunggu persetujuan bpd':
        return const Color(0xFF5B21B6);
      case 'disetujui':
        return const Color(0xFF166534);
      case 'ditolak':
        return const Color(0xFF9D174D);
      default:
        return Colors.grey.shade800;
    }
  }
}
