import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepository(ref.watch(dioProvider));
});

class NotificationRepository {
  final Dio _dio;

  NotificationRepository(this._dio);

  Future<List<dynamic>> getNotifications() async {
    try {
      final response = await _dio.get(ApiConstants.notifikasi);
      if (response.data['success'] == true) {
        return response.data['data'] as List<dynamic>;
      }
      throw Exception('Failed to load notifications');
    } catch (e) {
      if (e is DioException && e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Failed to load notifications');
      }
      throw Exception('Network error');
    }
  }

  Future<void> markAllAsRead() async {
    try {
      final response = await _dio.post(ApiConstants.notifikasiMarkAllRead);
      if (response.data['success'] != true) {
        throw Exception('Failed to mark notifications as read');
      }
    } catch (e) {
      if (e is DioException && e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Failed to mark notifications as read');
      }
      throw Exception('Network error');
    }
  }
}
