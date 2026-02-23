import 'package:code_without_ai/providers/post/post.provider.dart';
import 'package:code_without_ai/repositories/post/post.repository.dart';
import 'package:code_without_ai/router.dart';
import 'package:code_without_ai/services/post/post.service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ChangeNotifierProvider creates PostProvider and injects it into the
    // widget tree. Any widget below this point can access PostProvider.
    // We wire the full chain here: Service → Repository → Provider.
    return ChangeNotifierProvider(
      create: (_) => PostProvider(
        PostRepository(PostService()),
      ),
      child: MaterialApp.router(
        routerConfig: router,
        title: 'Mastering the basics',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 255, 228, 106),
          ),
        ),
      ),
    );
  }
}