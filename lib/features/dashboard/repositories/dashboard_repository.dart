import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepository(ref.watch(dioProvider));
});

class DashboardRepository {
  final Dio _dio;

  DashboardRepository(this._dio);

  Future<Map<String, dynamic>> getDashboardData() async {
    try {
      final response = await _dio.get(ApiConstants.dashboard);
      if (response.data['success'] == true) {
        return response.data['data'];
      }
      throw Exception('Failed to load dashboard data');
    } catch (e) {
      if (e is DioException && e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Failed to load dashboard data');
      }
      throw Exception('Network error');
    }
  }
}
