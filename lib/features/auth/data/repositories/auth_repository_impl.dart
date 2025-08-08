import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/data/services/shared_preferences_service.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_remote_data_source.dart';
import 'token_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final TokenRepository tokenRepository;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenRepository,
  });

  @override
  Future<Either<Failure, User>> login(String email, String password) async {
    try {
      final response = await remoteDataSource.login(email, password);
      if (response.statusCode == 200 && response.data['success']) {
        final user = User.fromJson(response.data['data']['user']);
        await tokenRepository.saveTokens(
          response.data['data']['accessToken'],
          response.data['data']['refreshToken'],
        );
        return Right(user);
      } else {
        return Left(ServerFailure());
      }
    } on DioException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await remoteDataSource.logout();
      await tokenRepository.clearTokens();
      await SharedPreferencesService().removeUser(); // Remove user from shared preferences
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
