import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/usulan_provider.dart';
import 'usulan_detail_screen.dart';
import '../../../core/utils/status_helper.dart';

class UsulanListScreen extends ConsumerStatefulWidget {
  final String idDusun;
  final String dusunName;

  const UsulanListScreen({super.key, required this.idDusun, required this.dusunName});

  @override
  ConsumerState<UsulanListScreen> createState() => _UsulanListScreenState();
}

class _UsulanListScreenState extends ConsumerState<UsulanListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final params = UsulanListParams(
      idDusun: widget.idDusun,
      search: _searchQuery.isNotEmpty ? _searchQuery : null,
    );
    final listState = ref.watch(usulanListProvider(params));

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          widget.dusunName,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16),
        ),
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
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Cari kegiatan usulan...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          setState(() {
                            _searchQuery = '';
                          });
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: listState.when(
        data: (usulanList) {
          if (usulanList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inbox_outlined, size: 72, color: Colors.grey.shade300),
                  const SizedBox(height: 16),
                  Text(
                    'Tidak ada usulan ditemukan.',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 15),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () => ref.refresh(usulanListProvider(params).future),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: usulanList.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final item = usulanList[index];
                final statusConfig = StatusHelper.getStatusConfig(item['status']?.toString() ?? '');

                // Extract dusun name from relation (API loads with(['dusun','rw','rt']))
                final dusunNama = item['dusun'] is Map
                    ? (item['dusun']['nama']?.toString() ?? widget.dusunName)
                    : widget.dusunName;

                // RT / RW from relations
                final rwNama = item['rw'] is Map ? item['rw']['nama_rw']?.toString() ?? '' : '';
                final rtNama = item['rt'] is Map ? item['rt']['nama_rt']?.toString() ?? '' : '';
                final lokasiWilayah = [rtNama, rwNama].where((s) => s.isNotEmpty).join(' / ');

                return Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  color: Colors.white,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UsulanDetailScreen(id: item['id_usulan']),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title + Status badge
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  item['jenis_kegiatan']?.toString() ?? '-',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Color(0xFF1E293B),
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: statusConfig.backgroundColor,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  statusConfig.label,
                                  style: TextStyle(
                                    color: statusConfig.textColor,
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // Deskripsi
                          if (item['deskripsi'] != null && item['deskripsi'].toString().isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                item['deskripsi'].toString(),
                                style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          // Info row: dusun / wilayah / tahun
                          Row(
                            children: [
                              const Icon(Icons.location_on_outlined, size: 13, color: Colors.grey),
                              const SizedBox(width: 3),
                              Text(
                                lokasiWilayah.isNotEmpty ? '$dusunNama · $lokasiWilayah' : dusunNama,
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                              const Spacer(),
                              const Icon(Icons.calendar_today, size: 13, color: Colors.grey),
                              const SizedBox(width: 3),
                              Text(
                                item['tahun']?.toString() ?? '-',
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
