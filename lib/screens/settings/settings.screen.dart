import 'package:code_without_ai/models/user/user.model.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = User(name: 'Ronnie Cutamora', email: 'ronniecutamora47@gmail.com');
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text("Settings"),
      ),
      body: Center(
        child: FilledButton(onPressed: () => context.push('/settings/profile', extra: user), child: Text("View Profile Screen")),
      ),
    );
  }
}