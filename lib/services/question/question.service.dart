


import 'package:code_without_ai/db_helper.dart';
import 'package:code_without_ai/models/question/question.model.dart';
import 'package:sqlite3/sqlite3.dart';

class QuestionService {


  QuestionService(){
    DBHelper.database;
  }
  //CREATE
  void createQuestion(Question question){
    DBHelper.insertQuestion(question);
  }
  //READ
  ResultSet getQuestions(){
    return  DBHelper.getQuestions();
  }

  void updateQuestion(String id, Question question){
    DBHelper.updateQuestion(id, question);
  }

   void deleteQuestion(String id){
    DBHelper.deleteQuestion(id);
  }
}