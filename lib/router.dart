import 'package:code_without_ai/screens/explore/explore.screen.dart';
import 'package:code_without_ai/widgets/navigation/app_shell.widget.dart';
import 'package:go_router/go_router.dart';
import 'package:code_without_ai/screens/home/home.screen.dart';
import 'package:code_without_ai/screens/settings/settings.screen.dart';
//TODO: implement statefulshellroute
final router = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: '/',
  routes: [
    ShellRoute(
      routes: [
        GoRoute(path: '/', builder: (context, state) => HomeScreen()),
        GoRoute(path: '/explore', builder: (context, state) => ExploreScreen()),
        GoRoute(path: '/settings', builder: (context, state) => SettingsScreen()),
      ],
      builder: (context, state, child) => AppShell(child: child),
    ),
    // outside shell route that does not need the bottom navigation bar e.g., auth routes and details page route
    //GoRoute(path: 'profile/detail', builder: => ProfileDetailsScreen())
  ]
);