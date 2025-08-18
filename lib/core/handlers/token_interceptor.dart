import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';
import 'package:kebar_restaurant/core/navigation/navigation_service.dart';
import 'package:kebar_restaurant/core/router/route_name.dart';
import 'package:kebar_restaurant/core/utils/app_helpers.dart';
import 'package:kebar_restaurant/core/utils/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:kebar_restaurant/core/services/token_refresh_service.dart';
import 'package:kebar_restaurant/core/di/dependancy_manager.dart';

class TokenInterceptor extends Interceptor {
  final Dio dio;
  final bool requireAuth;

  TokenInterceptor({required this.requireAuth, required this.dio});

  @override
  Future<void> onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final accessToken = LocalStorage.instance.getAccessToken();
    if (requireAuth && accessToken != null) {
      options.headers.addAll({'Authorization': 'Bearer $accessToken'});
    }
    super.onRequest(options, handler);
  }

  @override
  Future<void> onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final data = err.response?.data;
      String message = '';
      if (data is Map && data['message'] is String) {
        message = data['message'] as String;
      } else if (data is String) {
        message = data;
      }
      // Only treat as session expired if the message indicates so
      final lowerMsg = message.toLowerCase();
      if (lowerMsg.contains('token') || lowerMsg.contains('expired') || lowerMsg.contains('unauthorized')) {
        // Try to refresh the token
        final tokenRefreshService = getIt<TokenRefreshService>();
        final newToken = await tokenRefreshService.refreshAccessToken();
        if (newToken != null && newToken.isNotEmpty) {
          // Retry the original request with the new token
          final options = err.requestOptions;
          options.headers['Authorization'] = 'Bearer $newToken';
          try {
            final response = await dio.fetch(options);
            if (response != null) {
              return handler.resolve(response);
            }
          } catch (e) {
            // If retry fails, fall through to logout
          }
        }
        // If refresh fails, clear session and navigate to login
        await LocalStorage.instance.clearUserSession();
        final context = NavigationService.currentContext;
        if (context != null) {
          final isOnLoginScreen = ModalRoute.of(context)?.settings.name == RouteName.login;
          if (!isOnLoginScreen) {
            AppHelpers.showCheckFlash(
              context,
              'Session expired. Please login again.',
            );
            context.goNamed(RouteName.login);
          }
        }
        return;
      } else {
        // Not a session error, just pass the error to the UI
        return handler.next(err);
      }
    }
    return handler.next(err);
  }
}