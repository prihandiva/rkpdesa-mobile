import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/usulan_provider.dart';
import '../../../core/utils/status_helper.dart';

class UsulanDetailScreen extends ConsumerWidget {
  final int id;

  const UsulanDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailState = ref.watch(usulanDetailProvider(id));

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Detail Usulan', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF8B5CF6),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF8B5CF6), Color(0xFF6366F1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: detailState.when(
        data: (data) {
          final statusConfig = StatusHelper.getStatusConfig(data['status']?.toString() ?? '');

          // Safely extract nested relation values
          final dusunNama = data['dusun'] is Map
              ? (data['dusun']['nama']?.toString() ?? '-')
              : '-';
          final rwNama = data['rw'] is Map
              ? (data['rw']['nama_rw']?.toString() ?? '-')
              : '-';
          final rtNama = data['rt'] is Map
              ? (data['rt']['nama_rt']?.toString() ?? '-')
              : '-';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: statusConfig.backgroundColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              statusConfig.label,
                              style: TextStyle(
                                color: statusConfig.textColor,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            data['tahun']?.toString() ?? '-',
                            style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF8B5CF6)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(
                        data['jenis_kegiatan']?.toString() ?? '-',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        data['deskripsi']?.toString() ?? 'Tidak ada deskripsi',
                        style: const TextStyle(fontSize: 14, color: Colors.grey),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Detail Information
                const Text(
                  'Informasi Lanjutan',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    children: [
                      _buildDetailRow(Icons.map, 'Dusun', dusunNama),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.home_work, 'RT / RW', '$rtNama / $rwNama'),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.category, 'Jenis Kegiatan', data['jenis']?.toString() ?? '-'),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.format_list_numbered, 'Prioritas', data['prioritas']?.toString() ?? '-'),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.calendar_today, 'Tahun', data['tahun']?.toString() ?? '-'),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: const Color(0xFF8B5CF6)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 4),
              Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1E293B))),
            ],
          ),
        ),
      ],
    );
  }
}
