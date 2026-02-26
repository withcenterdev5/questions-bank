import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
        centerTitle: false,
      ),
      body: Center(
        child: FilledButton(onPressed: () { context.push('/profile/details'); }, child: Text("View Profile")),
      ),
    );
  }
}