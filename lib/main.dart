import 'package:code_without_ai/navigation_shell.dart';
import 'package:code_without_ai/post/providers/post.state.dart';
import 'package:code_without_ai/post/repositories/post.repository.dart';
import 'package:code_without_ai/post/screens/home.screen.dart';
import 'package:code_without_ai/post/services/post.service.dart';
import 'package:code_without_ai/profile/screens/profile.screen.dart';
import 'package:code_without_ai/settings/screens/settings.screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

final _router = GoRouter(initialLocation: '/', routes: [
  ShellRoute(
    routes: [
      GoRoute(path: '/', builder: (context, state) => HomeScreen()),
      GoRoute(path: '/settings', builder: (context, state) => SettingsScreen(),),
    ],
    builder: (context, state, child) => NavigationShell(child: child),
  ),
  GoRoute(path: '/profile/details', builder: (context, state) => ProfileScreen()),
]);


void main(){
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(
    create: (context) => PostState(PostRepository(PostService())),
    child: MaterialApp.router(
      routerConfig: _router,
      title: "Code Without AI",
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 18, 40, 79)),
      ),
    ),
  ));
}