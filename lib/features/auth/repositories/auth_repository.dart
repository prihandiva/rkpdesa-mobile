import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../../../core/storage/local_storage.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dio = ref.watch(dioProvider);
  return AuthRepository(dio);
});

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  Future<bool> login(String login, String password) async {
    try {
      final response = await _dio.post(ApiConstants.login, data: {
        'login': login,
        'password': password,
      });

      if (response.data['success'] == true) {
        final token = response.data['data']['token'];
        await LocalStorage.saveToken(token);
        return true;
      }
      return false;
    } catch (e) {
      if (e is DioException && e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Login failed');
      }
      throw Exception('Network error');
    }
  }

  Future<void> logout() async {
    try {
      await _dio.post(ApiConstants.logout);
    } catch (_) {
      // Ignore errors on logout, we will clear local token anyway
    } finally {
      await LocalStorage.deleteToken();
    }
  }

  Future<bool> checkAuthStatus() async {
    final token = await LocalStorage.getToken();
    return token != null;
  }
}
