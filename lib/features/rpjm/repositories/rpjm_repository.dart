import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/network/api_client.dart';
import '../../../core/constants/api_constants.dart';

class RPJMRepository {
  final Dio _dio;

  RPJMRepository(this._dio);

  Future<List<dynamic>> getBidang() async {
    try {
      final response = await _dio.get('${ApiConstants.rpjm}/bidang');
      if (response.data['success'] == true) {
        return response.data['data'] as List<dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load bidang');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<List<dynamic>> getRPJM({String? idBidang, String? search}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (idBidang != null && idBidang.isNotEmpty) {
        queryParams['id_bidang'] = idBidang;
      }
      if (search != null && search.isNotEmpty) {
        queryParams['search'] = search;
      }

      final response = await _dio.get(
        ApiConstants.rpjm,
        queryParameters: queryParams,
      );
      if (response.data['success'] == true) {
        return response.data['data']['data'] as List<dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load rpjm');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }

  Future<Map<String, dynamic>> getRPJMDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConstants.rpjm}/$id');
      if (response.data['success'] == true) {
        return response.data['data'] as Map<String, dynamic>;
      }
      throw Exception(response.data['message'] ?? 'Failed to load rpjm detail');
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}

final rpjmRepositoryProvider = Provider<RPJMRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return RPJMRepository(dio);
});
