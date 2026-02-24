import 'package:code_without_ai/screens/widgets/navigation/my_drawer.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Settings"),
      ),
      body: Center( child: Text("Settings"),),
      drawer: MyDrawer()
    );
  }
}