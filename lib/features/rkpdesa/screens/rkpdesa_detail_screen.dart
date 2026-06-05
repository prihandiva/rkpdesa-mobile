import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/rkpdesa_provider.dart';
import '../../../core/utils/status_helper.dart';
import 'package:intl/intl.dart';

class RKPDesaDetailScreen extends ConsumerWidget {
  final int id;

  const RKPDesaDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailState = ref.watch(rkpDesaDetailProvider(id));

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Detail RKP Desa', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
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
          final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);
          final jumlahRaw = data['jumlah'];
          final jumlah = jumlahRaw != null
              ? formatter.format(double.tryParse(jumlahRaw.toString()) ?? 0)
              : '-';

          // Safely extract bidang: from relation master_bidang or direct field
          final bidangNama = data['master_bidang'] is Map
              ? (data['master_bidang']['nama']?.toString() ?? '-')
              : '-';

          // Fallback: if rkpdesa fields empty, try from related usulan
          final relatedUsulan = data['usulan'] is Map ? data['usulan'] as Map : null;
          final String lokasi = _firstNonEmpty([
            data['lokasi']?.toString(),
            relatedUsulan?['lokasi']?.toString(),
          ]);
          final String volume = _firstNonEmpty([
            data['volume']?.toString(),
            relatedUsulan?['volume']?.toString(),
          ]);
          final String penerima = _firstNonEmpty([
            data['penerima']?.toString(),
            relatedUsulan?['penerima']?.toString(),
          ]);
          final String waktu = _firstNonEmpty([
            data['waktu']?.toString(),
            relatedUsulan?['waktu']?.toString(),
          ]);
          final String dataExisting = _firstNonEmpty([
            data['data_existing']?.toString(),
            relatedUsulan?['deskripsi']?.toString(),
          ]);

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
                        dataExisting.isEmpty ? 'Tidak ada data existing' : dataExisting,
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
                      _buildDetailRow(Icons.location_on, 'Lokasi', lokasi.isEmpty ? '-' : lokasi),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.account_balance_wallet, 'Jumlah Biaya', jumlah),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.timer, 'Waktu Pelaksanaan', waktu.isEmpty ? '-' : waktu),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.view_in_ar, 'Volume', volume.isEmpty ? '-' : volume),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.groups, 'Penerima', penerima.isEmpty ? '-' : penerima),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.category, 'Bidang', bidangNama),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.flag, 'Prioritas', data['prioritas']?.toString() ?? '-'),
                      const Divider(height: 24),
                      _buildDetailRow(Icons.archive, 'Jenis', data['jenis']?.toString() ?? '-'),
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

  // Returns first non-null, non-empty string from the list
  static String _firstNonEmpty(List<String?> values) {
    for (final v in values) {
      if (v != null && v.trim().isNotEmpty) return v.trim();
    }
    return '';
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
