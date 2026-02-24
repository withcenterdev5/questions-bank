import 'package:code_without_ai/screens/widgets/navigation/my_drawer.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: Center( child: Text("Home")),
      drawer: MyDrawer()
    );
  }
}

