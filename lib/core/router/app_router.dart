
import 'package:go_router/go_router.dart';

import '../../features/auth/data/repositories/token_repository.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/notification/presentation/screens/notification_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../di/service_locator.dart';
import 'shell_scaffold.dart';

final router = GoRouter(
  initialLocation: '/home',
  redirect: (context, state) async {
    final tokenRepository = sl<TokenRepository>();
    final accessToken = await tokenRepository.getAccessToken();

    final isAuthRoute = state.uri.toString() == '/';

    if (accessToken == null && !isAuthRoute) {
      return '/';
    } else if (accessToken != null && isAuthRoute) {
      return '/home';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => LoginScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return ShellScaffold(child: child);
      },
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/search',
          builder: (context, state) => const SearchScreen(),
        ),
        GoRoute(
          path: '/notifications',
          builder: (context, state) => const NotificationScreen(),
        ),
        GoRoute(
          path: '/settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);
