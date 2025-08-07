
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../features/auth/data/repositories/token_repository.dart';
import '../api/dio_interceptor.dart';

final sl = GetIt.instance;

void setup() {
  // Dio
  sl.registerLazySingleton(() {
    final dio = Dio();
    dio.interceptors.add(DioInterceptor(tokenRepository: sl()));
    return dio;
  });

  // Flutter Secure Storage
  sl.registerLazySingleton(() => const FlutterSecureStorage());

  // Token Repository
  sl.registerLazySingleton<TokenRepository>(() => TokenRepositoryImpl());
}
