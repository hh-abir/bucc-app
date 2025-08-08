import 'package:bucc_app/features/chatbot/presentation/screens/chat_screen.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/data/repositories/token_repository.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/notification/presentation/screens/notification_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/settings/presentation/screens/personal_information_screen.dart';
import '../../features/forum/presentation/screens/forum_screen.dart';
import '../../features/resources/presentation/screens/resources_screen.dart';
import '../../features/workshops/presentation/screens/workshops_screen.dart';
import '../../features/cards/presentation/screens/cards_screen.dart';
import '../../features/routine/presentation/screens/routine_screen.dart';
import '../../features/attendance/presentation/screens/attendance_screen.dart';
import '../../features/more/presentation/screens/more_screen.dart';
import '../di/service_locator.dart';
import 'shell_scaffold.dart';

final router = GoRouter(
  initialLocation: '/home',
  redirect: (context, state) async {
    final tokenRepository = sl<TokenRepository>();
    final accessToken = await tokenRepository.getAccessToken();

    final isAuthRoute = state.uri.toString() == '/';
    final isToolRoute =
        state.uri.toString().startsWith('/chatbot') ||
        state.uri.toString().startsWith('/forum') ||
        state.uri.toString().startsWith('/resources') ||
        state.uri.toString().startsWith('/workshops') ||
        state.uri.toString().startsWith('/cards') ||
        state.uri.toString().startsWith('/routine') ||
        state.uri.toString().startsWith('/attendance') ||
        state.uri.toString().startsWith('/more') ||
        state.uri.toString().startsWith('/personal_information');

    if (accessToken == null && !isAuthRoute) {
      return '/';
    } else if (accessToken != null && isAuthRoute) {
      return '/home';
    }

    return null;
  },
  routes: [
    GoRoute(path: '/', builder: (context, state) => LoginScreen()),
    ShellRoute(
      builder: (context, state, child) {
        return ShellScaffold(child: child);
      },
      routes: [
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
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
    GoRoute(
      path: '/chatbot',
      builder: (context, state) => const ChatbotScreen(),
    ),
    GoRoute(path: '/forum', builder: (context, state) => const ForumScreen()),
    GoRoute(
      path: '/resources',
      builder: (context, state) => const ResourcesScreen(),
    ),
    GoRoute(
      path: '/workshops',
      builder: (context, state) => const WorkshopsScreen(),
    ),
    GoRoute(path: '/cards', builder: (context, state) => const CardsScreen()),
    GoRoute(
      path: '/routine',
      builder: (context, state) => const RoutineScreen(),
    ),
    GoRoute(
      path: '/attendance',
      builder: (context, state) => const AttendanceScreen(),
    ),
    GoRoute(path: '/more', builder: (context, state) => const MoreScreen()),
    GoRoute(
      path: '/personal_information',
      builder: (context, state) => const PersonalInformationScreen(),
    ),
  ],
);
