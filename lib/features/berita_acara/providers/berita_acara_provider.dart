import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/berita_acara_repository.dart';

// Parameters for the list provider (jenis, search)
class BeritaAcaraListParams {
  final String? jenis;
  final String? search;

  BeritaAcaraListParams({this.jenis, this.search});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BeritaAcaraListParams &&
        other.jenis == jenis &&
        other.search == search;
  }

  @override
  int get hashCode => jenis.hashCode ^ search.hashCode;
}

final beritaAcaraListProvider = FutureProvider.family<List<dynamic>, BeritaAcaraListParams>((ref, params) async {
  final repository = ref.watch(beritaAcaraRepositoryProvider);
  return repository.getBeritaAcara(jenis: params.jenis, search: params.search);
});

final beritaAcaraDetailProvider = FutureProvider.family<Map<String, dynamic>, int>((ref, id) async {
  final repository = ref.watch(beritaAcaraRepositoryProvider);
  return repository.getBeritaAcaraDetail(id);
});
