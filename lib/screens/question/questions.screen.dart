import 'package:code_without_ai/models/question/question.model.dart';
import 'package:code_without_ai/states/question/question.state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final questionState = context.watch<QuestionState>();
    return Scaffold(
      appBar: AppBar(
        title: Text("Questions"),
        centerTitle: false,
      ),
      body: _buildBody(context, questionState)
    );
  }
  
  Widget? _buildBody(BuildContext context, QuestionState questionState) {
    //three states to check
    //1. loading state
    if(questionState.isLoading) return const Center( child: CircularProgressIndicator(),);
    //2. error state
    if(questionState.error != null) {
      return Center(
        child: Text("Error loading questions.${questionState.error!}"),
      );
    }
    //3. success state -> questions loaded
    return ListView.builder(
      itemCount: questionState.questions.length,
      itemBuilder: (context, index) {
        final question = questionState.questions[index];
        return Card(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              mainAxisAlignment: .center,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(question.name),
                    IconButton(onPressed: (){ _showEditDialog(context, question); }, icon: Icon(Icons.edit))
                  ],
                )
              ],
            ),
          ),
        );
      },
    );


  }

  void _showEditDialog(BuildContext context, Question question) {


    final TextEditingController nameController = .new(text: question.name);


    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text("Edit question"),
        content: Column(
          mainAxisSize: .min,
          children: [
            TextField(
              controller: nameController,
            )
          ],
        ),
        actions: [
          TextButton(onPressed: (){Navigator.of(context).pop(); }, child: Text("cancel")),
          TextButton(onPressed: (){ context.read<QuestionState>().updateQuestion(question.id, Question(id: question.id, name: nameController.text, answer: question.answer, timer: question.timer)); Navigator.of(context).pop(); }, child: Text("save")),
        ],
      );
    },);
  }
}
