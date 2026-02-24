
import 'package:code_without_ai/router.dart';
import 'package:flutter/material.dart';
void main(){
  runApp(MaterialApp.router(
    routerConfig: router,
    title: "Code Without AI",
    theme:ThemeData(colorScheme: .fromSeed(seedColor: Colors.amber))
  ));
}