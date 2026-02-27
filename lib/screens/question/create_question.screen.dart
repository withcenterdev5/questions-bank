import 'package:flutter/material.dart';

class CreateQuestionScreen extends StatelessWidget {
  CreateQuestionScreen({super.key});

  final TextEditingController nameController = .new();
  final TextEditingController answerController = .new();
  final TextEditingController timerController = .new();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Question"),
        centerTitle: false,
        backgroundColor: Theme.of(context).primaryColorLight,
      ),
      body: Center(
        child: 
        Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: "Question"
              ),
            ),
            TextField(
              controller: answerController,
              decoration: InputDecoration(
                labelText: "Answer"
              ),
            ),
            TextField(
              controller: timerController,
              decoration: InputDecoration(
                labelText: "Timer in Seconds"
              ),
            ),
          ],
        )
      ),
    );
  }
}
