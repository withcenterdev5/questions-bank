import 'package:code_without_ai/states/question/question.state.dart';
import 'package:flutter/material.dart';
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
                Text(question.name)
              ],
            ),
          ),
        );
      },
    );


  }
}
