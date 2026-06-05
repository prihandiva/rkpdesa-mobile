import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_constants.dart';

class RKPDesaRepository {
  final Dio _dio;

  RKPDesaRepository(this._dio);

  Future<List<dynamic>> getTahun() async {
    try {
      final response = await _dio.get('${ApiConstants.rkpdesa}/tahun');
      if (response.data['success'] == true) {
        return response.data['data'] as List<dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load tahun');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<dynamic>> getRKPDesa({String? tahun, String? search}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (tahun != null && tahun.isNotEmpty) {
        queryParams['tahun'] = tahun;
      }
      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      final response = await _dio.get(
        ApiConstants.rkpdesa,
        queryParameters: queryParams,
      );
      if (response.data['success'] == true) {
        return response.data['data']['data'] as List<dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load rkpdesa');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getRKPDesaDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConstants.rkpdesa}/$id');
      if (response.data['success'] == true) {
        return response.data['data'] as Map<String, dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load rkpdesa detail');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}

final rkpDesaRepositoryProvider = Provider<RKPDesaRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return RKPDesaRepository(dio);
});
