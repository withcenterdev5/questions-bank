


import 'package:code_without_ai/models/question/question.model.dart';
import 'package:code_without_ai/repositories/question/question.repository.dart';
import 'package:flutter/material.dart';

class QuestionState extends ChangeNotifier{
  

  //question has three states, loaded questions, loading, error
  List<Question> _questions = [];
  bool _isLoading = false;
  String? _error;

  List<Question> get questions => _questions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  final QuestionRepository _questionRepository;
  QuestionState(this._questionRepository){
    getQuestions();
  }

  //CREATE
  void createQuestion(Question question){
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _questionRepository.createQuestion(question);
      getQuestions();
    } catch (e) {
      _error = e.toString();
    }finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  //READ
  void getQuestions(){
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
    _questions = _questionRepository.getQuestions();
    } catch (e) {
      _error = e.toString();
    }finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  //UPDATE
  void updateQuestion(String id, Question question){
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _questionRepository.udpateQuestion(id, question);
      getQuestions();
    } catch (e) {
      _error = e.toString();
    }finally{
      _isLoading  = false;
      notifyListeners();
    }
  }

  //UPDATE
  void deleteQuestion(String id){
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _questionRepository.deleteQuestion(id);
      getQuestions();
    } catch (e) {
      _error = e.toString();
    }finally{
      _isLoading  = false;
      notifyListeners();
    }
  }


}