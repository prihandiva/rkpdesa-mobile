import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/rpjm_repository.dart';

class RPJMListParams {
  final String? idBidang;
  final String? search;

  RPJMListParams({this.idBidang, this.search});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RPJMListParams &&
        other.idBidang == idBidang &&
        other.search == search;
  }

  @override
  int get hashCode => idBidang.hashCode ^ search.hashCode;
}

final bidangListProvider = FutureProvider<List<dynamic>>((ref) async {
  final repository = ref.watch(rpjmRepositoryProvider);
  return repository.getBidang();
});

final rpjmListProvider = FutureProvider.family<List<dynamic>, RPJMListParams>((ref, params) async {
  final repository = ref.watch(rpjmRepositoryProvider);
  return repository.getRPJM(idBidang: params.idBidang, search: params.search);
});

final rpjmDetailProvider = FutureProvider.family<Map<String, dynamic>, int>((ref, id) async {
  final repository = ref.watch(rpjmRepositoryProvider);
  return repository.getRPJMDetail(id);
});
