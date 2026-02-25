
import 'package:code_without_ai/providers/post/post.provider.dart';
import 'package:code_without_ai/repositories/post/post.repository.dart';
import 'package:code_without_ai/router.dart';
import 'package:code_without_ai/services/post.service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
void main(){
  WidgetsFlutterBinding.ensureInitialized();
  runApp(ChangeNotifierProvider(
    create: (context) => PostProvider(PostRepository(PostService())),
    child: MaterialApp.router(
      routerConfig: router,
      title: "Code Without AI",
      theme:ThemeData(colorScheme: .fromSeed(seedColor: Colors.amber))
    ),
  ));
}