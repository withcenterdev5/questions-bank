import 'package:flutter/material.dart';
import 'package:code_without_ai/screens/widgets/my_screen.widget.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return MyScreen(title: title);
  }
}