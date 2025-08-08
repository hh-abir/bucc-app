import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:bucc_app/core/constants/api_constants.dart';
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
        "${ApiConstants.baseUrl}/api/v2/auth/login",
        data: {'email': email, 'password': password},
      );
      return response;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> logout() async {
    await secureStorage.delete(key: 'accessToken');
    await secureStorage.delete(key: 'refreshToken');
  }
}
