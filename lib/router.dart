import 'package:code_without_ai/models/destination.model.dart';
import 'package:code_without_ai/models/user/user.model.dart';
import 'package:code_without_ai/screens/about/about.screen.dart';
import 'package:code_without_ai/screens/home/home.screen.dart';
import 'package:code_without_ai/screens/settings/profile/profile.screen.dart';
import 'package:code_without_ai/screens/settings/settings.screen.dart';
import 'package:code_without_ai/widgets/scaffold_with_navigation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
final _navigatorKey = GlobalKey<NavigatorState>(debugLabel: 'root');


const destinations = [
  Destination(label: 'Home', icon: Icons.home),
  Destination(label: 'Explore', icon: Icons.explore),
  Destination(label: 'Settings', icon: Icons.settings),
];


final router = GoRouter(
  debugLogDiagnostics: true,
  initialLocation: '/',
  navigatorKey: _navigatorKey,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return ScaffoldWithNavigation(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/',
              builder: (context, state) => HomeScreen(),
            ),
          ]
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/about',
              builder: (context, state) => AboutScreen(),
            ),
          ]
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/settings',
              builder: (context, state) => SettingsScreen(),
              routes: [
                GoRoute(path: 'profile', builder: (context, state) => ProfileScreen(user: state.extra as User,), )
              ]
            ),
          ]
        ),
      ],
    )
  ]
);