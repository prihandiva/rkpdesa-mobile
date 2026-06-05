import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/usulan_repository.dart';

class UsulanListParams {
  final String? idDusun;
  final String? search;

  UsulanListParams({this.idDusun, this.search});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UsulanListParams &&
        other.idDusun == idDusun &&
        other.search == search;
  }

  @override
  int get hashCode => idDusun.hashCode ^ search.hashCode;
}

final dusunListProvider = FutureProvider<List<dynamic>>((ref) async {
  final repository = ref.watch(usulanRepositoryProvider);
  return repository.getDusun();
});

final usulanListProvider = FutureProvider.family<List<dynamic>, UsulanListParams>((ref, params) async {
  final repository = ref.watch(usulanRepositoryProvider);
  return repository.getUsulan(idDusun: params.idDusun, search: params.search);
});

final usulanDetailProvider = FutureProvider.family<Map<String, dynamic>, int>((ref, id) async {
  final repository = ref.watch(usulanRepositoryProvider);
  return repository.getUsulanDetail(id);
});
