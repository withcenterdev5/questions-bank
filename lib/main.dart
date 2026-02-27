import 'package:code_without_ai/repositories/question/question.repository.dart';
import 'package:code_without_ai/screens/question/create_question.screen.dart';
import 'package:code_without_ai/screens/question/home.screen.dart';
import 'package:code_without_ai/screens/question/quetsions.screen.dart';
import 'package:code_without_ai/services/question/question.service.dart';
import 'package:code_without_ai/states/question/question.state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

void main(){
  final router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(path: '/', builder: (context, state) => HomeScreen(),),
      GoRoute(path: '/questions', builder: (context, state) => QuestionsScreen(),),
      GoRoute(path: '/create', builder: (context, state) => CreateQuestionScreen(),),
    ]
  );

  
  runApp(ChangeNotifierProvider(
    create: (context) => QuestionState(QuestionRepository(QuestionService())),
    child: MaterialApp.router(
      routerConfig: router,
      title: "Questions Bank",
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.amber)),
      debugShowCheckedModeBanner: false,
    ),
  ));
}



