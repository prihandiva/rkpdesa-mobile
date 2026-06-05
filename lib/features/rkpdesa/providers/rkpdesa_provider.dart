import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/rkpdesa_repository.dart';

class RKPDesaListParams {
  final String? tahun;
  final String? search;

  RKPDesaListParams({this.tahun, this.search});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RKPDesaListParams &&
        other.tahun == tahun &&
        other.search == search;
  }

  @override
  int get hashCode => tahun.hashCode ^ search.hashCode;
}

final tahunListProvider = FutureProvider<List<dynamic>>((ref) async {
  final repository = ref.watch(rkpDesaRepositoryProvider);
  return repository.getTahun();
});

final rkpDesaListProvider = FutureProvider.family<List<dynamic>, RKPDesaListParams>((ref, params) async {
  final repository = ref.watch(rkpDesaRepositoryProvider);
  return repository.getRKPDesa(tahun: params.tahun, search: params.search);
});

final rkpDesaDetailProvider = FutureProvider.family<Map<String, dynamic>, int>((ref, id) async {
  final repository = ref.watch(rkpDesaRepositoryProvider);
  return repository.getRKPDesaDetail(id);
});
