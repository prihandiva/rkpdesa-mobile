import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_constants.dart';

class UsulanRepository {
  final Dio _dio;

  UsulanRepository(this._dio);

  Future<List<dynamic>> getDusun() async {
    try {
      final response = await _dio.get('${ApiConstants.usulan}/dusun');
      if (response.data['success'] == true) {
        return response.data['data'] as List<dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load dusun');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<dynamic>> getUsulan({String? idDusun, String? search, bool activeYear = true}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (idDusun != null && idDusun.isNotEmpty) {
        queryParams['id_dusun'] = idDusun;
      }
      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }
      if (activeYear) {
        queryParams['active_year'] = 'true';
      }

      final response = await _dio.get(
        ApiConstants.usulan,
        queryParameters: queryParams,
      );
      if (response.data['success'] == true) {
        return response.data['data']['data'] as List<dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load usulan');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getUsulanDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConstants.usulan}/$id');
      if (response.data['success'] == true) {
        return response.data['data'] as Map<String, dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load usulan detail');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}

final usulanRepositoryProvider = Provider<UsulanRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return UsulanRepository(dio);
});
