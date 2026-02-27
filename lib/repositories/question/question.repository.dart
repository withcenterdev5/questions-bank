import 'package:code_without_ai/models/question/question.model.dart';
import 'package:code_without_ai/services/question/question.service.dart';
import 'package:flutter/material.dart';
import 'package:sqlite3/sqlite3.dart';

class QuestionRepository {
  final QuestionService _questionService;
  QuestionRepository(this._questionService);

  //CREATE
  void createQuestion(Question question){
    _questionService.createQuestion(question);
  }
  
 //READ
 List<Question> getQuestions(){
  final ResultSet resultSet = _questionService.getQuestions();
  debugPrint(resultSet.toString());
  return _parseRows(resultSet);
 }

 //UPDATE
 void udpateQuestion(String id, Question question){
  _questionService.updateQuestion(id, question);
 }


 //DELETE
 void deleteQuestion(String id){
  _questionService.deleteQuestion(id);
 }

  List<Question> _parseRows(ResultSet resultSet){
    return resultSet.rows.map((row) => Question(id: row[0] as String, name: row[1] as String, answer: row[2] as String, timer: row[3] as String)).toList();
  }
  

}

