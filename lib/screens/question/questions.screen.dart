import 'package:code_without_ai/models/question/question.model.dart';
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
    return RefreshIndicator(
      onRefresh: () async {
        context.read<QuestionState>().getQuestions();
      },
      child: ListView.builder(
        itemCount: questionState.questions.length,
        itemBuilder: (context, index) {
          final question = questionState.questions[index];
          return Card(
            margin: EdgeInsets.all(15.00),
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Text('Q: ${question.name}', style: Theme.of(context).textTheme.titleLarge,),
                      Row(
                        mainAxisAlignment: .end,
                        children: [
                          IconButton(onPressed: (){ _showEditDialog(context, question); }, icon: Icon(Icons.edit)),
                          IconButton(onPressed: (){ _showDeleteDialog(context, question); }, icon: Icon(Icons.delete, color: Colors.red,)),
                        ],
                      )
                    ],
                  ),
                  Row(
                    mainAxisAlignment: .start,
                    children: [
                      Text('A: ${question.answer}', style: Theme.of(context).textTheme.titleLarge,),
                    ],
                  ),
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: .start,
                    children: [
                      Text('Time Limit: ${question.timer} seconds', style: Theme.of(context).textTheme.bodyLarge,),
                    ],
                  ),
      
                ],
              ),
            ),
          );
        },
      ),
    );


  }

  void _showEditDialog(BuildContext context, Question question) {


    final TextEditingController nameController = .new(text: question.name);
    final TextEditingController answerController = .new(text: question.answer);
    final TextEditingController timerController = .new(text: question.timer);


    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text("Edit question"),
        content: Column(
          mainAxisSize: .min,
          children: [
            TextField(
              controller: nameController,
            ),
            TextField(
              controller: answerController,
            ),
            TextField(
              controller: timerController,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: (){Navigator.of(context).pop(); }, child: Text("cancel")),
          TextButton(onPressed: (){ context.read<QuestionState>().updateQuestion(question.id, Question(id: question.id, name: nameController.text, answer: answerController.text, timer: timerController.text)); Navigator.of(context).pop(); }, child: Text("save")),
        ],
      );
    },);
  }
  
  void _showDeleteDialog(BuildContext context, Question question) {
    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text("Delete question: ${question.name}?"),
        actions: [
          TextButton(onPressed: (){Navigator.of(context).pop(); }, child: Text("cancel")),
          TextButton(onPressed: (){ context.read<QuestionState>().deleteQuestion(question.id); Navigator.of(context).pop(); }, child: Text("delete")),
        ],
      );
    },);
  }
}
