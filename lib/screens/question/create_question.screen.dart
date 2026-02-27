import 'package:flutter/material.dart';

class CreateQuestionScreen extends StatelessWidget {
  const CreateQuestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Question"),
        centerTitle: false,
      ),
      body: Center(
        child: 
        Text("Create Question Screen"),
      ),
    );
  }
}
