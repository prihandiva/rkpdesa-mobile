import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/berita_acara_provider.dart';

class BeritaAcaraDetailScreen extends ConsumerWidget {
  final int id;

  const BeritaAcaraDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detailState = ref.watch(beritaAcaraDetailProvider(id));

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Detail Berita Acara', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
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
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: detailState.when(
        data: (data) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildMainCard(context, data),
                const SizedBox(height: 16),
                _buildInfoCard(data),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Gagal memuat detail: $e')),
      ),
    );
  }

  Widget _buildMainCard(BuildContext context, Map<String, dynamic> data) {
    final pdfUrl = data['pdf_url'];
    final hasPdf = pdfUrl != null && pdfUrl.toString().isNotEmpty;

    String dateStr = '';
    try {
      if (data['tanggal'] != null) {
        final dt = DateTime.parse(data['tanggal']).toLocal();
        dateStr = DateFormat('dd/MM/yyyy').format(dt);
      }
    } catch (_) {}

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.description, color: Colors.blue.shade700),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: hasPdf ? Colors.green.shade50 : Colors.red.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(hasPdf ? Icons.check_circle_outline : Icons.cancel_outlined, color: hasPdf ? Colors.green.shade700 : Colors.red.shade700, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      hasPdf ? 'Ada' : 'Belum',
                      style: TextStyle(color: hasPdf ? Colors.green.shade700 : Colors.red.shade700, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            dateStr.isNotEmpty ? '${data['hari'] ?? ''}, $dateStr' : (data['hari'] ?? 'Tanggal tidak diketahui'),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: Color(0xFF1E293B),
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Text(
              '# BA-${data['id_berita'] ?? '00'}-$dateStr',
              style: TextStyle(color: Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              icon: Icon(hasPdf ? Icons.picture_as_pdf : Icons.not_interested, color: hasPdf ? Colors.red.shade700 : Colors.grey.shade600),
              label: Text(
                hasPdf ? 'Lihat PDF' : 'Belum ada PDF',
                style: TextStyle(
                  color: hasPdf ? Colors.red.shade700 : Colors.grey.shade600,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: hasPdf ? Colors.red.shade50 : Colors.grey.shade100,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: hasPdf
                  ? () async {
                      final url = Uri.parse(pdfUrl);
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url, mode: LaunchMode.externalApplication);
                      } else {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Tidak dapat membuka PDF')),
                          );
                        }
                      }
                    }
                  : null,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(Map<String, dynamic> data) {
    String dateStr = '';
    try {
      if (data['tanggal'] != null) {
        final dt = DateTime.parse(data['tanggal']).toLocal();
        dateStr = DateFormat('EEEE, d MMMM yyyy', 'id_ID').format(dt);
      }
    } catch (_) {}

    final pemimpinName = data['pemimpin_pegawai'] != null ? data['pemimpin_pegawai']['nama_pegawai'] : (data['pemimpin'] ?? '-');
    final notulisName = data['notulis1_pegawai'] != null ? data['notulis1_pegawai']['nama_pegawai'] : (data['notulis1'] ?? '-');

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
              ),
              const SizedBox(width: 12),
              const Text(
                'Informasi Berita Acara',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildInfoRow(Icons.person_outline, 'PEMIMPIN RAPAT', pemimpinName),
          const Divider(height: 32, color: Color(0xFFF1F5F9)),
          _buildInfoRow(Icons.edit_note, 'NOTULIS', notulisName),
          const Divider(height: 32, color: Color(0xFFF1F5F9)),
          _buildInfoRow(Icons.calendar_today_outlined, 'TANGGAL', dateStr),
          const Divider(height: 32, color: Color(0xFFF1F5F9)),
          _buildInfoRow(Icons.access_time, 'WAKTU', '${data['jam_mulai'] ?? '-'} s/d ${data['jam_selesai'] ?? '-'}'),
          const Divider(height: 32, color: Color(0xFFF1F5F9)),
          _buildInfoRow(Icons.business_outlined, 'TEMPAT', data['tempat'] ?? '-'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.grey.shade400, size: 24),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey.shade500, letterSpacing: 0.5),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF334155)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
