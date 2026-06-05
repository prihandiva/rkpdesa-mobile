import 'package:flutter/material.dart';

class StatusConfig {
  final Color backgroundColor;
  final Color textColor;
  final String label;

  const StatusConfig({
    required this.backgroundColor,
    required this.textColor,
    required this.label,
  });
}

class StatusHelper {
  // Background colors: medium-saturation pastels — visually clear, not washed out
  static Color getBgColor(String status) {
    switch (status.toLowerCase().trim()) {
      case 'proses':
        return const Color(0xFFBFDBFE); // blue-200
      case 'pending':
        return const Color(0xFFFDE68A); // amber-200
      case 'terverifikasi':
        return const Color(0xFFA7F3D0); // emerald-200
      case 'gagal terverifikasi':
        return const Color(0xFFFECACA); // red-200
      case 'menunggu persetujuan bpd':
        return const Color(0xFFDDD6FE); // violet-200
      case 'disetujui':
        return const Color(0xFFBBF7D0); // green-200
      case 'ditolak':
        return const Color(0xFFFBCFE8); // pink-200
      default:
        return Colors.grey.shade200;
    }
  }

  // Text colors: deep, saturated tones for readability on the above backgrounds
  static Color getTextColor(String status) {
    switch (status.toLowerCase().trim()) {
      case 'proses':
        return const Color(0xFF1D4ED8); // blue-700
      case 'pending':
        return const Color(0xFF78350F); // amber-900
      case 'terverifikasi':
        return const Color(0xFF047857); // emerald-700
      case 'gagal terverifikasi':
        return const Color(0xFFB91C1C); // red-700
      case 'menunggu persetujuan bpd':
        return const Color(0xFF5B21B6); // violet-700
      case 'disetujui':
        return const Color(0xFF15803D); // green-700
      case 'ditolak':
        return const Color(0xFFBE185D); // pink-700
      default:
        return Colors.grey.shade700;
    }
  }

  static StatusConfig getStatusConfig(String status) {
    final cleaned = status.trim();
    String label = cleaned;
    if (cleaned.isNotEmpty) {
      label = cleaned.split(' ').map((word) {
        if (word.isEmpty) return '';
        return '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}';
      }).join(' ');
    }
    return StatusConfig(
      backgroundColor: getBgColor(cleaned),
      textColor: getTextColor(cleaned),
      label: label.isEmpty ? '-' : label,
    );
  }
}
