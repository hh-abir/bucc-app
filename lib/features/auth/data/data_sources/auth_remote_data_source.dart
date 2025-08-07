import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../../core/di/service_locator.dart';

abstract class AuthRemoteDataSource {
  Future<Response> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio = sl<Dio>();
  final FlutterSecureStorage secureStorage = sl<FlutterSecureStorage>();

  @override
  Future<Response> login(String email, String password) async {
    try {
      print("Attempting to login with email: $email and password: $password");
      final response = await dio.post(
        'https://0093eeb27b30.ngrok-free.app/api/v2/auth/login',
        data: {'email': email, 'password': password},
      );
      print("Login response: ${response}");
      return response;
    } catch (e) {
      print("Login failed: $e");
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    await secureStorage.delete(key: 'accessToken');
    await secureStorage.delete(key: 'refreshToken');
  }
}
