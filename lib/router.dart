import 'package:go_router/go_router.dart';
import 'package:code_without_ai/screens/home/home.screen.dart';
import 'package:code_without_ai/screens/settings/settings.screen.dart';
import 'package:code_without_ai/screens/profile/profile.screen.dart';

final router = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeScreen()),
    GoRoute(path: '/profile', builder: (context, state) => ProfileScreen()),
    GoRoute(path: '/settings', builder: (context, state) => SettingsScreen()),
  ]
);