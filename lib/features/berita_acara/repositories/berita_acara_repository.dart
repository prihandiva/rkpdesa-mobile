import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';

final beritaAcaraRepositoryProvider = Provider<BeritaAcaraRepository>((ref) {
  return BeritaAcaraRepository(ref.watch(dioProvider));
});

class BeritaAcaraRepository {
  final Dio _dio;

  BeritaAcaraRepository(this._dio);

  Future<List<dynamic>> getBeritaAcara({String? jenis, String? search}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (jenis != null && jenis.isNotEmpty) {
        queryParams['jenis'] = jenis.toLowerCase();
      }
      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      final response = await _dio.get(
        ApiConstants.beritaAcara,
        queryParameters: queryParams,
      );

      if (response.data['success'] == true) {
        return response.data['data']['data'] as List<dynamic>; // Laravel paginate
      }
      throw Exception('Failed to load berita acara');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getBeritaAcaraDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConstants.beritaAcara}/$id');
      if (response.data['success'] == true) {
        return response.data['data'] as Map<String, dynamic>;
      }
      throw Exception('Failed to load detail');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
