
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/service_locator.dart';
import '../../domain/use_cases/login.dart';
import '../../domain/use_cases/logout.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/data_sources/auth_remote_data_source.dart';
import '../../data/repositories/token_repository.dart';

final authRepositoryProvider = Provider((ref) => AuthRepositoryImpl(
      remoteDataSource: AuthRemoteDataSourceImpl(),
      tokenRepository: sl<TokenRepository>(),
    ));

final loginProvider = Provider((ref) => Login(ref.watch(authRepositoryProvider)));

final logoutProvider = Provider((ref) => Logout(ref.watch(authRepositoryProvider)));
