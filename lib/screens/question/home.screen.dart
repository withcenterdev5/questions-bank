import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Questions Bank"),
        centerTitle: false,
        backgroundColor: Theme.of(context).primaryColorLight,
      ),
      body: Center(
        child: 
        Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(//heading and icon
            mainAxisAlignment: .start,
            children: [
              SizedBox(height: 30,),
              Icon(Icons.question_answer_sharp, size: 80.0,),
              SizedBox(height: 30,),
              Text("A One Stop Shop Where You Can Create, Read, Update and Delete Questions", style: Theme.of(context).textTheme.headlineLarge,),
              Divider(),
              SizedBox(height: 60,),
              Column(
                mainAxisAlignment: .center,
                children: [
                  FilledButton(onPressed: (){ context.push('/create'); }, child: Text("Create a question")),
                  FilledButton(onPressed: (){ context.push('/questions'); }, child: Text("View all questions")),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
