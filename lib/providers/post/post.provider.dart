import 'package:code_without_ai/models/post/post.model.dart';
import 'package:code_without_ai/repositories/post/post.repository.dart';
import 'package:flutter/material.dart';

class PostProvider extends ChangeNotifier {
  final PostRepository _repository;
  PostProvider(this._repository){
    fetchPosts();
  }
  // Posts states
  List<Post> _posts = [];
  String? _error;
  bool _isLoading = false;

  // getters so that UI can read those states and react accordingly
  List<Post> get posts => _posts;
  String? get error => _error;
  bool get isLoading => _isLoading;


  Future<void> fetchPosts() async{
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _posts = await _repository.fetchPosts();      
    } catch (e) {
      _error = e.toString();
    }finally {
      _isLoading = false;
      notifyListeners();
    }
  }

}