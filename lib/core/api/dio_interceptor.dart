import 'package:dio/dio.dart';

import '../../features/auth/data/repositories/token_repository.dart';
import '../../core/constants/api_constants.dart';

class DioInterceptor extends Interceptor {
  final TokenRepository tokenRepository;

  DioInterceptor({required this.tokenRepository});

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken = await tokenRepository.getAccessToken();
    if (accessToken != null) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    return super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      // If a 401 response is received, refresh the token
      try {
        final newAccessToken = await _refreshToken();
        if (newAccessToken != null) {
          // Update the request header with the new token
          err.requestOptions.headers['Authorization'] =
              'Bearer $newAccessToken';
          // Repeat the request with the new token
          final opts = Options(
            method: err.requestOptions.method,
            headers: err.requestOptions.headers,
          );
          final cloneReq = await Dio().request(
            err.requestOptions.path,
            options: opts,
            data: err.requestOptions.data,
            queryParameters: err.requestOptions.queryParameters,
          );

          return handler.resolve(cloneReq);
        }
      } catch (e) {
        return super.onError(err, handler);
      }
    }
    return super.onError(err, handler);
  }

  Future<String?> _refreshToken() async {
    final refreshToken = await tokenRepository.getRefreshToken();
    if (refreshToken == null) {
      return null;
    }

    try {
      final response = await Dio().post(
        "${ApiConstants.baseUrl}/auth/refresh-token",
        data: {'refreshToken': refreshToken},
      );

      if (response.statusCode == 200) {
        final newAccessToken = response.data['accessToken'];
        final newRefreshToken = response.data['refreshToken'];
        await tokenRepository.saveTokens(newAccessToken, newRefreshToken);
        return newAccessToken;
      }
    } catch (e) {
      // Handle refresh token failure
    }

    return null;
  }
}
