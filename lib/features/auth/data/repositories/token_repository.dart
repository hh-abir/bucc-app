
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/di/service_locator.dart';

abstract class TokenRepository {
  Future<void> saveTokens(String accessToken, String refreshToken);
  Future<String?> getAccessToken();
  Future<String?> getRefreshToken();
  Future<void> clearTokens();
}

class TokenRepositoryImpl implements TokenRepository {
  final FlutterSecureStorage secureStorage = sl<FlutterSecureStorage>();

  @override
  Future<void> saveTokens(String accessToken, String refreshToken) async {
    await secureStorage.write(key: 'accessToken', value: accessToken);
    await secureStorage.write(key: 'refreshToken', value: refreshToken);
  }

  @override
  Future<String?> getAccessToken() async {
    return await secureStorage.read(key: 'accessToken');
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.read(key: 'refreshToken');
  }

  @override
  Future<void> clearTokens() async {
    await secureStorage.delete(key: 'accessToken');
    await secureStorage.delete(key: 'refreshToken');
  }
}
