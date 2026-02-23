import 'package:code_without_ai/router.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return widget(
      child: MaterialApp.router(
        routerConfig: appRouter,
        title: 'Mastering the basics',
        theme: ThemeData(
          colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 207, 2, 104)),
        ),
      ),
    );
  }
}


