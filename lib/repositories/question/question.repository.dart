import 'package:code_without_ai/models/question/question.model.dart';
import 'package:code_without_ai/services/question/question.service.dart';
import 'package:sqlite3/sqlite3.dart';

class QuestionRepository {
  final QuestionService _questionService;
  QuestionRepository(this._questionService);

  //CREATE
  void createQuestion(Question question){
    _questionService.createQuestion(question);
  }
  
 //READ
 ResultSet getQuestions(){
  return _questionService.getQuestions();
 }


}

