import 'package:code_without_ai/screens/home/home.screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeScreen(title: 'Home'),),
    GoRoute(path: '/settings', builder: (context, state) => Placeholder(),),
  ]
);
