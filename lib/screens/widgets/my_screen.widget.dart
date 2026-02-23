import 'package:flutter/material.dart';

class MyScreen extends StatelessWidget {
  final String title;
  const MyScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: TextStyle(color: Theme.of(context).primaryColorLight)),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Column(
        mainAxisAlignment: .center,
        children: [
          Placeholder(),
        ],
      ),
    );;
  }
}