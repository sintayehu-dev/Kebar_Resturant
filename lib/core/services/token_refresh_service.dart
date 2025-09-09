import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:kebar_restaurant/core/constants/app_constants.dart';
import 'package:kebar_restaurant/core/utils/local_storage.dart';
import 'package:kebar_restaurant/features/auth/domain/entities/login/login_response.dart';

@lazySingleton
class TokenRefreshService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: AppConstants.baseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    sendTimeout: const Duration(seconds: 10),
  ));

  bool _isRefreshing = false;
  Future<String?>? _inflightRefresh;

  /// Refresh the access token using the refresh token
  Future<String?> refreshAccessToken() async {
    // Share in-flight refresh to prevent stacking
    if (_inflightRefresh != null) {
      return _inflightRefresh;
    }

    final refreshToken = LocalStorage.instance.getRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      log('No refresh token available');
      return null;
    }

    _isRefreshing = true;
    _inflightRefresh = _performRefresh(refreshToken);
    try {
      return await _inflightRefresh;
    } finally {
      _isRefreshing = false;
      _inflightRefresh = null;
    }
  }

  Future<String?> _performRefresh(String refreshToken) async {
    log('Attempting to refresh access token...');

    try {
      final response = await _dio.post(
        '/auth/refresh',
        data: {
          'refresh_token': refreshToken,
        },
      );

      if (response.statusCode == 200) {
        final loginResponse = LoginResponse.fromJson(response.data);

        // Store new tokens
        await LocalStorage.instance.setAccessToken(loginResponse.token);
        await LocalStorage.instance
            .setRefreshToken(loginResponse.refreshToken);

        // Update user data - create user data map from login response
        final userData = {
          'id': loginResponse.id,
          'first_name': loginResponse.firstName,
          'last_name': loginResponse.lastName,
          'email': loginResponse.email,
          'phone': loginResponse.phone,
          'user_type': loginResponse.userType,
          'user_id': loginResponse.userId,
          'created_at': loginResponse.createdAt.toIso8601String(),
          'updated_at': loginResponse.updatedAt.toIso8601String(),
        };
        await LocalStorage.instance.setUserData(userData);

        log('Token refreshed successfully');
        return loginResponse.token;
      } else {
        log('Token refresh failed with status: ${response.statusCode}');
        return null;
      }
    } on DioException catch (e) {
      log('Token refresh error: ${e.message}');

      if (e.response?.statusCode == 401 || e.response?.statusCode == 403) {
        // Refresh token is invalid, clear session
        log('Refresh token is invalid, clearing user session');
        await LocalStorage.instance.clearUserSession();
      }

      return null;
    } catch (e) {
      log('Unexpected error during token refresh: $e');
      return null;
    }
  }

  /// Check if the current access token is expired
  bool isAccessTokenExpired() {
    final token = LocalStorage.instance.getAccessToken();
    if (token == null) return true;

    // You can implement JWT token expiration check here
    // For now, we'll rely on server responses to determine expiration
    return false;
  }

  /// Get a valid access token, refreshing if necessary
  Future<String?> getValidAccessToken() async {
    final currentToken = LocalStorage.instance.getAccessToken();

    if (currentToken == null) {
      log('No access token available');
      return null;
    }

    // If token is expired, refresh it
    if (isAccessTokenExpired()) {
      log('Access token is expired, refreshing...');
      return await refreshAccessToken();
    }

    return currentToken;
  }

  /// Clear all stored tokens
  Future<void> clearTokens() async {
    await LocalStorage.instance.clearUserSession();
    log('All tokens cleared');
  }
}