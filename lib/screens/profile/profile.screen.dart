import 'package:code_without_ai/screens/widgets/navigation/my_drawer.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profile"),
      ),
      body: Center( child: Text("Profile"),),
      drawer: MyDrawer(),
    );
  }
}

