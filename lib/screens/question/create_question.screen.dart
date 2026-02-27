
import 'package:code_without_ai/models/question/question.model.dart';
import 'package:code_without_ai/states/question/question.state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class CreateQuestionScreen extends StatelessWidget {
  CreateQuestionScreen({super.key});

  final TextEditingController idController = .new();
  final TextEditingController nameController = .new();
  final TextEditingController answerController = .new();
  final TextEditingController timerController = .new();

  @override
  Widget build(BuildContext context) {
    //TODO: prevent a question with the same no. from being inserted
    return Scaffold(
      appBar: AppBar(
        title: Text("Create Question"),
        centerTitle: false,
        backgroundColor: Theme.of(context).primaryColorLight,
      ),
      body: Center(
        child: 
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              TextField(
                keyboardType: TextInputType.number,
                controller: idController,
                decoration: InputDecoration(
                  labelText: "Question No."
                ),
              ),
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
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Timer in Seconds"
                ),
              ),
              FilledButton(onPressed: (){
                context.read<QuestionState>().createQuestion(
                  Question(
                    id: idController.text,
                    name: nameController.text,
                    answer: answerController.text,
                    timer:  timerController.text
                  )
                );
                clearTextFields();
                context.push('/questions');
              }, child: Text("Create"))
            ],
          ),
        )
      ),
    );
  }

  void clearTextFields() {
    idController.clear();
    nameController.clear();
    answerController.clear();
    timerController.clear();
  }
}
